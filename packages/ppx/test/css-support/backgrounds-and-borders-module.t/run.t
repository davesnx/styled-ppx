This test ensures the ppx generates the correct output against styled-ppx.native
If this test fail means that the module is not in sync with the ppx

  $ cat > dune-project << EOF
  > (lang dune 3.10)
  > EOF

  $ cat > dune << EOF
  > (executable
  >  (name input)
  >  (libraries styled-ppx.native)
  >  (preprocess (pps styled-ppx)))
  > EOF

  $ dune build

  $ dune describe pp ./input.re | sed '1,/^];$/d'
  [@css "@property --wajqi8_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --wajqi8_2{syntax:\"*\";inherits:false;}"];
  [@css "@property --wajqi8_3{syntax:\"*\";inherits:false;}"];
  [@css "@property --1nuuc28_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --1nuuc28_2{syntax:\"*\";inherits:false;}"];
  [@css "@property --1nuuc28_3{syntax:\"*\";inherits:false;}"];
  [@css "@property --cs3isa_1{syntax:\"*\";inherits:false;}"];
  [@css "@property --cs3isa_2{syntax:\"*\";inherits:false;}"];
  [@css "@property --cs3isa_3{syntax:\"*\";inherits:false;}"];
  [@css "@property --cs3isa_4{syntax:\"*\";inherits:false;}"];
  [@css "@property --fozuwz{syntax:\"*\";inherits:false;}"];
  [@css ".css-u539s1{background-repeat:space;}"];
  [@css ".css-1m8xfn3{background-repeat:round;}"];
  [@css ".css-2mn1vi{background-repeat:repeat repeat;}"];
  [@css ".css-k33bak{background-repeat:space repeat;}"];
  [@css ".css-j1kxlb{background-repeat:round repeat;}"];
  [@css ".css-n6l3ui{background-repeat:no-repeat repeat;}"];
  [@css ".css-119enuv{background-repeat:repeat space;}"];
  [@css ".css-kxzzzu{background-repeat:space space;}"];
  [@css ".css-5kq7dk{background-repeat:round space;}"];
  [@css ".css-iy46ou{background-repeat:no-repeat space;}"];
  [@css ".css-1woc8v1{background-repeat:repeat round;}"];
  [@css ".css-beotqo{background-repeat:space round;}"];
  [@css ".css-hncq08{background-repeat:round round;}"];
  [@css ".css-vmv9vf{background-repeat:no-repeat round;}"];
  [@css ".css-1s9o6s6{background-repeat:repeat no-repeat;}"];
  [@css ".css-19ar71u{background-repeat:space no-repeat;}"];
  [@css ".css-16p5eil{background-repeat:round no-repeat;}"];
  [@css ".css-2s0yt5{background-repeat:no-repeat no-repeat;}"];
  [@css ".css-o2so9i{background-repeat:repeat-x, repeat-y;}"];
  [@css ".css-qf7a4m{background-attachment:local;}"];
  [@css
    ".css-y3avcm{-webkit-background-clip:border-box;background-clip:border-box;}"
  ];
  [@css
    ".css-ig3zzb{-webkit-background-clip:padding-box;background-clip:padding-box;}"
  ];
  [@css
    ".css-12xfujw{-webkit-background-clip:content-box;background-clip:content-box;}"
  ];
  [@css ".css-l1oc0c{-webkit-background-clip:text;background-clip:text;}"];
  [@css
    ".css-r4v37o{-webkit-background-clip:border-area;background-clip:border-area;}"
  ];
  [@css
    ".css-1gd16eu{-webkit-background-clip:text, border-area;background-clip:text, border-area;}"
  ];
  [@css ".css-1scswy7{background-origin:border-box;}"];
  [@css ".css-10oi2zc{background-origin:padding-box;}"];
  [@css ".css-1kxw189{background-origin:content-box;}"];
  [@css ".css-s9z8vw{background-size:auto;}"];
  [@css ".css-1146ven{background-size:cover;}"];
  [@css ".css-99lox{background-size:contain;}"];
  [@css ".css-1d9u8zz{background-size:10px;}"];
  [@css ".css-rcooxr{background-size:50%;}"];
  [@css ".css-rit7b{background-size:10px auto;}"];
  [@css ".css-1p1qu2{background-size:auto 10%;}"];
  [@css ".css-17iq7lf{background-size:50em 50%;}"];
  [@css ".css-4ro7ac{background-size:20px 20px;}"];
  [@css ".css-edsigr{background:top left / 50% 60%;}"];
  [@css ".css-wnnpju{background:border-box;}"];
  [@css ".css-1qn4ssl{background:blue;}"];
  [@css ".css-12d8pz9{background:border-box red;}"];
  [@css ".css-11gw0hz{background:border-box padding-box;}"];
  [@css
    ".css-egdwg8{background:url(\"foo.png\") bottom right / cover padding-box content-box;}"
  ];
  [@css ".css-1pg1uow{border-top-left-radius:0;}"];
  [@css ".css-1bll3k2{border-top-left-radius:50%;}"];
  [@css ".css-9samiv{border-top-left-radius:250px 100px;}"];
  [@css ".css-1s5kl58{border-top-right-radius:0;}"];
  [@css ".css-nnk0i2{border-top-right-radius:50%;}"];
  [@css ".css-8xly34{border-top-right-radius:250px 100px;}"];
  [@css ".css-1lq2mu1{border-bottom-right-radius:0;}"];
  [@css ".css-10a400f{border-bottom-right-radius:50%;}"];
  [@css ".css-17kywux{border-bottom-right-radius:250px 100px;}"];
  [@css ".css-1gjfpu1{border-bottom-left-radius:0;}"];
  [@css ".css-12fxb4r{border-bottom-left-radius:50%;}"];
  [@css ".css-1wjwj0m{border-bottom-left-radius:250px 100px;}"];
  [@css ".css-130h6d4{border-radius:10px;}"];
  [@css ".css-hfln51{border-radius:50%;}"];
  [@css ".css-1z0rvno{border-radius:2px 4px;}"];
  [@css ".css-1n8xr21{border-radius:2px 4px 8px;}"];
  [@css ".css-99of39{border-radius:2px 4px 8px 16px;}"];
  [@css ".css-1dyytj2{border-radius:10px / 20px;}"];
  [@css ".css-16i3nop{border-radius:2px 4px 8px 16px / 2px 4px 8px 16px;}"];
  [@css ".css-f8erz{border-image-source:none;}"];
  [@css ".css-bzorrn{border-image-source:url(\"foo.png\");}"];
  [@css ".css-qvnuho{border-image-slice:10;}"];
  [@css ".css-1cia7fr{border-image-slice:30%;}"];
  [@css ".css-1rs9syy{border-image-slice:10 10;}"];
  [@css ".css-1izqna2{border-image-slice:30% 10;}"];
  [@css ".css-1i5bo0j{border-image-slice:10 30%;}"];
  [@css ".css-1789tef{border-image-slice:30% 30%;}"];
  [@css ".css-2fau0b{border-image-slice:10 10 10;}"];
  [@css ".css-1o3v0ij{border-image-slice:30% 10 10;}"];
  [@css ".css-oeaser{border-image-slice:10 30% 10;}"];
  [@css ".css-17tww9c{border-image-slice:30% 30% 10;}"];
  [@css ".css-163y34d{border-image-slice:10 10 30%;}"];
  [@css ".css-11vlx3f{border-image-slice:30% 10 30%;}"];
  [@css ".css-10g2rpv{border-image-slice:10 30% 30%;}"];
  [@css ".css-z2jr6n{border-image-slice:30% 30% 30%;}"];
  [@css ".css-1c58k4h{border-image-slice:10 10 10 10;}"];
  [@css ".css-q1833n{border-image-slice:30% 10 10 10;}"];
  [@css ".css-m222mp{border-image-slice:10 30% 10 10;}"];
  [@css ".css-1a6k0uj{border-image-slice:30% 30% 10 10;}"];
  [@css ".css-1ciqf9f{border-image-slice:10 10 30% 10;}"];
  [@css ".css-x93pi1{border-image-slice:30% 10 30% 10;}"];
  [@css ".css-1n8h1ys{border-image-slice:10 30% 30% 10;}"];
  [@css ".css-1y1740s{border-image-slice:30% 30% 30% 10;}"];
  [@css ".css-dajud1{border-image-slice:10 10 10 30%;}"];
  [@css ".css-1on87{border-image-slice:30% 10 10 30%;}"];
  [@css ".css-1opnhu9{border-image-slice:10 30% 10 30%;}"];
  [@css ".css-a9sa4n{border-image-slice:30% 30% 10 30%;}"];
  [@css ".css-14pqseh{border-image-slice:10 10 30% 30%;}"];
  [@css ".css-s0wi3h{border-image-slice:30% 10 30% 30%;}"];
  [@css ".css-181494{border-image-slice:10 30% 30% 30%;}"];
  [@css ".css-11csz6d{border-image-slice:30% 30% 30% 30%;}"];
  [@css ".css-15emot8{border-image-slice:fill 30%;}"];
  [@css ".css-1twg3j6{border-image-slice:fill 10;}"];
  [@css ".css-1q8gpjm{border-image-slice:fill 2 4 8% 16%;}"];
  [@css ".css-cc5jmk{border-image-slice:30% fill;}"];
  [@css ".css-isc28e{border-image-slice:10 fill;}"];
  [@css ".css-1m3itl{border-image-slice:2 4 8% 16% fill;}"];
  [@css ".css-9diwlh{border-image-width:10px;}"];
  [@css ".css-1hwwq11{border-image-width:5%;}"];
  [@css ".css-1b6gp7g{border-image-width:28;}"];
  [@css ".css-nna4jo{border-image-width:auto;}"];
  [@css ".css-ux96gv{border-image-width:10px 10px;}"];
  [@css ".css-6g3cff{border-image-width:5% 10px;}"];
  [@css ".css-3r17qf{border-image-width:28 10px;}"];
  [@css ".css-1cvm5k1{border-image-width:auto 10px;}"];
  [@css ".css-blase5{border-image-width:10px 5%;}"];
  [@css ".css-q9e0p2{border-image-width:5% 5%;}"];
  [@css ".css-jhtf5t{border-image-width:28 5%;}"];
  [@css ".css-1gh6qjo{border-image-width:auto 5%;}"];
  [@css ".css-1jdd7j5{border-image-width:10px 28;}"];
  [@css ".css-1j8qcmr{border-image-width:5% 28;}"];
  [@css ".css-10xw9kj{border-image-width:28 28;}"];
  [@css ".css-1aeff8{border-image-width:auto 28;}"];
  [@css ".css-1d9vjvn{border-image-width:10px auto;}"];
  [@css ".css-daklhu{border-image-width:5% auto;}"];
  [@css ".css-fiuw24{border-image-width:28 auto;}"];
  [@css ".css-663mw1{border-image-width:auto auto;}"];
  [@css ".css-e2qoqf{border-image-width:10px 10% 10;}"];
  [@css ".css-si47kq{border-image-width:5% 10px 20 auto;}"];
  [@css ".css-yxxzjr{border-image-outset:10px;}"];
  [@css ".css-13265u7{border-image-outset:20;}"];
  [@css ".css-pq454p{border-image-outset:10px 20;}"];
  [@css ".css-1ai7820{border-image-outset:10px 20px;}"];
  [@css ".css-r202g5{border-image-outset:20 30;}"];
  [@css ".css-17h5hvk{border-image-outset:2px 3px 4;}"];
  [@css ".css-dk521y{border-image-outset:1 2px 3px 4;}"];
  [@css ".css-1lgzqyw{border-image-repeat:stretch;}"];
  [@css ".css-40qjh8{border-image-repeat:repeat;}"];
  [@css ".css-18yojl9{border-image-repeat:round;}"];
  [@css ".css-1jtbgrm{border-image-repeat:space;}"];
  [@css ".css-25q2l7{border-image-repeat:stretch stretch;}"];
  [@css ".css-flal31{border-image-repeat:repeat stretch;}"];
  [@css ".css-ugfecn{border-image-repeat:round stretch;}"];
  [@css ".css-xpksv5{border-image-repeat:space stretch;}"];
  [@css ".css-g990p3{border-image-repeat:stretch repeat;}"];
  [@css ".css-nrmky{border-image-repeat:repeat repeat;}"];
  [@css ".css-ydcz7d{border-image-repeat:round repeat;}"];
  [@css ".css-1n7boq8{border-image-repeat:space repeat;}"];
  [@css ".css-uyfwu3{border-image-repeat:stretch round;}"];
  [@css ".css-7u5q8i{border-image-repeat:repeat round;}"];
  [@css ".css-15yehzs{border-image-repeat:round round;}"];
  [@css ".css-1mgf3rj{border-image-repeat:space round;}"];
  [@css ".css-3wvvgz{border-image-repeat:stretch space;}"];
  [@css ".css-vop15u{border-image-repeat:repeat space;}"];
  [@css ".css-1lo6ax2{border-image-repeat:round space;}"];
  [@css ".css-1rr6g1v{border-image-repeat:space space;}"];
  [@css ".css-wsw20e{border-image:url(\"foo.png\") 10;}"];
  [@css ".css-ihtakw{border-image:url(\"foo.png\") 10%;}"];
  [@css ".css-ecvyxe{border-image:url(\"foo.png\") 10% fill;}"];
  [@css ".css-4jpuqw{border-image:url(\"foo.png\") 10 round;}"];
  [@css ".css-tujrw7{border-image:url(\"foo.png\") 10 stretch repeat;}"];
  [@css ".css-jbwxjg{border-image:url(\"foo.png\") 10 / 10px;}"];
  [@css ".css-40upsz{border-image:url(\"foo.png\") 10 / 10% / 10px;}"];
  [@css ".css-1307wxy{border-image:url(\"foo.png\") fill 10 / 10% / 10px;}"];
  [@css
    ".css-1dkg9hi{border-image:url(\"foo.png\") fill 10 / 10% / 10px space;}"
  ];
  [@css ".css-wcap5s{box-shadow:none;}"];
  [@css ".css-1vvuwu8{box-shadow:1px 1px;}"];
  [@css ".css-164fz4s{box-shadow:0 0 black;}"];
  [@css ".css-ovcbh{box-shadow:1px 2px 3px;}"];
  [@css ".css-18deu0p{box-shadow:1px 2px 3px black;}"];
  [@css ".css-ehhdim{box-shadow:1px 2px 3px 4px;}"];
  [@css ".css-95e7u7{box-shadow:1px 2px 3px 4px black;}"];
  [@css ".css-pp3m5{box-shadow:inset 1px 1px;}"];
  [@css ".css-1217iyv{box-shadow:inset 0 0 black;}"];
  [@css ".css-enzfc9{box-shadow:inset 1px 2px 3px;}"];
  [@css ".css-qqamvf{box-shadow:inset 1px 2px 3px black;}"];
  [@css ".css-3rt68i{box-shadow:inset 1px 2px 3px 4px;}"];
  [@css ".css-1wefa2o{box-shadow:inset 1px 2px 3px 4px black;}"];
  [@css
    ".css-34nxh0{box-shadow:inset 1px 2px 3px 4px black, 1px 2px 3px 4px black;}"
  ];
  [@css ".css-1x6bc4c{box-shadow:1px 1px, inset 2px 2px red;}"];
  [@css ".css-182h9r0{box-shadow:0 0 5px, inset 0 0 10px black;}"];
  [@css
    ".css-1p0s1aj{box-shadow:-1px 1px 0px 0px var(--wajqi8_1), 1px 1px 0px 0px var(--wajqi8_2), 0px -1px 0px 0px var(--wajqi8_3);}"
  ];
  [@css ".css-1jc8wv9{background-position-x:right;}"];
  [@css ".css-1yoz1eo{background-position-x:center;}"];
  [@css ".css-ylc1o{background-position-x:50%;}"];
  [@css ".css-t4e8b6{background-position-x:left, left;}"];
  [@css ".css-1gbz3e8{background-position-x:left, right;}"];
  [@css ".css-1kqqam0{background-position-x:right, left;}"];
  [@css ".css-1r9qfti{background-position-x:left, 0%;}"];
  [@css ".css-rzrgf7{background-position-x:10%, 20%, 40%;}"];
  [@css ".css-jo003j{background-position-x:0px;}"];
  [@css ".css-iha0dj{background-position-x:30px;}"];
  [@css ".css-dyllx7{background-position-x:0%, 10%, 20%, 30%;}"];
  [@css ".css-19vfubz{background-position-x:left, left, left, left, left;}"];
  [@css ".css-13f44m3{background-position-x:calc(20px);}"];
  [@css ".css-1p6bays{background-position-x:calc(20px + 1em);}"];
  [@css ".css-1jd8y1{background-position-x:calc(20px / 2);}"];
  [@css ".css-776rpr{background-position-x:calc(20px + 50%);}"];
  [@css ".css-pqvloz{background-position-x:calc(50% - 10px);}"];
  [@css ".css-vmnfxs{background-position-x:calc(-20px);}"];
  [@css ".css-1os2ua3{background-position-x:calc(-50%);}"];
  [@css ".css-1sm7ekz{background-position-x:calc(-20%);}"];
  [@css ".css-9q4vf0{background-position-x:right 20px;}"];
  [@css ".css-4dgrgq{background-position-x:left 20px;}"];
  [@css ".css-1w6xk46{background-position-x:right -50px;}"];
  [@css ".css-182iwyl{background-position-x:left -50px;}"];
  [@css ".css-1063lmj{background-position-y:bottom;}"];
  [@css ".css-66ifok{background-position-y:center;}"];
  [@css ".css-4psm4q{background-position-y:50%;}"];
  [@css ".css-15ckrc2{background-position-y:top, top;}"];
  [@css ".css-1shgw0m{background-position-y:top, bottom;}"];
  [@css ".css-1284swc{background-position-y:bottom, top;}"];
  [@css ".css-1ltu54q{background-position-y:top, 0%;}"];
  [@css ".css-p5uxs5{background-position-y:10%, 20%, 40%;}"];
  [@css ".css-1pn8nlb{background-position-y:0px;}"];
  [@css ".css-1obd6bj{background-position-y:30px;}"];
  [@css ".css-kf6jha{background-position-y:0%, 10%, 20%, 30%;}"];
  [@css ".css-1pe8kuj{background-position-y:top, top, top, top, top;}"];
  [@css ".css-1wqdbhx{background-position-y:calc(20px);}"];
  [@css ".css-14m005k{background-position-y:calc(20px + 1em);}"];
  [@css ".css-s55jw7{background-position-y:calc(20px / 2);}"];
  [@css ".css-9ijawi{background-position-y:calc(20px + 50%);}"];
  [@css ".css-rvb8j3{background-position-y:calc(50% - 10px);}"];
  [@css ".css-1ecbr20{background-position-y:calc(-20px);}"];
  [@css ".css-1ospglf{background-position-y:calc(-50%);}"];
  [@css ".css-131z41c{background-position-y:calc(-20%);}"];
  [@css ".css-qtquka{background-position-y:bottom 20px;}"];
  [@css ".css-1op61qm{background-position-y:top 20px;}"];
  [@css ".css-1u8xwd8{background-position-y:bottom -50px;}"];
  [@css ".css-7v2gyy{background-position-y:top -50px;}"];
  [@css ".css-8dfmcq{background-image:linear-gradient(45deg, blue, red);}"];
  [@css
    ".css-1dhfkl6{background-image:linear-gradient(90deg, blue 10%, red 20%);}"
  ];
  [@css ".css-1s8sfon{background-image:linear-gradient(90deg, blue 10%, red);}"];
  [@css ".css-chb7gp{background-image:linear-gradient(90deg, blue, 10%, red);}"];
  [@css ".css-13k6tpb{background-image:linear-gradient(white, black);}"];
  [@css
    ".css-jg24og{background-image:linear-gradient(to right, white, black);}"
  ];
  [@css ".css-u38gkh{background-image:linear-gradient(45deg, white, black);}"];
  [@css ".css-nx5kye{background-image:linear-gradient(white 50%, black);}"];
  [@css ".css-apk707{background-image:linear-gradient(white, #f06, black);}"];
  [@css
    ".css-9tmvr5{background-image:linear-gradient(red -50px, white calc(-25px + 50%), blue 100%);}"
  ];
  [@css
    ".css-cgkfa4{background-image:linear-gradient(45deg, blue, red), linear-gradient(red -50px, white calc(-25px + 50%), blue 100%), linear-gradient(45deg, blue, red);}"
  ];
  [@css
    ".css-1t6tdd1{background-image:linear-gradient(45deg, var(--1nuuc28_1) 25%, transparent 0%, transparent 50%, var(--1nuuc28_2) 0%, var(--1nuuc28_3) 75%, transparent 0%, transparent 100% );}"
  ];
  [@css
    ".css-1k9ac2a{background-image:repeating-linear-gradient( 45deg, var(--cs3isa_1) 0px, var(--cs3isa_2) 4px, var(--cs3isa_3) 5px, var(--cs3isa_4) 9px );}"
  ];
  [@css
    ".css-kp9ce7{background-image:linear-gradient(45deg, var(--fozuwz) 25%, transparent 25%), linear-gradient(red -50px, white calc(-25px + 50%), blue 100%), linear-gradient(45deg, blue, red);}"
  ];
  [@css ".css-12zzox3{background-image:radial-gradient(white, black);}"];
  [@css ".css-q0qgf6{background-image:radial-gradient(circle, white, black);}"];
  [@css
    ".css-1tcfjfz{background-image:radial-gradient(ellipse, white, black);}"
  ];
  [@css
    ".css-en509o{background-image:radial-gradient(circle closest-corner, white, black);}"
  ];
  [@css
    ".css-3wrxnx{background-image:radial-gradient(farthest-side, white, black);}"
  ];
  [@css
    ".css-16k1ho7{background-image:radial-gradient(circle farthest-side, white, black);}"
  ];
  [@css ".css-1f154ob{background-image:radial-gradient(50%, white, black);}"];
  [@css ".css-p4jgow{background-image:radial-gradient(60% 60%, white, black);}"];
  [@css ".css-1rin6aw{list-style-image:linear-gradient(white, black);}"];
  [@css
    ".css-1hnynj8{list-style-image:linear-gradient(to right, white, black);}"
  ];
  [@css ".css-1ybtdo7{list-style-image:linear-gradient(45deg, white, black);}"];
  [@css ".css-1la09rr{list-style-image:linear-gradient(white 50%, black);}"];
  [@css ".css-2ecjxa{list-style-image:linear-gradient(white 5px, black);}"];
  [@css ".css-1aenvci{list-style-image:linear-gradient(white, #f06, black);}"];
  [@css ".css-p7k6k1{list-style-image:linear-gradient(currentColor, black);}"];
  [@css
    ".css-1xmnnpp{list-style-image:linear-gradient(red -50px, white calc(-25px + 50%), blue 100%);}"
  ];
  [@css ".css-bnb81f{list-style-image:radial-gradient(white, black);}"];
  [@css ".css-u9uqjw{list-style-image:radial-gradient(circle, white, black);}"];
  [@css
    ".css-1t59efd{list-style-image:radial-gradient(ellipse, white, black);}"
  ];
  [@css
    ".css-1xjegz2{list-style-image:radial-gradient(closest-corner, white, black);}"
  ];
  [@css
    ".css-6xp6h6{list-style-image:radial-gradient(circle closest-corner, white, black);}"
  ];
  [@css
    ".css-3wp3jy{list-style-image:radial-gradient(farthest-side, white, black);}"
  ];
  [@css
    ".css-1974que{list-style-image:radial-gradient(circle farthest-side, white, black);}"
  ];
  [@css ".css-iw2e1f{list-style-image:radial-gradient(50%, white, black);}"];
  [@css
    ".css-1uj8vpi{list-style-image:radial-gradient(60% 60%, white, black);}"
  ];
  [@css ".css-nlce11{image-rendering:auto;}"];
  [@css ".css-w1kv1b{image-rendering:smooth;}"];
  [@css ".css-1m0a9y{image-rendering:high-quality;}"];
  [@css ".css-1mqdn7{image-rendering:pixelated;}"];
  [@css ".css-1y2aple{image-rendering:crisp-edges;}"];
  [@css ".css-1g8szvx{background-position:bottom;}"];
  [@css ".css-f7ospw{background-position-y:0;}"];
  [@css ".css-1kjznkm{background-position:0 0;}"];
  [@css ".css-1bl32a6{background-position:1rem 0;}"];
  [@css ".css-1wq1jht{background-position:bottom 10px right;}"];
  [@css ".css-1as6olp{background-position:bottom 10px right 20px;}"];
  [@css ".css-qs5wp7{background-position:0 0, center;}"];
  [@css ".css-12pup48{object-position:top;}"];
  [@css ".css-1cqlmht{object-position:bottom;}"];
  [@css ".css-5hf4l3{object-position:left;}"];
  [@css ".css-1oi35bn{object-position:right;}"];
  [@css ".css-177iv16{object-position:center;}"];
  [@css ".css-1hf6vat{object-position:25% 75%;}"];
  [@css ".css-gmpahx{object-position:25%;}"];
  [@css ".css-19fw3t3{object-position:0 0;}"];
  [@css ".css-ix8q21{object-position:1cm 2cm;}"];
  [@css ".css-o8e6sk{object-position:10ch 8em;}"];
  [@css ".css-rnh30h{object-position:bottom 10px right 20px;}"];
  [@css ".css-3d7ga6{object-position:right 3em bottom 10px;}"];
  [@css ".css-qadmnp{object-position:top 0 right 10px;}"];
  [@css ".css-5cdmx5{object-position:inherit;}"];
  [@css ".css-zei4fb{object-position:initial;}"];
  [@css ".css-1skaxbw{object-position:revert;}"];
  [@css ".css-13lsm6p{object-position:revert-layer;}"];
  [@css ".css-184xv3x{object-position:unset;}"];
  [@css
    "@keyframes keyframe-1b5h4ts{0%{background-position:0 0;}100%{background-position:1rem 0;}}"
  ];
  [@css.classes
    [
      ("css-u539s1", 11, "input.re:11"),
      ("css-1m8xfn3", 12, "input.re:12"),
      ("css-2mn1vi", 13, "input.re:13"),
      ("css-k33bak", 14, "input.re:14"),
      ("css-j1kxlb", 15, "input.re:15"),
      ("css-n6l3ui", 16, "input.re:16"),
      ("css-119enuv", 17, "input.re:17"),
      ("css-kxzzzu", 18, "input.re:18"),
      ("css-5kq7dk", 19, "input.re:19"),
      ("css-iy46ou", 20, "input.re:20"),
      ("css-1woc8v1", 21, "input.re:21"),
      ("css-beotqo", 22, "input.re:22"),
      ("css-hncq08", 23, "input.re:23"),
      ("css-vmv9vf", 24, "input.re:24"),
      ("css-1s9o6s6", 25, "input.re:25"),
      ("css-19ar71u", 26, "input.re:26"),
      ("css-16p5eil", 27, "input.re:27"),
      ("css-2s0yt5", 28, "input.re:28"),
      ("css-o2so9i", 29, "input.re:29"),
      ("css-qf7a4m", 30, "input.re:30"),
      ("css-y3avcm", 31, "input.re:31"),
      ("css-ig3zzb", 32, "input.re:32"),
      ("css-12xfujw", 33, "input.re:33"),
      ("css-l1oc0c", 34, "input.re:34"),
      ("css-r4v37o", 35, "input.re:35"),
      ("css-1gd16eu", 36, "input.re:36"),
      ("css-1scswy7", 37, "input.re:37"),
      ("css-10oi2zc", 38, "input.re:38"),
      ("css-1kxw189", 39, "input.re:39"),
      ("css-s9z8vw", 40, "input.re:40"),
      ("css-1146ven", 41, "input.re:41"),
      ("css-99lox", 42, "input.re:42"),
      ("css-1d9u8zz", 43, "input.re:43"),
      ("css-rcooxr", 44, "input.re:44"),
      ("css-rit7b", 45, "input.re:45"),
      ("css-1p1qu2", 46, "input.re:46"),
      ("css-17iq7lf", 47, "input.re:47"),
      ("css-4ro7ac", 48, "input.re:48"),
      ("css-edsigr", 49, "input.re:50"),
      ("css-wnnpju", 50, "input.re:51"),
      ("css-1qn4ssl", 51, "input.re:52"),
      ("css-12d8pz9", 52, "input.re:53"),
      ("css-11gw0hz", 53, "input.re:55"),
      ("css-egdwg8", 54, "input.re:57"),
      ("css-1pg1uow", 55, "input.re:59"),
      ("css-1bll3k2", 56, "input.re:60"),
      ("css-9samiv", 57, "input.re:61"),
      ("css-1s5kl58", 58, "input.re:62"),
      ("css-nnk0i2", 59, "input.re:63"),
      ("css-8xly34", 60, "input.re:64"),
      ("css-1lq2mu1", 61, "input.re:65"),
      ("css-10a400f", 62, "input.re:66"),
      ("css-17kywux", 63, "input.re:67"),
      ("css-1gjfpu1", 64, "input.re:68"),
      ("css-12fxb4r", 65, "input.re:69"),
      ("css-1wjwj0m", 66, "input.re:70"),
      ("css-130h6d4", 67, "input.re:71"),
      ("css-hfln51", 68, "input.re:72"),
      ("css-1z0rvno", 69, "input.re:73"),
      ("css-1n8xr21", 70, "input.re:74"),
      ("css-99of39", 71, "input.re:75"),
      ("css-1dyytj2", 72, "input.re:76"),
      ("css-16i3nop", 73, "input.re:77"),
      ("css-f8erz", 74, "input.re:78"),
      ("css-bzorrn", 75, "input.re:79"),
      ("css-qvnuho", 76, "input.re:80"),
      ("css-1cia7fr", 77, "input.re:81"),
      ("css-1rs9syy", 78, "input.re:82"),
      ("css-1izqna2", 79, "input.re:83"),
      ("css-1i5bo0j", 80, "input.re:84"),
      ("css-1789tef", 81, "input.re:85"),
      ("css-2fau0b", 82, "input.re:86"),
      ("css-1o3v0ij", 83, "input.re:87"),
      ("css-oeaser", 84, "input.re:88"),
      ("css-17tww9c", 85, "input.re:89"),
      ("css-163y34d", 86, "input.re:90"),
      ("css-11vlx3f", 87, "input.re:91"),
      ("css-10g2rpv", 88, "input.re:92"),
      ("css-z2jr6n", 89, "input.re:93"),
      ("css-1c58k4h", 90, "input.re:94"),
      ("css-q1833n", 91, "input.re:95"),
      ("css-m222mp", 92, "input.re:96"),
      ("css-1a6k0uj", 93, "input.re:97"),
      ("css-1ciqf9f", 94, "input.re:98"),
      ("css-x93pi1", 95, "input.re:99"),
      ("css-1n8h1ys", 96, "input.re:100"),
      ("css-1y1740s", 97, "input.re:101"),
      ("css-dajud1", 98, "input.re:102"),
      ("css-1on87", 99, "input.re:103"),
      ("css-1opnhu9", 100, "input.re:104"),
      ("css-a9sa4n", 101, "input.re:105"),
      ("css-14pqseh", 102, "input.re:106"),
      ("css-s0wi3h", 103, "input.re:107"),
      ("css-181494", 104, "input.re:108"),
      ("css-11csz6d", 105, "input.re:109"),
      ("css-15emot8", 106, "input.re:110"),
      ("css-1twg3j6", 107, "input.re:111"),
      ("css-1q8gpjm", 108, "input.re:112"),
      ("css-cc5jmk", 109, "input.re:113"),
      ("css-isc28e", 110, "input.re:114"),
      ("css-1m3itl", 111, "input.re:115"),
      ("css-9diwlh", 112, "input.re:116"),
      ("css-1hwwq11", 113, "input.re:117"),
      ("css-1b6gp7g", 114, "input.re:118"),
      ("css-nna4jo", 115, "input.re:119"),
      ("css-ux96gv", 116, "input.re:120"),
      ("css-6g3cff", 117, "input.re:121"),
      ("css-3r17qf", 118, "input.re:122"),
      ("css-1cvm5k1", 119, "input.re:123"),
      ("css-blase5", 120, "input.re:124"),
      ("css-q9e0p2", 121, "input.re:125"),
      ("css-jhtf5t", 122, "input.re:126"),
      ("css-1gh6qjo", 123, "input.re:127"),
      ("css-1jdd7j5", 124, "input.re:128"),
      ("css-1j8qcmr", 125, "input.re:129"),
      ("css-10xw9kj", 126, "input.re:130"),
      ("css-1aeff8", 127, "input.re:131"),
      ("css-1d9vjvn", 128, "input.re:132"),
      ("css-daklhu", 129, "input.re:133"),
      ("css-fiuw24", 130, "input.re:134"),
      ("css-663mw1", 131, "input.re:135"),
      ("css-e2qoqf", 132, "input.re:136"),
      ("css-si47kq", 133, "input.re:137"),
      ("css-yxxzjr", 134, "input.re:138"),
      ("css-13265u7", 135, "input.re:139"),
      ("css-pq454p", 136, "input.re:140"),
      ("css-1ai7820", 137, "input.re:141"),
      ("css-r202g5", 138, "input.re:142"),
      ("css-17h5hvk", 139, "input.re:143"),
      ("css-dk521y", 140, "input.re:144"),
      ("css-1lgzqyw", 141, "input.re:145"),
      ("css-40qjh8", 142, "input.re:146"),
      ("css-18yojl9", 143, "input.re:147"),
      ("css-1jtbgrm", 144, "input.re:148"),
      ("css-25q2l7", 145, "input.re:149"),
      ("css-flal31", 146, "input.re:150"),
      ("css-ugfecn", 147, "input.re:151"),
      ("css-xpksv5", 148, "input.re:152"),
      ("css-g990p3", 149, "input.re:153"),
      ("css-nrmky", 150, "input.re:154"),
      ("css-ydcz7d", 151, "input.re:155"),
      ("css-1n7boq8", 152, "input.re:156"),
      ("css-uyfwu3", 153, "input.re:157"),
      ("css-7u5q8i", 154, "input.re:158"),
      ("css-15yehzs", 155, "input.re:159"),
      ("css-1mgf3rj", 156, "input.re:160"),
      ("css-3wvvgz", 157, "input.re:161"),
      ("css-vop15u", 158, "input.re:162"),
      ("css-1lo6ax2", 159, "input.re:163"),
      ("css-1rr6g1v", 160, "input.re:164"),
      ("css-wsw20e", 161, "input.re:165"),
      ("css-ihtakw", 162, "input.re:166"),
      ("css-ecvyxe", 163, "input.re:167"),
      ("css-4jpuqw", 164, "input.re:168"),
      ("css-tujrw7", 165, "input.re:169"),
      ("css-jbwxjg", 166, "input.re:170"),
      ("css-40upsz", 167, "input.re:171"),
      ("css-1307wxy", 168, "input.re:172"),
      ("css-1dkg9hi", 169, "input.re:173"),
      ("css-wcap5s", 170, "input.re:176"),
      ("css-1vvuwu8", 171, "input.re:179"),
      ("css-164fz4s", 172, "input.re:181"),
      ("css-ovcbh", 173, "input.re:183"),
      ("css-18deu0p", 174, "input.re:185"),
      ("css-ehhdim", 175, "input.re:187"),
      ("css-95e7u7", 176, "input.re:189"),
      ("css-pp3m5", 177, "input.re:192"),
      ("css-1217iyv", 178, "input.re:194"),
      ("css-enzfc9", 179, "input.re:196"),
      ("css-qqamvf", 180, "input.re:198"),
      ("css-3rt68i", 181, "input.re:200"),
      ("css-1wefa2o", 182, "input.re:202"),
      ("css-34nxh0", 183, "input.re:204"),
      ("css-1x6bc4c", 184, "input.re:205"),
      ("css-182h9r0", 185, "input.re:206"),
      ("css-1p0s1aj", 186, "input.re:208"),
      ("css-1jc8wv9", 187, "input.re:214"),
      ("css-1yoz1eo", 188, "input.re:215"),
      ("css-ylc1o", 189, "input.re:216"),
      ("css-t4e8b6", 190, "input.re:217"),
      ("css-1gbz3e8", 191, "input.re:218"),
      ("css-1kqqam0", 192, "input.re:219"),
      ("css-1r9qfti", 193, "input.re:220"),
      ("css-rzrgf7", 194, "input.re:221"),
      ("css-jo003j", 195, "input.re:222"),
      ("css-iha0dj", 196, "input.re:223"),
      ("css-dyllx7", 197, "input.re:224"),
      ("css-19vfubz", 198, "input.re:225"),
      ("css-13f44m3", 199, "input.re:226"),
      ("css-1p6bays", 200, "input.re:227"),
      ("css-1jd8y1", 201, "input.re:228"),
      ("css-776rpr", 202, "input.re:229"),
      ("css-pqvloz", 203, "input.re:230"),
      ("css-vmnfxs", 204, "input.re:231"),
      ("css-1os2ua3", 205, "input.re:232"),
      ("css-1sm7ekz", 206, "input.re:233"),
      ("css-9q4vf0", 207, "input.re:234"),
      ("css-4dgrgq", 208, "input.re:235"),
      ("css-1w6xk46", 209, "input.re:236"),
      ("css-182iwyl", 210, "input.re:237"),
      ("css-1063lmj", 211, "input.re:239"),
      ("css-66ifok", 212, "input.re:240"),
      ("css-4psm4q", 213, "input.re:241"),
      ("css-15ckrc2", 214, "input.re:242"),
      ("css-1shgw0m", 215, "input.re:243"),
      ("css-1284swc", 216, "input.re:244"),
      ("css-1ltu54q", 217, "input.re:245"),
      ("css-p5uxs5", 218, "input.re:246"),
      ("css-1pn8nlb", 219, "input.re:247"),
      ("css-1obd6bj", 220, "input.re:248"),
      ("css-kf6jha", 221, "input.re:249"),
      ("css-1pe8kuj", 222, "input.re:250"),
      ("css-1wqdbhx", 223, "input.re:251"),
      ("css-14m005k", 224, "input.re:252"),
      ("css-s55jw7", 225, "input.re:253"),
      ("css-9ijawi", 226, "input.re:254"),
      ("css-rvb8j3", 227, "input.re:255"),
      ("css-1ecbr20", 228, "input.re:256"),
      ("css-1ospglf", 229, "input.re:257"),
      ("css-131z41c", 230, "input.re:258"),
      ("css-qtquka", 231, "input.re:259"),
      ("css-1op61qm", 232, "input.re:260"),
      ("css-1u8xwd8", 233, "input.re:261"),
      ("css-7v2gyy", 234, "input.re:262"),
      ("css-8dfmcq", 235, "input.re:266"),
      ("css-1dhfkl6", 236, "input.re:267"),
      ("css-1s8sfon", 237, "input.re:268"),
      ("css-chb7gp", 238, "input.re:269"),
      ("css-13k6tpb", 239, "input.re:270"),
      ("css-jg24og", 240, "input.re:271"),
      ("css-u38gkh", 241, "input.re:272"),
      ("css-nx5kye", 242, "input.re:273"),
      ("css-apk707", 243, "input.re:274"),
      ("css-9tmvr5", 244, "input.re:276"),
      ("css-cgkfa4", 245, "input.re:279"),
      ("css-1t6tdd1", 246, "input.re:288"),
      ("css-1k9ac2a", 247, "input.re:302"),
      ("css-kp9ce7", 248, "input.re:315"),
      ("css-12zzox3", 249, "input.re:326"),
      ("css-q0qgf6", 250, "input.re:327"),
      ("css-1tcfjfz", 251, "input.re:328"),
      ("css-en509o", 252, "input.re:330"),
      ("css-3wrxnx", 253, "input.re:332"),
      ("css-16k1ho7", 254, "input.re:334"),
      ("css-1f154ob", 255, "input.re:336"),
      ("css-p4jgow", 256, "input.re:337"),
      ("css-1rin6aw", 257, "input.re:340"),
      ("css-1hnynj8", 258, "input.re:341"),
      ("css-1ybtdo7", 259, "input.re:342"),
      ("css-1la09rr", 260, "input.re:343"),
      ("css-2ecjxa", 261, "input.re:344"),
      ("css-1aenvci", 262, "input.re:345"),
      ("css-p7k6k1", 263, "input.re:346"),
      ("css-1xmnnpp", 264, "input.re:348"),
      ("css-bnb81f", 265, "input.re:350"),
      ("css-u9uqjw", 266, "input.re:351"),
      ("css-1t59efd", 267, "input.re:352"),
      ("css-1xjegz2", 268, "input.re:353"),
      ("css-6xp6h6", 269, "input.re:355"),
      ("css-3wp3jy", 270, "input.re:357"),
      ("css-1974que", 271, "input.re:359"),
      ("css-iw2e1f", 272, "input.re:361"),
      ("css-1uj8vpi", 273, "input.re:362"),
      ("css-nlce11", 274, "input.re:384"),
      ("css-w1kv1b", 275, "input.re:385"),
      ("css-1m0a9y", 276, "input.re:386"),
      ("css-1mqdn7", 277, "input.re:387"),
      ("css-1y2aple", 278, "input.re:388"),
      ("css-1g8szvx", 279, "input.re:428"),
      ("css-f7ospw", 280, "input.re:430"),
      ("css-1kjznkm", 281, "input.re:431"),
      ("css-1bl32a6", 282, "input.re:432"),
      ("css-1wq1jht", 283, "input.re:433"),
      ("css-1as6olp", 284, "input.re:434"),
      ("css-qs5wp7", 285, "input.re:435"),
      ("css-12pup48", 286, "input.re:438"),
      ("css-1cqlmht", 287, "input.re:439"),
      ("css-5hf4l3", 288, "input.re:440"),
      ("css-1oi35bn", 289, "input.re:441"),
      ("css-177iv16", 290, "input.re:442"),
      ("css-1hf6vat", 291, "input.re:444"),
      ("css-gmpahx", 292, "input.re:445"),
      ("css-19fw3t3", 293, "input.re:447"),
      ("css-ix8q21", 294, "input.re:448"),
      ("css-o8e6sk", 295, "input.re:449"),
      ("css-rnh30h", 296, "input.re:451"),
      ("css-3d7ga6", 297, "input.re:452"),
      ("css-qadmnp", 298, "input.re:453"),
      ("css-5cdmx5", 299, "input.re:455"),
      ("css-zei4fb", 300, "input.re:456"),
      ("css-1skaxbw", 301, "input.re:457"),
      ("css-13lsm6p", 302, "input.re:458"),
      ("css-184xv3x", 303, "input.re:459"),
    ]
  ];
  module Color = {
    module Background = {
      let boxDark = `hex("000000");
    };
    module Shadow = {
      let elevation1 = `rgba((0, 0, 0, `num(0.03)));
    };
  };
  
  CSS.make("css-u539s1", []);
  CSS.make("css-1m8xfn3", []);
  CSS.make("css-2mn1vi", []);
  CSS.make("css-k33bak", []);
  CSS.make("css-j1kxlb", []);
  CSS.make("css-n6l3ui", []);
  CSS.make("css-119enuv", []);
  CSS.make("css-kxzzzu", []);
  CSS.make("css-5kq7dk", []);
  CSS.make("css-iy46ou", []);
  CSS.make("css-1woc8v1", []);
  CSS.make("css-beotqo", []);
  CSS.make("css-hncq08", []);
  CSS.make("css-vmv9vf", []);
  CSS.make("css-1s9o6s6", []);
  CSS.make("css-19ar71u", []);
  CSS.make("css-16p5eil", []);
  CSS.make("css-2s0yt5", []);
  CSS.make("css-o2so9i", []);
  CSS.make("css-qf7a4m", []);
  CSS.make("css-y3avcm", []);
  CSS.make("css-ig3zzb", []);
  CSS.make("css-12xfujw", []);
  CSS.make("css-l1oc0c", []);
  CSS.make("css-r4v37o", []);
  CSS.make("css-1gd16eu", []);
  CSS.make("css-1scswy7", []);
  CSS.make("css-10oi2zc", []);
  CSS.make("css-1kxw189", []);
  CSS.make("css-s9z8vw", []);
  CSS.make("css-1146ven", []);
  CSS.make("css-99lox", []);
  CSS.make("css-1d9u8zz", []);
  CSS.make("css-rcooxr", []);
  CSS.make("css-rit7b", []);
  CSS.make("css-1p1qu2", []);
  CSS.make("css-17iq7lf", []);
  CSS.make("css-4ro7ac", []);
  
  CSS.make("css-edsigr", []);
  CSS.make("css-wnnpju", []);
  CSS.make("css-1qn4ssl", []);
  CSS.make("css-12d8pz9", []);
  
  CSS.make("css-11gw0hz", []);
  CSS.make("css-egdwg8", []);
  CSS.make("css-1pg1uow", []);
  CSS.make("css-1bll3k2", []);
  CSS.make("css-9samiv", []);
  CSS.make("css-1s5kl58", []);
  CSS.make("css-nnk0i2", []);
  CSS.make("css-8xly34", []);
  CSS.make("css-1lq2mu1", []);
  CSS.make("css-10a400f", []);
  CSS.make("css-17kywux", []);
  CSS.make("css-1gjfpu1", []);
  CSS.make("css-12fxb4r", []);
  CSS.make("css-1wjwj0m", []);
  CSS.make("css-130h6d4", []);
  CSS.make("css-hfln51", []);
  CSS.make("css-1z0rvno", []);
  CSS.make("css-1n8xr21", []);
  CSS.make("css-99of39", []);
  CSS.make("css-1dyytj2", []);
  CSS.make("css-16i3nop", []);
  CSS.make("css-f8erz", []);
  CSS.make("css-bzorrn", []);
  CSS.make("css-qvnuho", []);
  CSS.make("css-1cia7fr", []);
  CSS.make("css-1rs9syy", []);
  CSS.make("css-1izqna2", []);
  CSS.make("css-1i5bo0j", []);
  CSS.make("css-1789tef", []);
  CSS.make("css-2fau0b", []);
  CSS.make("css-1o3v0ij", []);
  CSS.make("css-oeaser", []);
  CSS.make("css-17tww9c", []);
  CSS.make("css-163y34d", []);
  CSS.make("css-11vlx3f", []);
  CSS.make("css-10g2rpv", []);
  CSS.make("css-z2jr6n", []);
  CSS.make("css-1c58k4h", []);
  CSS.make("css-q1833n", []);
  CSS.make("css-m222mp", []);
  CSS.make("css-1a6k0uj", []);
  CSS.make("css-1ciqf9f", []);
  CSS.make("css-x93pi1", []);
  CSS.make("css-1n8h1ys", []);
  CSS.make("css-1y1740s", []);
  CSS.make("css-dajud1", []);
  CSS.make("css-1on87", []);
  CSS.make("css-1opnhu9", []);
  CSS.make("css-a9sa4n", []);
  CSS.make("css-14pqseh", []);
  CSS.make("css-s0wi3h", []);
  CSS.make("css-181494", []);
  CSS.make("css-11csz6d", []);
  CSS.make("css-15emot8", []);
  CSS.make("css-1twg3j6", []);
  CSS.make("css-1q8gpjm", []);
  CSS.make("css-cc5jmk", []);
  CSS.make("css-isc28e", []);
  CSS.make("css-1m3itl", []);
  CSS.make("css-9diwlh", []);
  CSS.make("css-1hwwq11", []);
  CSS.make("css-1b6gp7g", []);
  CSS.make("css-nna4jo", []);
  CSS.make("css-ux96gv", []);
  CSS.make("css-6g3cff", []);
  CSS.make("css-3r17qf", []);
  CSS.make("css-1cvm5k1", []);
  CSS.make("css-blase5", []);
  CSS.make("css-q9e0p2", []);
  CSS.make("css-jhtf5t", []);
  CSS.make("css-1gh6qjo", []);
  CSS.make("css-1jdd7j5", []);
  CSS.make("css-1j8qcmr", []);
  CSS.make("css-10xw9kj", []);
  CSS.make("css-1aeff8", []);
  CSS.make("css-1d9vjvn", []);
  CSS.make("css-daklhu", []);
  CSS.make("css-fiuw24", []);
  CSS.make("css-663mw1", []);
  CSS.make("css-e2qoqf", []);
  CSS.make("css-si47kq", []);
  CSS.make("css-yxxzjr", []);
  CSS.make("css-13265u7", []);
  CSS.make("css-pq454p", []);
  CSS.make("css-1ai7820", []);
  CSS.make("css-r202g5", []);
  CSS.make("css-17h5hvk", []);
  CSS.make("css-dk521y", []);
  CSS.make("css-1lgzqyw", []);
  CSS.make("css-40qjh8", []);
  CSS.make("css-18yojl9", []);
  CSS.make("css-1jtbgrm", []);
  CSS.make("css-25q2l7", []);
  CSS.make("css-flal31", []);
  CSS.make("css-ugfecn", []);
  CSS.make("css-xpksv5", []);
  CSS.make("css-g990p3", []);
  CSS.make("css-nrmky", []);
  CSS.make("css-ydcz7d", []);
  CSS.make("css-1n7boq8", []);
  CSS.make("css-uyfwu3", []);
  CSS.make("css-7u5q8i", []);
  CSS.make("css-15yehzs", []);
  CSS.make("css-1mgf3rj", []);
  CSS.make("css-3wvvgz", []);
  CSS.make("css-vop15u", []);
  CSS.make("css-1lo6ax2", []);
  CSS.make("css-1rr6g1v", []);
  CSS.make("css-wsw20e", []);
  CSS.make("css-ihtakw", []);
  CSS.make("css-ecvyxe", []);
  CSS.make("css-4jpuqw", []);
  CSS.make("css-tujrw7", []);
  CSS.make("css-jbwxjg", []);
  CSS.make("css-40upsz", []);
  CSS.make("css-1307wxy", []);
  CSS.make("css-1dkg9hi", []);
  
  CSS.make("css-wcap5s", []);
  
  CSS.make("css-1vvuwu8", []);
  
  CSS.make("css-164fz4s", []);
  
  CSS.make("css-ovcbh", []);
  
  CSS.make("css-18deu0p", []);
  
  CSS.make("css-ehhdim", []);
  
  CSS.make("css-95e7u7", []);
  
  CSS.make("css-pp3m5", []);
  
  CSS.make("css-1217iyv", []);
  
  CSS.make("css-enzfc9", []);
  
  CSS.make("css-qqamvf", []);
  
  CSS.make("css-3rt68i", []);
  
  CSS.make("css-1wefa2o", []);
  
  CSS.make("css-34nxh0", []);
  CSS.make("css-1x6bc4c", []);
  CSS.make("css-182h9r0", []);
  CSS.make(
    "css-1p0s1aj",
    [
      ("--wajqi8_1", CSS.Types.Color.toString(Color.Shadow.elevation1)),
      ("--wajqi8_2", CSS.Types.Color.toString(Color.Shadow.elevation1)),
      ("--wajqi8_3", CSS.Types.Color.toString(Color.Shadow.elevation1)),
    ],
  );
  
  CSS.make("css-1jc8wv9", []);
  CSS.make("css-1yoz1eo", []);
  CSS.make("css-ylc1o", []);
  CSS.make("css-t4e8b6", []);
  CSS.make("css-1gbz3e8", []);
  CSS.make("css-1kqqam0", []);
  CSS.make("css-1r9qfti", []);
  CSS.make("css-rzrgf7", []);
  CSS.make("css-jo003j", []);
  CSS.make("css-iha0dj", []);
  CSS.make("css-dyllx7", []);
  CSS.make("css-19vfubz", []);
  CSS.make("css-13f44m3", []);
  CSS.make("css-1p6bays", []);
  CSS.make("css-1jd8y1", []);
  CSS.make("css-776rpr", []);
  CSS.make("css-pqvloz", []);
  CSS.make("css-vmnfxs", []);
  CSS.make("css-1os2ua3", []);
  CSS.make("css-1sm7ekz", []);
  CSS.make("css-9q4vf0", []);
  CSS.make("css-4dgrgq", []);
  CSS.make("css-1w6xk46", []);
  CSS.make("css-182iwyl", []);
  CSS.make("css-9q4vf0", []);
  CSS.make("css-1063lmj", []);
  CSS.make("css-66ifok", []);
  CSS.make("css-4psm4q", []);
  CSS.make("css-15ckrc2", []);
  CSS.make("css-1shgw0m", []);
  CSS.make("css-1284swc", []);
  CSS.make("css-1ltu54q", []);
  CSS.make("css-p5uxs5", []);
  CSS.make("css-1pn8nlb", []);
  CSS.make("css-1obd6bj", []);
  CSS.make("css-kf6jha", []);
  CSS.make("css-1pe8kuj", []);
  CSS.make("css-1wqdbhx", []);
  CSS.make("css-14m005k", []);
  CSS.make("css-s55jw7", []);
  CSS.make("css-9ijawi", []);
  CSS.make("css-rvb8j3", []);
  CSS.make("css-1ecbr20", []);
  CSS.make("css-1ospglf", []);
  CSS.make("css-131z41c", []);
  CSS.make("css-qtquka", []);
  CSS.make("css-1op61qm", []);
  CSS.make("css-1u8xwd8", []);
  CSS.make("css-7v2gyy", []);
  CSS.make("css-qtquka", []);
  
  CSS.make("css-8dfmcq", []);
  CSS.make("css-1dhfkl6", []);
  CSS.make("css-1s8sfon", []);
  CSS.make("css-chb7gp", []);
  CSS.make("css-13k6tpb", []);
  CSS.make("css-jg24og", []);
  CSS.make("css-u38gkh", []);
  CSS.make("css-nx5kye", []);
  CSS.make("css-apk707", []);
  CSS.make("css-9tmvr5", []);
  CSS.make("css-cgkfa4", []);
  let color = `hex("333");
  CSS.make(
    "css-1t6tdd1",
    [
      ("--1nuuc28_1", CSS.Types.Color.toString(color)),
      ("--1nuuc28_2", CSS.Types.Color.toString(color)),
      ("--1nuuc28_3", CSS.Types.Color.toString(color)),
    ],
  );
  CSS.make(
    "css-1k9ac2a",
    [
      ("--cs3isa_1", CSS.Types.Color.toString(color)),
      ("--cs3isa_2", CSS.Types.Color.toString(color)),
      ("--cs3isa_3", CSS.Types.Color.toString(color)),
      ("--cs3isa_4", CSS.Types.Color.toString(color)),
    ],
  );
  
  CSS.make(
    "css-kp9ce7",
    [("--fozuwz", CSS.Types.Color.toString(Color.Background.boxDark))],
  );
  
  CSS.make("css-12zzox3", []);
  CSS.make("css-q0qgf6", []);
  CSS.make("css-1tcfjfz", []);
  CSS.make("css-en509o", []);
  CSS.make("css-3wrxnx", []);
  CSS.make("css-16k1ho7", []);
  CSS.make("css-1f154ob", []);
  CSS.make("css-p4jgow", []);
  
  CSS.make("css-1rin6aw", []);
  CSS.make("css-1hnynj8", []);
  CSS.make("css-1ybtdo7", []);
  CSS.make("css-1la09rr", []);
  CSS.make("css-2ecjxa", []);
  CSS.make("css-1aenvci", []);
  CSS.make("css-p7k6k1", []);
  CSS.make("css-1xmnnpp", []);
  CSS.make("css-bnb81f", []);
  CSS.make("css-u9uqjw", []);
  CSS.make("css-1t59efd", []);
  CSS.make("css-1xjegz2", []);
  CSS.make("css-6xp6h6", []);
  CSS.make("css-3wp3jy", []);
  CSS.make("css-1974que", []);
  CSS.make("css-iw2e1f", []);
  CSS.make("css-1uj8vpi", []);
  
  CSS.make("css-nlce11", []);
  CSS.make("css-w1kv1b", []);
  CSS.make("css-1m0a9y", []);
  CSS.make("css-1mqdn7", []);
  CSS.make("css-1y2aple", []);
  
  CSS.make("css-1g8szvx", []);
  CSS.make("css-ylc1o", []);
  CSS.make("css-f7ospw", []);
  CSS.make("css-1kjznkm", []);
  CSS.make("css-1bl32a6", []);
  CSS.make("css-1wq1jht", []);
  CSS.make("css-1as6olp", []);
  CSS.make("css-qs5wp7", []);
  
  CSS.make("css-12pup48", []);
  CSS.make("css-1cqlmht", []);
  CSS.make("css-5hf4l3", []);
  CSS.make("css-1oi35bn", []);
  CSS.make("css-177iv16", []);
  
  CSS.make("css-1hf6vat", []);
  CSS.make("css-gmpahx", []);
  
  CSS.make("css-19fw3t3", []);
  CSS.make("css-ix8q21", []);
  CSS.make("css-o8e6sk", []);
  
  CSS.make("css-rnh30h", []);
  CSS.make("css-3d7ga6", []);
  CSS.make("css-qadmnp", []);
  
  CSS.make("css-5cdmx5", []);
  CSS.make("css-zei4fb", []);
  CSS.make("css-1skaxbw", []);
  CSS.make("css-13lsm6p", []);
  CSS.make("css-184xv3x", []);
  
  let _loadingKeyframes = CSS.Types.AnimationName.make("keyframe-1b5h4ts");
