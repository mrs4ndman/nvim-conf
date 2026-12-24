{
  description = "Neovim configuration and Home Manager module";

  outputs = { self }: {
    homeManagerModules.default = { pkgs, ... }: {
      programs.neovim.enable = true;
      xdg.configFile."nvim".source = self;

      home.packages = with pkgs; [
        curl
        fd
        gcc
        git
        gnumake
        ripgrep
        unzip
      ];
    };
  };
}
