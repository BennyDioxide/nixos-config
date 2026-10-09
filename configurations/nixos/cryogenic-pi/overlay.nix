{ unstablePkgs, ... }:
let
  overlay = final: prev: {
    inherit (unstablePkgs)
      nushell
      steelix
      zed-editor
      ghostty
      kitty
      ;
  };
in
{
  nixpkgs.overlays = [ overlay ];
}
