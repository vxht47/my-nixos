{ config, pkgs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    nvim = "nvim";
  };
in

{
  home = {
    username = "vnix";
    homeDirectory = "/home/vnix";
    stateVersion = "26.05";
    packages = with pkgs; [
      kitty
      neovim
      btop
      tree
      curl
      wget
      nil
      nixpkgs-fmt
      libsecret
    ];
  };

  programs = {
    git = {
      enable = true;
      lfs.enable = true;
      package = pkgs.git.override { withLibsecret = true; };

      settings.user = {
        name = "vx";
	email = "tohongvu10a5@gmail.com";
	credential.helper = "libsecret";
      };

      settings.alias = {
        ci = "commit";
	co = "checkout";
	s = "status";

      };

      extraConfig = {
        init.defaultBranch = "main";
      };
    };
   
    bash = {
      enable = true;
    };
  };

  xdg.configFile = builtins.mapAttrs(name: subpath: {
    source = create_symlink "${dotfiles}/{subpath}";
    recursive = true;
  }) configs;
}
