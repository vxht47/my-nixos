{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = false;
  boot.loader = {
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/efi";
    };

    grub = {
      devices = [ "nodev" ];
      efiSupport = true;
      enable = true;
      enableCryptodisk = true;
      useOSProber = true;
      configurationLimit = 5;
    };
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ]; 

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 2d";
  };

  networking = {
    hostName = "nixos-btw";
    
    wireless.iwd.enable = true;
  };

  time.timeZone = "Asia/Ho_Chi_Minh";

  i18n.defaultLocale = "en_US.UTF-8";

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.libinput.enable = true;

  users.users.vnix = {
    isNormalUser = true;
    extraGroups = [ "wheel" "audio" "video" ]; # Enable ‘sudo’ for the user.
  };

  environment.systemPackages = with pkgs; [
    vim 
    git
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  console = {
    packages = [ pkgs.terminus_font ];
    font = "ter-132b";
    earlySetup = true;
  };
  
  system.stateVersion = "26.05"; # Did you read the comment?
}

