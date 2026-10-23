{ pkgs, ... }:

{
  services.activitywatch.enable = false;
  services.activitywatch.watchers = {
    awatcher.package = pkgs.awatcher;
  };
}
