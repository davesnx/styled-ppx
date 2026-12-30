  $ ../../../standalone.exe --impl input.ml -o output.ml
  $ cat output.ml
  [@@@css "@property --4wnzxl{syntax:\"*\";inherits:false;}"]
  [@@@css "@property --vzv7my{syntax:\"*\";inherits:false;}"]
  [@@@css "@property --82yie6{syntax:\"*\";inherits:false;}"]
  [@@@css "@property --1mzleux{syntax:\"*\";inherits:false;}"]
  [@@@css "@property --z1axlf{syntax:\"*\";inherits:false;}"]
  [@@@css ":root{--primary-color:blue;}"]
  [@@@css "body{margin:0;font-family:system-ui, sans-serif;}"]
  [@@@css "@property --1k73p85{syntax:\"*\";inherits:false;}"]
  [@@@css "@property --1ifnujs{syntax:\"*\";inherits:false;}"]
  [@@@css "@property --ziihij{syntax:\"*\";inherits:false;}"]
  [@@@css ".css-894133{display:flex;justify-content:center;}"]
  [@@@css ".css-5lzl82{color:var(--4wnzxl);display:flex;}"]
  [@@@css
    ".css-zjhz9{margin-block:var(--vzv7my);margin-inline:var(--82yie6);padding-block-start:var(--1mzleux);-webkit-padding-inline-end:var(--1mzleux);padding-inline-end:var(--1mzleux);inset-block-start:var(--1mzleux);}"]
  [@@@css
    ".css-1yw7tms{display:flex;}.css-1yw7tms:hover{opacity:0.8;}.css-1yw7tms .child{-webkit-flex:1;-ms-flex:1;flex:1;}"]
  [@@@css
    ".css-ionolw{display:flex;}@media (max-width: 768px) {.css-ionolw{display:block;}}"]
  [@@@css
    ".css-oymhg0{font-size:16px;}@media (max-width: 768px) {.css-oymhg0{font-size:14px;}}@media (max-width: 480px) {.css-oymhg0{font-size:12px;}}"]
  [@@@css
    ".css-3upk1y{display:flex;}.css-3upk1y .item{-webkit-flex:1;-ms-flex:1;flex:1;}@media (max-width: 768px) {.css-3upk1y{-webkit-flex-direction:column;-ms-flex-direction:column;flex-direction:column;}.css-3upk1y .item{-webkit-flex:none;-ms-flex:none;flex:none;}}"]
  [@@@css
    ".css-hq87vp{display:grid;}@media screen and (min-width: 768px) and (max-width: 1024px) {.css-hq87vp{display:flex;}}@media (prefers-color-scheme: dark) {.css-hq87vp{background-color:#1a1a1a;}}"]
  [@@@css
    ".css-z2jlgq{color:var(--z1axlf);}@media (max-width: 768px) {.css-z2jlgq{opacity:0.8;}}"]
  [@@@css "@keyframes keyframe-jw9oix{from{opacity:0;}to{opacity:1;}}"]
  [@@@css
    "@keyframes keyframe-waibjx{0%{-webkit-transform:translateY(100%);-moz-transform:translateY(100%);-ms-transform:translateY(100%);transform:translateY(100%);}100%{-webkit-transform:translateY(0);-moz-transform:translateY(0);-ms-transform:translateY(0);transform:translateY(0);}}"]
  [@@@css
    ".css-ttvvfp{color:var(--1k73p85);background-color:var(--1ifnujs);font-size:var(--ziihij);padding:10px;}"]
  [@@@css
    ".css-1qbg5m7{display:grid;grid-template-columns:1fr 2fr 1fr;gap:20px;}"]
  [@@@css ".css-1ynfb9g{scroll-behavior:smooth;overflow-y:auto;}"]
  [@@@css.classes
    [("css-894133", 10, "input.ml:4");
    ("css-5lzl82", 11, "input.ml:7");
    ("css-zjhz9", 12, "input.ml:15");
    ("css-1yw7tms", 13, "input.ml:26");
    ("css-ionolw", 14, "input.ml:39");
    ("css-oymhg0", 15, "input.ml:49");
    ("css-3upk1y", 16, "input.ml:62");
    ("css-hq87vp", 17, "input.ml:78");
    ("css-z2jlgq", 18, "input.ml:91");
    ("css-ttvvfp", 21, "input.ml:128");
    ("css-1qbg5m7", 22, "input.ml:138");
    ("css-1ynfb9g", 23, "input.ml:145")]]
  [@@@css.bindings
    [("Input.staticCss", "css-894133");
    ("Input.dynamicCss", "css-5lzl82");
    ("Input.logicalProps", "css-zjhz9");
    ("Input.nestedCss", "css-1yw7tms");
    ("Input.responsiveCss", "css-ionolw");
    ("Input.multipleMediaQueries", "css-oymhg0");
    ("Input.mediaWithSelector", "css-3upk1y");
    ("Input.complexMedia", "css-hq87vp");
    ("Input.mediaWithInterpolation", "css-z2jlgq");
    ("Input.multiVar", "css-ttvvfp");
    ("Input.gridCss", "css-1qbg5m7");
    ("Input.scrollCss", "css-1ynfb9g")]]
  let staticCss = CSS.make "css-894133" []
  let dynamicCss color =
    CSS.make "css-5lzl82" [("--4wnzxl", (CSS.Types.Color.toString color))]
  let logicalProps spacing =
    CSS.make "css-zjhz9"
      [("--vzv7my", (CSS.Types.MarginBlock.toString spacing));
      ("--82yie6", (CSS.Types.MarginInline.toString spacing));
      ("--1mzleux", (CSS.Types.Length.toString spacing))]
  let nestedCss = CSS.make "css-1yw7tms" []
  let responsiveCss = CSS.make "css-ionolw" []
  let multipleMediaQueries = CSS.make "css-oymhg0" []
  let mediaWithSelector = CSS.make "css-3upk1y" []
  let complexMedia = CSS.make "css-hq87vp" []
  let mediaWithInterpolation color =
    CSS.make "css-z2jlgq" [("--z1axlf", (CSS.Types.Color.toString color))]
  let fadeIn = CSS.Types.AnimationName.make "keyframe-jw9oix"
  let slideUp = CSS.Types.AnimationName.make "keyframe-waibjx"
  module GlobalReset =
    struct
      let to_string () = ""
      let makeProps ?key () = Js.Obj.empty ()[@@warning "-27-32"]
      let make _props = CSS.global_style_tag (to_string ())
    end
  let multiVar primary secondary size =
    CSS.make "css-ttvvfp"
      [("--1k73p85", (CSS.Types.Color.toString primary));
      ("--1ifnujs", (CSS.Types.Color.toString secondary));
      ("--ziihij", (CSS.Types.FontSize.toString size))]
  let gridCss = CSS.make "css-1qbg5m7" []
  let scrollCss = CSS.make "css-1ynfb9g" []
  let _ = ReactDOM.jsx "div" (ReactDOM.domProps ~className:(fst staticCss) ())
  let _ =
    ReactDOM.jsx "div"
      (ReactDOM.domProps ~className:(fst (dynamicCss CSS.red))
         ~style:(snd (dynamicCss CSS.red)) ())
  let _ =
    ReactDOM.jsx "div"
      (ReactDOM.domProps ~className:(fst (logicalProps (CSS.px 20)))
         ~style:(snd (logicalProps (CSS.px 20))) ())
  let _ =
    ReactDOM.jsx "div" (ReactDOM.domProps ~className:(fst responsiveCss) ())
  let _ =
    ReactDOM.jsx "div"
      (ReactDOM.domProps ~className:(fst multipleMediaQueries) ())
  let _ =
    ReactDOM.jsx "div"
      (ReactDOM.domProps ~className:(fst mediaWithSelector) ())
  let _ =
    ReactDOM.jsx "div" (ReactDOM.domProps ~className:(fst complexMedia) ())
  let _ =
    ReactDOM.jsx "div"
      (ReactDOM.domProps ~className:(fst (mediaWithInterpolation CSS.blue))
         ~style:(snd (mediaWithInterpolation CSS.blue)) ())

  $ styled-ppx.generate output.ml > styles.css
  $ cat styles.css
  /* This file is generated by styled-ppx, do not edit manually */
  @property --4wnzxl{syntax:"*";inherits:false;}
  @property --vzv7my{syntax:"*";inherits:false;}
  @property --82yie6{syntax:"*";inherits:false;}
  @property --1mzleux{syntax:"*";inherits:false;}
  @property --z1axlf{syntax:"*";inherits:false;}
  :root{--primary-color:blue;}
  body{margin:0;font-family:system-ui, sans-serif;}
  @property --1k73p85{syntax:"*";inherits:false;}
  @property --1ifnujs{syntax:"*";inherits:false;}
  @property --ziihij{syntax:"*";inherits:false;}
  .css-894133{display:flex;justify-content:center;}
  .css-5lzl82{color:var(--4wnzxl);display:flex;}
  .css-zjhz9{margin-block:var(--vzv7my);margin-inline:var(--82yie6);padding-block-start:var(--1mzleux);-webkit-padding-inline-end:var(--1mzleux);padding-inline-end:var(--1mzleux);inset-block-start:var(--1mzleux);}
  .css-1yw7tms{display:flex;}.css-1yw7tms:hover{opacity:0.8;}.css-1yw7tms .child{-webkit-flex:1;-ms-flex:1;flex:1;}
  .css-ionolw{display:flex;}@media (max-width: 768px) {.css-ionolw{display:block;}}
  .css-oymhg0{font-size:16px;}@media (max-width: 768px) {.css-oymhg0{font-size:14px;}}@media (max-width: 480px) {.css-oymhg0{font-size:12px;}}
  .css-3upk1y{display:flex;}.css-3upk1y .item{-webkit-flex:1;-ms-flex:1;flex:1;}@media (max-width: 768px) {.css-3upk1y{-webkit-flex-direction:column;-ms-flex-direction:column;flex-direction:column;}.css-3upk1y .item{-webkit-flex:none;-ms-flex:none;flex:none;}}
  .css-hq87vp{display:grid;}@media screen and (min-width: 768px) and (max-width: 1024px) {.css-hq87vp{display:flex;}}@media (prefers-color-scheme: dark) {.css-hq87vp{background-color:#1a1a1a;}}
  .css-z2jlgq{color:var(--z1axlf);}@media (max-width: 768px) {.css-z2jlgq{opacity:0.8;}}
  @keyframes keyframe-jw9oix{from{opacity:0;}to{opacity:1;}}
  @keyframes keyframe-waibjx{0%{-webkit-transform:translateY(100%);-moz-transform:translateY(100%);-ms-transform:translateY(100%);transform:translateY(100%);}100%{-webkit-transform:translateY(0);-moz-transform:translateY(0);-ms-transform:translateY(0);transform:translateY(0);}}
  .css-ttvvfp{color:var(--1k73p85);background-color:var(--1ifnujs);font-size:var(--ziihij);padding:10px;}
  .css-1qbg5m7{display:grid;grid-template-columns:1fr 2fr 1fr;gap:20px;}
  .css-1ynfb9g{scroll-behavior:smooth;overflow-y:auto;}
