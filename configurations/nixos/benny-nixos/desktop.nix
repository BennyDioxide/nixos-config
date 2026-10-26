{ pkgs, ... }:

{

  services.xserver = {
    enable = true;
    excludePackages = with pkgs; [ xterm ];
  };

  services.displayManager = {
    defaultSession = "hyprland-uwsm";
    autoLogin = {
      enable = true;
      user = "benny";
    };
  };

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = { };
  };

  # services.desktopManager.plasma6.enable = true;

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    oxygen
    elisa
  ];

  programs.hyprland.enable = true;
  programs.hyprland.withUWSM = true;

  services.xserver.windowManager.xmonad = {
    # enable = true;
    enableContribAndExtras = true;
  };

}
