{ self, inputs, ... }:
{
  flake.nixosConfigurations.echidna = inputs.nixpkgs-stable.lib.nixosSystem {
    system = "x86_64-linux";
    specialArgs = { inherit inputs; };
    modules = [ self.nixosModules.echidna ];
  };

  flake.nixosModules.echidna =
    { lib, pkgs, ... }:
    {
      imports =
        with self.nixosModules;
        [
          echidna-packages
          ./_disko.nix
          ./_hardware-configuration.nix

          alloy
          caddy
          forgejo
          git
          gnupg
          grafana
          homepage
          immich
          loki
          nix
          paperless
          postgresql
          prometheus
          shell
          sops
          starship
          tailscale
          vaultwarden
          zfs
          zram
        ]
        ++ [
          inputs.disko.nixosModules.disko
          inputs.fast-nix-gc.nixosModules.default
          inputs.sops-nix.nixosModules.sops
        ];

      sops.useSystemdActivation = true;

      nix.registry.nixpkgs.flake = lib.mkForce inputs.nixpkgs-stable;
      nix.settings.nix-path = lib.mkForce [ "nixpkgs=${inputs.nixpkgs-stable}" ];

      networking = {
        hostName = "echidna";
        hostId = "7afecfcd";
        networkmanager.enable = true;

        firewall = {
          enable = true;
          allowedTCPPorts = [
            22
            443
          ];
          allowPing = true;

          interfaces.tailscale0 = {
            allowedTCPPorts = [ 53 ];
            allowedUDPPorts = [ 53 ];
          };
        };
      };

      boot.loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };

      services = {
        openssh = {
          enable = true;

          settings = {
            PasswordAuthentication = false;
            PermitRootLogin = "no";
          };
        };

        dnsmasq = {
          enable = true;
          resolveLocalQueries = false;

          settings = {
            interface = "tailscale0";
            bind-dynamic = true;
            no-resolv = true;
            address = "/yvnth.dev/100.68.204.96";
          };
        };
      };

      programs.zsh.enable = true;

      users.users.yvnth = {
        isNormalUser = true;
        description = "yvnth";
        shell = pkgs.zsh;

        extraGroups = [
          "wheel"
          "networkmanager"
          "audio"
          "video"
        ];

        openssh.authorizedKeys.keys = [
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINXUpDCxV71ddXuU4Hu6Ifho2xLOwxysYPHOmSEfX6nm yvnth@satella"
        ];
      };

      security.pki.certificateFiles = [
        ../../../certificates/caddy.crt
      ];

      time.timeZone = "Asia/Tokyo";
      i18n.defaultLocale = "en_US.UTF-8";

      system.stateVersion = "26.05";
    };
}
