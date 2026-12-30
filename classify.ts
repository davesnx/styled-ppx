import { readFileSync, existsSync } from "node:fs";

type Decl = { ctx: string; prop: string; value: string };
type Entry = { ctx: string[]; selectors: string; decls: [string, string][] };

const unescape = (s: string): string => s.replace(/\\(.)/g, "$1");

function makes(text: string): string[][] {
  const out: string[][] = [];
  const re = /CSS\.make\(?\s*"([^"]*)"/g;
  let m: RegExpExecArray | null;
  while ((m = re.exec(text))) out.push(m[1].split(" ").filter((c) => c !== ""));
  return out;
}

function sheetText(text: string): string[] {
  const lines = text.split("\n");
  const fromCat: string[] = [];
  let inCat = false;
  for (const line of lines) {
    if (/^  \$ cat .*\.css\s*$/.test(line)) {
      inCat = true;
      continue;
    }
    if (inCat) {
      if (line.startsWith("  $") || !line.startsWith("  ")) {
        inCat = false;
        continue;
      }
      fromCat.push(line.slice(2));
    }
  }
  if (fromCat.length > 0) return fromCat;
  const out: string[] = [];
  const re = /\[@{1,3}css\s+"((?:[^"\\]|\\.)*)"/g;
  let m: RegExpExecArray | null;
  while ((m = re.exec(text))) out.push(unescape(m[1]));
  return out;
}

function parseRules(src: string, ctx: string[], out: Entry[]): void {
  let i = 0;
  const n = src.length;
  const readUntil = (stops: string): string => {
    let start = i;
    let quote = "";
    while (i < n) {
      const c = src[i];
      if (quote) {
        if (c === "\\") i++;
        else if (c === quote) quote = "";
      } else if (c === '"' || c === "'") quote = c;
      else if (stops.includes(c)) break;
      i++;
    }
    return src.slice(start, i);
  };
  const readBlock = (): string => {
    let depth = 1;
    const start = i;
    let quote = "";
    while (i < n && depth > 0) {
      const c = src[i];
      if (quote) {
        if (c === "\\") i++;
        else if (c === quote) quote = "";
      } else if (c === '"' || c === "'") quote = c;
      else if (c === "{") depth++;
      else if (c === "}") depth--;
      i++;
    }
    return src.slice(start, i - 1);
  };
  while (i < n) {
    const prelude = readUntil("{;").trim();
    if (i >= n) break;
    if (src[i] === ";") {
      i++;
      continue;
    }
    i++;
    const body = readBlock();
    if (prelude.startsWith("@")) {
      const lower = prelude.toLowerCase();
      if (/^@(media|supports|container|starting-style|layer)/.test(lower))
        parseRules(body, [...ctx, prelude.replace(/\s+/g, " ")], out);
      continue;
    }
    const decls: [string, string][] = [];
    let j = 0;
    const parts: string[] = [];
    let cur = "";
    let quote = "";
    let paren = 0;
    for (; j < body.length; j++) {
      const c = body[j];
      if (quote) {
        cur += c;
        if (c === quote) quote = "";
        continue;
      }
      if (c === '"' || c === "'") quote = c;
      if (c === "(") paren++;
      if (c === ")") paren--;
      if (c === ";" && paren === 0) {
        parts.push(cur);
        cur = "";
      } else cur += c;
    }
    if (cur.trim()) parts.push(cur);
    for (const p of parts) {
      const k = p.indexOf(":");
      if (k < 0) continue;
      decls.push([p.slice(0, k).trim().toLowerCase(), p.slice(k + 1).trim()]);
    }
    out.push({ ctx, selectors: prelude, decls });
  }
}

function splitSelectors(s: string): string[] {
  const out: string[] = [];
  let depth = 0;
  let cur = "";
  for (const c of s) {
    if (c === "(") depth++;
    if (c === ")") depth--;
    if (c === "," && depth === 0) {
      out.push(cur.trim());
      cur = "";
    } else cur += c;
  }
  out.push(cur.trim());
  return out;
}

const family = (prop: string): string => {
  const p = prop.replace(/^-(webkit|moz|ms|o)-/, "");
  if (p.startsWith("--")) return p;
  if (p === "inset" || ["top", "right", "bottom", "left"].includes(p)) return "inset";
  return p.split("-")[0];
};

type Model = Map<string, Map<string, string[]>>;

function model(sheet: Entry[], own: Set<string>, owner: Map<string, string>): { m: Model; refs: string[] } {
  const seq = new Map<string, Decl[]>();
  const refs: string[] = [];
  for (const e of sheet) {
    for (const raw of splitSelectors(e.selectors)) {
      let sel = raw.replace(/\.([A-Za-z0-9_-]+)/g, (all, c: string) =>
        own.has(c) ? "&" : owner.has(c) ? `@${owner.get(c)}` : all,
      );
      let prev = "";
      while (prev !== sel) {
        prev = sel;
        sel = sel.replace(/&&/g, "&").replace(/(@\d+)\1/g, "$1");
      }
      if (!sel.includes("&")) continue;
      if (sel.includes("@")) refs.push(`${raw} => ${sel}`);
      const list = seq.get(sel) ?? [];
      for (const [prop, value] of e.decls) list.push({ ctx: e.ctx.join(" / "), prop, value });
      seq.set(sel, list);
    }
  }
  const m: Model = new Map();
  for (const [sel, decls] of seq) {
    const last = new Map<string, number>();
    decls.forEach((d, idx) => last.set(`${d.ctx}|${d.prop}`, idx));
    const kept = decls.filter((d, idx) => last.get(`${d.ctx}|${d.prop}`) === idx);
    const fam = new Map<string, string[]>();
    for (const d of kept) {
      const f = family(d.prop);
      const l = fam.get(f) ?? [];
      l.push(`[${d.ctx}] ${d.prop}:${d.value}`);
      fam.set(f, l);
    }
    m.set(sel, fam);
  }
  return { m, refs };
}

const normVars = (s: string): string => s.replace(/--[A-Za-z0-9_-]+/g, "--V");

function compare(a: Model, b: Model): string[] {
  const diffs: string[] = [];
  const keys = new Set([...a.keys(), ...b.keys()]);
  for (const k of keys) {
    const fa = a.get(k);
    const fb = b.get(k);
    if (!fa || !fb) {
      diffs.push(`selector ${k} only in ${fa ? "main" : "proto"}`);
      continue;
    }
    const fams = new Set([...fa.keys(), ...fb.keys()]);
    for (const f of fams) {
      const sa = normVars((fa.get(f) ?? []).join(" ; "));
      const sb = normVars((fb.get(f) ?? []).join(" ; "));
      if (sa !== sb) diffs.push(`${k} {${f}}\n      main : ${sa}\n      proto: ${sb}`);
    }
  }
  return diffs;
}

const files = readFileSync(0, "utf8").split("\n").filter((l) => l.trim() !== "");
let total = 0;
let same = 0;
for (const f of files) {
  const oldPath = `${f}`;
  const newPath = `${f}.corrected`;
  if (!existsSync(newPath)) continue;
  const oldText = readFileSync(oldPath, "utf8");
  const newText = readFileSync(newPath, "utf8");
  const om = makes(oldText);
  const nm = makes(newText);
  const os: Entry[] = [];
  const ns: Entry[] = [];
  for (const s of sheetText(oldText)) parseRules(s, [], os);
  for (const s of sheetText(newText)) parseRules(s, [], ns);
  const report: string[] = [];
  if (om.length !== nm.length) report.push(`MAKE COUNT main=${om.length} proto=${nm.length}`);
  const ownerOf = (ms: string[][]): Map<string, string> => {
    const o = new Map<string, string>();
    ms.forEach((cs, i) => cs.forEach((c) => o.has(c) || o.set(c, String(i))));
    return o;
  };
  const oo = ownerOf(om);
  const no = ownerOf(nm);
  const count = Math.min(om.length, nm.length);
  for (let i = 0; i < count; i++) {
    total++;
    const a = model(os, new Set(om[i]), oo);
    const b = model(ns, new Set(nm[i]), no);
    const d = compare(a.m, b.m);
    const refNote = a.refs.length > 0 ? ` refs(main): ${[...new Set(a.refs)].join(" | ")}` : "";
    if (d.length === 0 && a.m.size > 0) same++;
    if (d.length > 0) report.push(`  make #${i} [${om[i].join(" ")}] -> [${nm[i].join(" ")}]${refNote}\n    ${d.join("\n    ")}`);
    else if (a.m.size === 0 && b.m.size === 0 && om[i].length > 0 && !om[i][0].startsWith("css-") === false)
      report.push(`  make #${i} [${om[i].join(" ")}] has no rules in either sheet`);
    else if (refNote) report.push(`  make #${i} same result;${refNote}`);
  }
  console.log(`### ${f.replace(/.*_build\/default\//, "")} makes=${om.length}`);
  if (report.length) console.log(report.join("\n"));
}
console.log(`TOTAL elements=${total} same-result=${same}`);
