{ config, lib, pkgs, ... }: {
  home.packages = with pkgs; [
    tym
    nh eza bat fend
  ];

  programs = {
    home-manager.enable = true;
    nh.flake = lib.mkDefault "~/Documents/GitHub/lemonix";
    fish = {
      enable = true;
      interactiveShellInit = ''
        set fish_greeting

        set fish_color_host --bold yellow
        set fish_color_status green
        set fish_color_quote green
        set fish_color_valid_path --bold blue
        set fish_color_error --bold red
        set fish_color_redirection cyan
        set fish_color_comment 8c8c8c
        set fish_color_autosuggestion 8c8c8c
        set fish_color_param aaaaaa
        set fish_color_option aaaaaa
      '';
      shellAliases = {
        # Core
        t = "tym";
        ls = "eza -lgF --group-directories-first";
        bat = "bat --theme=Lemon";
        # Nix
        nos = "nh os switch ${config.programs.nh.flake}";
        nhs = "nh home switch ${config.programs.nh.flake}";
        nb = "nix build";
        nd = "nix develop";
        nr = "nix run";
        ns = "nix shell";
        nfu = "nix flake update";
        npr = "nixpkgs-review rev --print-result HEAD";
        cma = "comma";
        # Git
        cdr = "cd $(git rev-parse --show-toplevel)";
        g = "git status";
        gl = "git log --reverse";
        gc = "git commit -S";
        gch = "git checkout";
        grb = "git rebase";
        grs = "git reset";
        gcp = "git cherry-pick";
        # Other
        dc = "docker compose";
      };
    };
    git = {
      enable = true;
      signing = {
        format = "ssh";
        key = "~/.ssh/id_ed25519.pub";
        signByDefault = true;
      };
      settings = {
        advice.addIgnoredFile = false;
        core.pager = "less +G";
        user = {
          name = "PassiveLemon";
          email = "lemonl3mn@protonmail.com";
        };
        init.defaultBranch = "main";
        url."ssh://git@github.com/".insteadOf = "https://github.com/";
      };
    };
    gh = {
      enable = true;
      settings.git_protocol = "ssh";
    };
  };
}

