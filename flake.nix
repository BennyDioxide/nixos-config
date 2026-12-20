# Nix Flake doesn't let me use let-in syntax for some reason
{
  description = "Benny's NixOS configuration";

  nixConfig.extra-substituters = [
    "https://nix-community.cachix.org"
    "https://cache.nixos-cuda.org"
    "https://nixos-raspberrypi.cachix.org"

    "https://hyprland.cachix.org"
    # "https://anyrun.cachix.org"
    "https://niri.cachix.org"
    "https://noctalia.cachix.org"
    "https://crychic.cachix.org"
  ];

  nixConfig.extra-trusted-public-keys = [
    "crychic.cachix.org-1:4m+TnbPI+CZ0NxH4elwl8YWX/9HdtwnvxgDVUdrw0cI="
    "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    "nixos-raspberrypi.cachix.org-1:4iMO9LXa8BqhU+Rpg6LQKiGa2lsNh/j2oiYLNOQ5sPI="
  ];

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    nixos-raspberrypi.url = "github:nvmd/nixos-raspberrypi/main";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixos-unified.url = "github:srid/nixos-unified";
    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";
    preservation.url = "github:nix-community/preservation";
    ragenix.url = "github:yaxitech/ragenix";
    ragenix.inputs.nixpkgs.follows = "nixpkgs"; # deprecated "or"
    secrets.url = "git+ssh://git@github.com/BennyDioxide/nix-secrets.git?shallow=1";
    secrets.flake = false;
    bootvine.url = "https://codeberg.org/wvhulle/bootvine/archive/v0.5.0.tar.gz";
    bootvine.inputs.nixpkgs.follows = "nixpkgs";
    musnix.url = "github:musnix/musnix";
    musnix.inputs.nixpkgs.follows = "nixpkgs";
    # hyprland.url = "github:hyprwm/Hyprland";
    # hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
    # niri.url = "github:sodiboo/niri-flake";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    crychic.url = "github:crychic-dev/crychic";
    cressida.url = "github:Ly-sec/Cressida/v0.6.1";
    pano-scrobbler-flake.url = "github:kawaiiDango/pano-scrobbler-flake";
    steam-presence = {
      url = "github:JustTemmie/steam-presence";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    waydroid-nvidia-nix.url = "github:yigexuanmu/waydroid-nvidia-nix";
    waydroid-nvidia-nix.inputs.nixpkgs.follows = "nixpkgs";
    magix.url = "github:dschrempf/magix";
    nhx = {
      url = "github:Ra77a3l3-jar/nhx";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helix-fcitx-focus = {
      url = "github:mtul0729/helix-fcitx-focus/d2572a926b9c71ee1f61666cff27a76096d1b323";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    inputs.nixos-unified.lib.mkFlake {
      inherit inputs;
      root = ./.;
    };
}
