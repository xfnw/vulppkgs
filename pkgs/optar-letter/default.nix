{ optar }:

optar.overrideAttrs (finalAttrs: prevAttrs: {
  patches = (prevAttrs.patches or [ ]) ++ [
    ./letter.patch
  ];
})
