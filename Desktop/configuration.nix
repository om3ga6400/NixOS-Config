/*
sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos
sudo nixos-rebuild switch --upgrade
*/

{ config, pkgs, ... }:

{
    imports =
        [
            ./hardware-configuration.nix
        ];

    boot.loader = {
        efi.canTouchEfiVariables = true;
        grub = {
            enable = true;
            efiSupport = true;
            devices = ["nodev"];
        };
    };
    
    console = {
        earlySetup = true;
        font = "ter-v22n";
        packages = with pkgs; [terminus_font];
    };

    networking.hostName = "NixOS";

    networking.networkmanager.enable = true;

    time.timeZone = "America/New_York";

    i18n.defaultLocale = "en_US.UTF-8";

    i18n.extraLocaleSettings = {
        LC_ADDRESS = "en_US.UTF-8";
        LC_IDENTIFICATION = "en_US.UTF-8";
        LC_MEASUREMENT = "en_US.UTF-8";
        LC_MONETARY = "en_US.UTF-8";
        LC_NAME = "en_US.UTF-8";
        LC_NUMERIC = "en_US.UTF-8";
        LC_PAPER = "en_US.UTF-8";
        LC_TELEPHONE = "en_US.UTF-8";
        LC_TIME = "en_US.UTF-8";
    };

    services.xserver.xkb = {
        layout = "us";
        variant = "";
    };

    users.users."om3ga6400" = {
        isNormalUser = true;
        description = "om3ga6400";
        extraGroups = [ "networkmanager" "wheel" ];
        packages = with pkgs; [];
    };

    nixpkgs.config.allowUnfree = true;

    environment.systemPackages = with pkgs; [
        ghostty
        librewolf
        fresh-editor
        fastfetch
        hyfetch
        xwayland-satellite
        fishPlugins.tide
        steam
        equibop
        mpv
        obs-studio
        proton-authenticator
        adwaita-icon-theme
        prismlauncher
        vscode
        git
        unityhub
        spotatui
    ];
    
    fonts.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
    ];

    programs.niri.enable = true;
    programs.fish.enable = true;

    programs.dux-shell = {
        enable = true;
        systemd.enable = true;
        excludePackages = [pkgs.matugen pkgs.cava];
    };
    
    programs.dux-files = {
        enable = true;
        portal.enable = true;
    };

    services.udisks2.enable = true;
    services.flatpak.enable = true;

    services.displayManager.dux-greeter = {
        enable = true;
        compositor.name = "niri";
        configHome = "/home/om3ga6400";
    };
    
    users.defaultUserShell = pkgs.fish;
    
    fileSystems."/mnt/hdd" = {
        device = "/dev/disk/by-uuid/a5732ef3-1f5d-4f79-ab77-aea3133b44d4";
        fsType = "ext4";
        options = ["nofail"];
    };
    
    # Adapted from https://nixos.wiki/wiki/Nvidia
    
    hardware.graphics = {
        enable = true;
    };

    services.xserver.videoDrivers = ["nvidia"];

    hardware.nvidia = {
        modesetting.enable = true;
        powerManagement.enable = false;
        powerManagement.finegrained = false;
        open = true;
        nvidiaSettings = true;
        package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
    
    #

    system.stateVersion = "26.11";
}
