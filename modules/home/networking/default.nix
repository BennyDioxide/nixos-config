{
  flake,
  lib,
  pkgs,
  ...
}:
let
  inherit (pkgs.stdenv.hostPlatform) system isDarwin;
  inherit (flake.inputs) crychic cressida;
in
{
  imports = [
    ./irc.nix
  ];

  services.syncthing.enable = isDarwin;

  home.packages =
    with pkgs;
    [
      # brave

      localsend

      telegram-desktop
      # revolt-desktop
      crychic.packages.${system}.default
      cressida.packages.${system}.default
      # slack
    ]
    ++ lib.optionals (!isDarwin) [
      # (discord.override {
      #   # withOpenASAR = true;
      #   withVencord = true;
      # })
    ];
}
