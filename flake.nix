{
  description = "Neovim configuration and Home Manager module";

  outputs = _inputs: {
    homeManagerModules.default = { pkgs, ... }: {
      home.packages = with pkgs; [
        curl
        fd
        gcc
        git
        gnumake
        gnutar
        neovim
        nodejs
        ripgrep
        tree-sitter
        unzip
      ];
    };
  };
}
