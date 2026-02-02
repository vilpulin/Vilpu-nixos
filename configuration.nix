{ config, lib, pkgs, ... }:
let
  minesddm-theme = pkgs.stdenv.mkDerivation {
    pname = "sddm-theme-minesddm";
    version = "2.1.0";
    src = pkgs.fetchFromGitHub {
      owner = "Davi-S";
      repo = "sddm-theme-minesddm";
      rev = "8d771365565cbf4f9e5e512656d88ba7773de4e3";
      sha256 = "sha256-xlfVyMVT0tYqOOkHTdtbl5utHM4AVFZKrfgBOk7UoiE=";
    };
    dontWrapQtApps = true;
    installPhase = ''
      mkdir -p $out/share/sddm/themes
      cp -r minesddm $out/share/sddm/themes/
    '';
  };
in
{
  nixpkgs.config.allowUnfree = true;
  imports =
    [ 
      ./hardware-configuration.nix
    ];
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos-btw"; # Define your hostname.
  networking.networkmanager.enable = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  time.timeZone = "America/Santiago";

  i18n.defaultLocale = "es_CL.UTF-8";
     console = {
     font = "Lat2-Terminus16";
     keyMap = "la-latin1";
     useXkbConfig = false; 
   };

  # Enable the X11 windowing system.
  services.xserver = {
  enable = true;
  xkb = {
   layout = "latam";
   variant = "";
   };
  };

 # services.xserver.windowManager.oxwm.enable = true;
  services.displayManager.sddm = {
     enable = true;
     theme = "minesddm";
  };             

  hardware.bluetooth.enable = true;
  services.blueman.enable = true;
  services.dbus.enable = true;
  services.dbus.packages = [ pkgs.dconf ];

  programs.fish.enable = true; 
  users.users.felipe = {
     isNormalUser = true;
     extraGroups = [ "wheel" ];
     shell = pkgs.fish;
     packages = with pkgs; [
       tree
     ];
   };
  xdg.portal = {
    enable = true;
    wlr.enable = true;  # Si usas un compositor wlroots (sway, hyprland, etc.)
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr  # Para compositores wlroots
    ];
    config.common.default = "wlr";  # O especifica tu compositor
  };

  services.power-profiles-daemon.enable = false;
  services.upower.enable = true;
  services.tlp = {
  enable = true;
  settings = {
    # Umbrales de carga de batería (recomendado para alargar vida útil)
    START_CHARGE_THRESH_BAT0 = 75;
    STOP_CHARGE_THRESH_BAT0 = 80;
    
    # Configuración de CPU
    CPU_SCALING_GOVERNOR_ON_AC = "performance";
    CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
    
    # Boost de CPU
    CPU_BOOST_ON_AC = 1;
    CPU_BOOST_ON_BAT = 0;
    
    # Dispositivos USB
    USB_AUTOSUSPEND = 1;
    };
  };
  security.sudo.extraRules = [{
  users = [ "felipe" ];
  commands = [{
     command = "/run/current-system/sw/bin/tee /sys/firmware/acpi/platform_profile";
     options = [ "NOPASSWD" ];
    }];
  }];
   
  programs.firefox.enable = true;
  programs.mango.enable = true;
  programs.dms-shell = {
     enable = true;
     package = pkgs.dms-shell; 
  };
    
  hardware.graphics = {
     enable = true;
     enable32Bit = true; # Crucial para Steam
  };
  programs.dconf.enable = true;
  services.gvfs.enable = true;
  
  services.pipewire = {
  enable = true;
  alsa.enable = true;
  pulse.enable = true;
  };	
  #PAQUETES
  environment.systemPackages = with pkgs; [
     #herramientas para el sistema 
     wget
     libnotify
     usbutils
     dconf
     xdg-desktop-portal-wlr
     minesddm-theme
     libsForQt5.qt5.qtbase
     libsForQt5.qt5.qtquickcontrols2
     libsForQt5.qt5.qtgraphicaleffects
     #Desarrollo
     gcc
     git
     neovim
     vscode-fhs	
     #terminal 
     ghostty
     btop
     fish	
     rofi
     obsidian
     vimix-cursors
    # oxwm
     #aplicaciones
     discord
     vivaldi
     qbittorrent
     spotify
     steam
     zapzap
     nautilus
     telegram-desktop
     vlc
     #SS
     grim      # captura screenshots
     slurp     # selección de área
     wl-clipboard  # para copiar al portapapeles
   ];

   fonts.packages = with pkgs; [
     jetbrains-mono
  ];


   environment.variables = {
     XCURSOR_THEME = "Vimix-cursors";
     XCURSOR_SIZE = "24";
  };

  system.stateVersion = "25.11"; # Did you read the comment?
}

