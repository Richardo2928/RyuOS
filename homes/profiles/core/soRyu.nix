{ pkgs, username, lib, ... }:
{
  # Basic user config
	home.username = "${username}";
	home.homeDirectory = "/home/${username}";
	home.stateVersion = "26.05";

  # Allow unfree software
  nixpkgs.config.allowUnfree = true;

  # Modules
  imports = [
    ./modules/palette
    ./modules/nvim
    ./modules/btop.nix
    ./modules/oh-my-posh
  ];

  # Packages
  home.packages = with pkgs; [
    curl
    wget
    fastfetch
    yazi
    dysk
    fzf
    eza
    bat

    gnumake
    gcc

    tree-sitter

    blesh
  ];

  # Programs
  programs.git = {
    enable = true;
    userName = "Richardo2928";
    userEmail = "ricardo@thesoftcat.com"; # ajusta
    extraConfig = {
      init.defaultBranch = "main";
    };
  };

  programs.bash = {
    enable = true;
    shellAliases = {
      nf = "nvim $(fzf)";
      baf = "bat $(fzf)";
      hmrestart = "systemctl restart home-manager-$(whoami).service";
    };
    # ble.sh -----
    bashrcExtra = ''
      [[ $- ==  *i* ]] && source ${pkgs.blesh}/share/blesh/ble.sh --noattach
    '';
    initExtra = lib.mkAfter ''
      [[ ! ''${BLE_VERSION-} ]] || ble-attach
    '';
    # ------------
  };

  # Allow Home Manager to manage itself
  programs.home-manager.enable = true;
}
