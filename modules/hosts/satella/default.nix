{ self, inputs, ... }:
{
  flake.nixosConfigurations.satella = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs; };
    modules = [ self.nixosModules.satella ];
  };

  flake.nixosModules.satella =
    { pkgs, ... }:
    {
      imports =
        with self.nixosModules;
        [
          satella-packages
          ./_disko.nix
          ./_hardware-configuration.nix

          audio
          battery
          btop
          equibop
          firefox
          flatpak
          git
          gnupg
          hypr
          lanzaboote
          lazydocker
          lazygit
          miru
          networking
          nix
          nix-search
          nvidia-intel
          rofi
          scripts
          services
          shell
          sops
          spicetify
          starship
          stylix
          swaylock
          swaync
          tmux
          virtualization
          waybar
          wezterm
          yazi
          zathura
          zram
        ]
        ++ [
          inputs.disko.nixosModules.disko
          inputs.fast-nix-gc.nixosModules.default
          inputs.lanzaboote.nixosModules.lanzaboote
          inputs.nix-flatpak.nixosModules.nix-flatpak
          inputs.sops-nix.nixosModules.sops
          inputs.stylix.nixosModules.stylix
        ];

      boot.kernelPackages = pkgs.linuxPackages_latest;

      security.pki.certificateFiles = [
        ../../../certificates/caddy.crt
      ];

      hardware.bluetooth = {
        enable = true;
        powerOnBoot = false;
      };

      networking = {
        hostName = "satella";
        networkmanager.enable = true;
      };

      time.timeZone = "Asia/Tokyo";

      i18n.defaultLocale = "en_US.UTF-8";

      programs.zsh.enable = true;

      services.tailscale.enable = true;

      services.displayManager.ly = {
        enable = true;
        settings = {
          animation = "matrix";
          bigclock = "en";
          numlock = true;
        };
      };

      users.users.yvnth = {
        isNormalUser = true;
        description = "Yashwanth Prasannakumar";
        shell = pkgs.zsh;
        extraGroups = [
          "wheel"
          "networkmanager"
          "audio"
          "video"
          "docker"
          "libvirtd"
        ];
      };

      fileSystems."/home".neededForBoot = true;

      sops.secrets.ssh_private_key = {
        sopsFile = ../../../secrets/satella/yvnth/ssh.yaml;
        key = "private_key";
        path = "/home/yvnth/.ssh/id_ecdsa";
        owner = "yvnth";
        mode = "0400";
      };

      system.stateVersion = "25.11";
    };
}
