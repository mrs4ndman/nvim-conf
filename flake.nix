{
  description = "Neovim configuration and Home Manager module";

  outputs = { self }: {
    homeManagerModules.default = { config, lib, pkgs, ... }:
      let
        mutableConfig = "${config.xdg.configHome}/nvim";
      in
      {
        programs.neovim.enable = true;

        home.activation.syncNvimConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          if [ -L ${lib.escapeShellArg mutableConfig} ]; then
            ${pkgs.coreutils}/bin/rm -- ${lib.escapeShellArg mutableConfig}
          fi
          ${pkgs.coreutils}/bin/mkdir -p ${lib.escapeShellArg mutableConfig}
          ${pkgs.rsync}/bin/rsync --archive --exclude=/lazy-lock.json \
            ${lib.escapeShellArg "${self}/"} ${lib.escapeShellArg "${mutableConfig}/"}

          if [ ! -e ${lib.escapeShellArg "${mutableConfig}/lazy-lock.json"} ]; then
            ${pkgs.coreutils}/bin/cp \
              ${lib.escapeShellArg "${self}/lazy-lock.json"} \
              ${lib.escapeShellArg "${mutableConfig}/lazy-lock.json"}
          fi

          ${pkgs.findutils}/bin/find ${lib.escapeShellArg mutableConfig} -type d \
            -exec ${pkgs.coreutils}/bin/chmod u+rwx {} +
          ${pkgs.coreutils}/bin/chmod u+w ${lib.escapeShellArg "${mutableConfig}/lazy-lock.json"}
        '';

        home.packages = with pkgs; [
          curl
          fd
          gcc
          git
          gnumake
          gnutar
          nodejs
          ripgrep
          tree-sitter
          unzip
        ];
      };
  };
}
