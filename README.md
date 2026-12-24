## My Neovim configuration

Around 4.5k lines of "config" (~~it's alive at this point 😃~~)

It's a setup I use for many things, a few to note:
- Markdown writing
- Java, Python, Rust programming
- Tweaking my other system configs

Anything text-related I mostly do it in Neovim

## Home Manager

This repository exposes a Home Manager module that syncs the configuration to a
writable `~/.config/nvim` directory, preserving `lazy-lock.json` across
activations. It also installs Neovim and the basic command-line tools used by
the config and its plugin installers.

Add it as a flake input:

```nix
inputs.nvim-conf.url = "github:mrs4ndman/nvim-conf";
```

Then import the module in the Home Manager user configuration (replace
`myuser` with the actual username):

```nix
home-manager.users.myuser = {
  imports = [ inputs.nvim-conf.homeManagerModules.default ];
};
```

I sincerely do not recommend using it. "*Why?*" ↓
1. I do not plan on using it on Windows / macOS.
2. It has over 100 plugins by now and some weird binds that only work for me.
3. The folder / file structure is something only I understand by now 🤨.
4. Just, why?

<!-- #### Some eye-candy photos ;) -->
<!-- ![nvim config 1](https://github.com/mrs4ndman/nvim-conf/assets/121260905/8e3323b8-d204-46d6-94bd-fad8adf0fe6e) -->
<!-- ![nvim config 2](https://github.com/mrs4ndman/nvim-conf/assets/121260905/c4fbe44f-af7c-4ea5-9f5f-ddd17692f64a) -->

## License

&copy; 2023 Juan Mañanes

MIT License
