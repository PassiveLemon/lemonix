{ ... }: {
  dconf = {
    enable = true;
    settings."org/gnome/desktop/interface" = {
      scaling-factor = 2;
      text-scaling-factor = 2;
    };
  };
}

