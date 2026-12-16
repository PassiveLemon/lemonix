{ outputs, config, lib, pkgs, ... }: {
  users = {
    groups."nix-serve".gid = 1204;
    users."nix-serve" = {
      uid = 1104;
      isSystemUser = true;
      group = "nix-serve";
    };
  };

  age.secrets.nixServeKey = {
    file = ../../../secrets/nixServeKey.age;
    mode = "600";
    owner = "nix-serve";
    group = "nix-serve";
  };

  # Pub: NM3ZERLgd7ag9kcwMoQYszeBTUp+OMmUSGDN5lwWO6I=
  services.nix-serve = {
    enable = true;
    package = pkgs.nix-serve-ng;
    openFirewall = true;
    secretKeyFile = config.age.secrets.nixServeKey.path;
  };
  systemd.user.services = let
    inherit (lib) concatStringsSep attrNames;
    nixosConfigs = concatStringsSep " " (attrNames outputs.nixosConfigurations);
    homeConfigs = concatStringsSep " " (attrNames outputs.homeConfigurations);
  in {
    "nightly-flake-update" = {
      description = "nightly-flake-update";
      serviceConfig = {
        Type = "oneshot";
        WorkingDirectory = "/data/lemonix";
        ExecStart = "${./flake-update.sh} '${nixosConfigs}' '${homeConfigs}'";
      };
      path = with pkgs; [ bash git nix nixos-rebuild-ng home-manager.home-manager ];
      startAt = "04:00";
    };
  };
}

