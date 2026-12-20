{ pkgs, ... }:

let
  inherit (pkgs.stdenv.hostPlatform) isLinux;
in
{
  xdg.mimeApps.associations.added."inode/directory" = [
    "emacs.desktop"
    "emacsclient.desktop"
  ];

  services.emacs.enable = isLinux;
  programs.emacs.enable = isLinux;
}
