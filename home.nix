{ config, pkgs, ... }:

{
  home.username = "felipe";
  home.homeDirectory = "/home/felipe";
  home.stateVersion = "25.11";
  programs.git.enable = true;
  
  programs.fish = {
    enable = true;
    shellInit = ''
    fastfetch
    '';
    shellAliases = {
      nrs = "sudo nixos-rebuild switch";
      wifi = "sudo systemctl restart NetworkManager";
      nmtui = "sudo nmtui";
      };
  }; 
  home.pointerCursor = {
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.vimix-cursors;
    name = "Vimix-white-cursors";
    size = 24;
  };
  gtk = {
    enable = true;
    
    iconTheme = {
      package = pkgs.vimix-icon-theme;
      name = "Vimix";
    };
  }; 
  # Starship: prompt moderno y bonito
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      character = {
        success_symbol = "[φ➜](bold blue)";
        error_symbol = "[φ➜](bold red)";
      };
    };
  };

  programs.vivaldi = {
    enable = true;
    extensions = [
      {
        id = "cjpalhdlnbpafiamejdnhcphjbkeiagm"; # uBlock Origin
        updateUrl = "https://clients2.google.com/service/update2/crx";
      }
      {
	id = "lmjnegcaeklhafolokijcfjliaokphfk"; # Video DownloadHelper
        updateUrl = "https://clients2.google.com/service/update2/crx";

      }
    ];
  };

  home.packages = with pkgs; [
    bat
    fastfetch
    vdhcoapp
  ];
 










}
