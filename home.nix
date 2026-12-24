{ config, pkgs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/my-nixos/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    nvim = "nvim";
  };
in

{
  imports = [
    ./modules/git/git.nix
  ]; 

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
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) configs;
}
