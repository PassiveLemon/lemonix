{ config, lib, ... }:
let
  inherit (lib) mkIf mkEnableOption mkMerge mkForce;
  cfg = config.lemonix;
in
{
  options.lemonix.system = {
    mobile.enable = mkEnableOption "mobile configuration";
    hibernation.enable = mkEnableOption "hibernation configuration";
    headless.enable = mkEnableOption "headless configuration";
  };

  imports = [
    ./agenix.nix
    ./bluetooth.nix
    ./gaming.nix
    ./lanzaboote.nix
    ./ssh.nix
    ./swap.nix
    ./syncthing.nix
    ./tailscale.nix
  ];

  config = mkMerge [
    (mkIf cfg.system.mobile.enable {
      systemd.services = {
        nix-gc.unitConfig.ConditionACPower = true;
        nix-optimize.unitConfig.ConditionACPower = true;
      };
    })
    (mkIf cfg.system.headless.enable {
      boot.blacklistedKernelModules = [
        "nvidia"
        "nvidiafb"
        "nvidia-drm"
        "nvidia-uvm"
        "nvidia-modeset"
        "nouveau"
        "nova_core"
      ];

      hardware.graphics.enable = mkForce false;

      services.xserver = {
        enable = mkForce false;
        videoDrivers = mkForce [ ];
      };
    })
  ];
}

