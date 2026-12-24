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
    username = "vx";
    homeDirectory = "/home/vx";
    stateVersion = "26.11";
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
      gh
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

      settings.init.defaultBranch = "main";
    };
   
    bash = {
      enable = true;
    };

    gh = {
      enable = true;
      gitCredentialHelper = {
        enable = true;
	hosts = [
	  "https://github.com"
	  "https://gist.github.com"
	];
      };
    };
  };


  xdg.configFile = builtins.mapAttrs(name: subpath: {
    source = create_symlink "${dotfiles}/{subpath}";
    recursive = true;
  }) configs;
}
