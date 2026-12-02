{
  flake,
  config,
  pkgs,
  ...
}:
{
  imports = [
    flake.inputs.steam-presence.nixosModules.steam-presence
  ];
  programs.steam = {
    enable = true;
    package = pkgs.steam.override {
      extraEnv = {
        GI_TYPELIB_PATH = "/usr/lib/girepository-1.0:/usr/lib64/girepository-1.0";
      };
    };
    extraPackages = with pkgs; [
      # steam-runtime-launch-options
      gobject-introspection
      gtk3
      (python3.withPackages (p: [ p.pygobject3 ]))

      libgdiplus
      sqlite
    ];
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server

    presence.enable = true;
    presence.userIds = [ "76561199228879259" ];
    presence.steamApiKeyFile = config.age.secrets.steam.path;
  };
}
