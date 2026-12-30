{ lib, inputs, config, pkgs, ... }:
let
  home-manager = builtins.fetchTarball https://github.com/nix-community/home-manager/archive/release-26.11.tar.gz;
  unstable = import <nixos-unstable> { };
in
{
  imports =
    [
      ./hardware-configuration.nix
      (import "${home-manager}/nixos")
      <catppuccin/modules/nixos>
    ];

  
  home-manager.useUserPackages = true;
  home-manager.useGlobalPkgs = true;
  home-manager.backupFileExtension = "backup";
  home-manager.users.dev = import ./home.nix;

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  boot.loader.grub.useOSProber = true;
  boot.loader.grub.fsIdentifier = "provided";
  #boot.loader.grub.theme = "catppuccin";
  boot.kernelPackages = pkgs.linuxPackages_zen;
  
  nix.settings.auto-optimise-store = true;
 
  catppuccin.grub.enable = true;      
  boot.plymouth.enable = true;        
  catppuccin.plymouth.enable = true;

  networking.hostName = "home";
  networking.networkmanager.enable = true;
  networking.networkmanager.dns = "none";
  programs.nm-applet.enable = true;
  networking.nameservers = [ "" ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
    ];
  };
  services.xserver.enable = true;
  #services.xserver.displayManager.lightdm.enable = true;
  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;
  };
  
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings.main = {
        right = "noop";
        rightshift = "right";
       };
    };
  };
  catppuccin.sddm = {
    enable = true;
    font = "JetBrainsMono Nerd Font";
    fontSize = "16";
    background = /home/dev/dots/wallpaper/wallpaper.png;
    clockEnabled = false;
    userIcon = false;
  };
  
  services.xserver.desktopManager.lxqt.enable = true;
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
  services.xserver.windowManager.i3.enable = true;
  services.displayManager.defaultSession = "none+i3";
  services.tumbler.enable = true;
  services.gvfs.enable = true;
  hardware.bluetooth = {
   enable = true;
   powerOnBoot = true;
   settings.General.Experimental = true;
  };
  hardware.bluetooth.settings = {
    General = {
      Enable = "Source,Sink,Media,Socket";
    };
  };
  services.blueman.enable = true;
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.timekpr.enable = true;
  services.udisks2.enable = true;
  nixpkgs.config.allowUnfree = true;
  programs.firefox.enable = false;
  services.flatpak = {
    enable = true;
  };
  programs.niri.enable = true;
  programs.nix-ld.enable = true;
  programs.dconf.enable = true;
  services.gnome.gnome-keyring.enable = true;
  programs.localsend.enable = true;
  programs.localsend.openFirewall = true;
#  programs.adb.enable = true;

#  security.polkit.extraConfig = ''
#    polkit.addRule(function(action, subject) {
#      if (subject.local && action.id == "org.freedesktop.udisks2.filesystem-mount-system") {
#        return polkit.Result.YES;
#      }
#    });
#  '';

  environment.systemPackages = with pkgs; [
     nano
     wget
     htop
     alacritty
     vesktop
     git
     gh
     thunar
     vlc
     feh
     arandr
     stow
     tree
     (python3.withPackages (ps: [
       ps.notify2
     ]))
     gnome-keyring
     python3
	     fastfetch
     nerdfetch
     pulseaudio
     flameshot
     lm_sensors
     s-tui
     stress-ng
     geekbench_6
     gpu-screen-recorder
     gpu-screen-recorder-gtk
     unzip
     bc
     cmatrix
     udiskie
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  users.users."dev" = {
    isNormalUser = true;
    description = "dev";
    extraGroups = [ "input" "adbusers" "networkmanager" "wheel" "dialout" ];
    packages = with pkgs; [
      (polybar.override {
          pulseSupport = true;
      })
      picom
      libreoffice
      mousepad
      maim
      ntfy
      i3lock
      rofi
      dunst
      betterlockscreen
      udiskie
      dex
      xclip
#      (vscode.overrideAttrs (old: {
#    postPatch = builtins.replaceStrings
#      [ "resources/app/node_modules/@vscode/ripgrep/bin/rg" ]
#      [ "resources/app/node_modules/@vscode/ripgrep-universal/bin/linux-x64/rg" ]
#      old.postPatch;
#      }))
      vscode
      xss-lock
      numlockx
      # nitrogen
      libnotify
      unstable.joplin-desktop
      nwg-look
      github-desktop
      cava
      playerctl
      starship
      redshift
      libcanberra
      catppuccin-grub
      apple-cursor
      xdg-desktop-portal
      eddie
      arduino-ide
      vscodium-fhs
      anki
      bottom
      baobab
      gimp
      # blender
      feh
      unstable.audacity
      easyeffects
      android-tools
      heimdall
      samloader-rs
      jellyfin-desktop
      sshfs
      pixelorama
      # slack
      ayugram-desktop
      waybar
      swaybg
      fuzzel
      swaylock
      swaynotificationcenter
      rwpspread
      wlogout
      wlsunset
      slurp
      wf-recorder
      grim
      wev
      yt-dlp
      godot
      (pkgs.callPackage ./nirimod/package.nix { })
      libcava
      whatsie
      wl-screenrec
      obs-studio
      (builtins.getFlake "github:MetrolistGroup/Metrolist").packages.${pkgs.stdenv.hostPlatform.system}.default
      xwayland-satellite
      tor-browser
      element-web
      ncdu
      picard
      parabolic
      matugen
      nmap
      platformio
      serial-studio
      departure-mono
      ninvaders
      bastet
      moon-buggy
      hollywood
      genact
      wayland-bongocat
      wayneko
      apg
      atop
      bat
      bmon
      figlet
      jp2a
      mplayer
      pv
      moreutils
      mapscii
      freetube      
      globe-cli
      unstable.the-powder-toy
    ];
  };


  users.users.gaming = {
    isNormalUser = true;
    description = "gaming";
    extraGroups = [ "networkmanager" ];
    packages = with pkgs; [
      prismlauncher 
      jellyfin-desktop
      supertuxkart
      lutris
      jdk21
      evtest
      usbutils
      thunar
      firefox
#      steam
      arnis
    ];
  };

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      monospace = [ "JetBrainsMono Nerd Font" ];
      sansSerif = [ "JetBrainsMono Nerd Font" ];
      serif = [ "JetBrainsMono Nerd Font" ];
    };
  };
  environment.sessionVariables = {
    XCURSOR_THEME = "macOS-White";
    XCURSOR_SIZE = "40";
    HYPRCURSOR_THEME = "macOS-White";
    HYPRCURSOR_SIZE = "40";
  };

  system.stateVersion = "26.05";
    
}
