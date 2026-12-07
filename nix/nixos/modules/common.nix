# Common configuration for NixOS

# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  user,
  stateVersion,
  hostName,
  pkgs,
  ...
}:

let
  inherit (user) username;
in
{
  system.stateVersion = stateVersion;
  networking.hostName = hostName;

  nix = {
    settings = {
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      trusted-users = [
        "root"
        username
      ];
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };

  services = {
    openssh = {
      enable = true;
    };
  };

  virtualisation = {
    docker = {
      enable = true;
    };
  };

  programs = {
    fuse = {
      enable = true;
      userAllowOther = true;
    };
    nix-ld.enable = true;
    fish.enable = true;
  };

  users.users.${username} = {
    isNormalUser = true;
    shell = pkgs.fish;
    extraGroups = [
      "dialout"
      "docker"
    ];
  };
}
