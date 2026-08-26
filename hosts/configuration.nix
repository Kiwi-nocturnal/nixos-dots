# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, inputs, ... }:

let
  sddm-astronaut = (pkgs.sddm-astronaut.override {
    embeddedTheme = "jake_the_dog";

    themeConfig = {
      HeaderTextColor = "#d5c4a1";
    };
  });
in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "nodev";
  boot.loader.grub.useOSProber = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  security.rtkit.enable = true;
  xdg.portal.enable = true;

  # Experimental features
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Set your time zone.
  time.timeZone = "Asia/Kolkata";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_IN";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable bluetooth
  hardware.bluetooth.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."mashater" = {
    isNormalUser = true;
    description = "masterHater";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  home-manager = {
    # also pass inputs to home-manager modules
    extraSpecialArgs = { inherit inputs; };
    users = {
      "mashater" = {
        nixpkgs.config.allowUnfree = true;

	imports = [
	  ../home/home.nix
	];
      };
    };
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Steam
  programs.steam.enable = true;

  # Set zsh as default shell for new users
  users.defaultUserShell = pkgs.zsh;

  # Enable Zsh and configure Oh-My-Zsh
  programs.zsh = {
    enable = true;
    enableCompletion =  true;
    enableLsColors = true;
    ohMyZsh = {
      enable = true;
      plugins = [ "git" ];
    };
    autosuggestions = {
      enable = true ;
    };
    syntaxHighlighting = {
      enable = true;
    };
    interactiveShellInit = ''
      fastfetch
    '';
    shellAliases = {
      update = "sudo nixos-rebuild switch --flake ~/nixos#nixos";
      upgrade = "nixos flake update";
      s = "sudo";
      bt = "bluetoothctl";
    };
    histSize = 5000;
    histFile = "$HOME/.zsh_history";
    setOptions = [
      "HIST_IGNORE_DUPS"
      "SHARE_HISTORY"
      "HIST_FCNTL_LOCK"
    ];
  };

  # Ensure Zsh is in /etc/shells for display managers like GDM
  environment.shells = [ pkgs.zsh ];

  programs.starship.enable= true;

  # Sddm
  services.xserver.enable = true; # Needed for sddm idk
  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;

    extraPackages = with pkgs; [
      kdePackages.qtmultimedia
    ];

    theme = "sddm-astronaut-theme";
  };

  programs.hyprland.enable = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    kitty # Required for hyprland i guess
    git
    wget
    sddm-astronaut	#astronaut theme yaaaaay
    quickshell
    os-prober
    python3
    go
    gopls
    gcc

    # The rose pine hyprcursor
    inputs.rose-pine-hyprcursor.packages.${pkgs.system}.default
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
