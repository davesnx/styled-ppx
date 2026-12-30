  $ refmt --parse re --print ml input.re > output.ml
  $ ../../../standalone.exe --impl output.ml -o output.ml
  $ refmt --parse ml --print re output.ml | grep -E '@keyframes|animation-name:var|animation:var|~vars|toStyleVars|Height.toString'
    "@keyframes keyframe-18lxia8{0%{height:var(--1qjy03n);}100%{height:var(--1obl5py);}}"
    ".css-1nyng5j{-webkit-animation-name:var(--hznj7g);animation-name:var(--hznj7g);-webkit-animation-duration:180ms;animation-duration:180ms;}"
    ".css-1gvwj0i{-webkit-animation:var(--1quvgfm) 180ms ease-out 0s 1 normal both;animation:var(--1quvgfm) 180ms ease-out 0s 1 normal both;}"
      ~vars=[
        ("--1qjy03n", CSS.Types.Height.toString(prev)),
        ("--1obl5py", CSS.Types.Height.toString(current)),
      CSS.Types.AnimationName.toStyleVars("--hznj7g", animation),
      CSS.Types.AnimationName.toStyleVars("--1quvgfm", animation),
