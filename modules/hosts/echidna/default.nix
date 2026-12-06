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
          copyparty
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

      networking.hostName = "echidna";
      networking.hostId = "7afecfcd";
      networking.networkmanager.enable = true;

      networking.firewall.enable = true;
      networking.firewall.allowPing = true;
      networking.firewall.interfaces.tailscale0.allowedTCPPorts = [
        22
        53
        443
      ];
      networking.firewall.interfaces.tailscale0.allowedUDPPorts = [ 53 ];

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

      services.tailscale.enable = true;

      services.openssh.enable = true;
      services.openssh.openFirewall = false;
      services.openssh.settings.PasswordAuthentication = false;
      services.openssh.settings.PermitRootLogin = "no";

      services.dnsmasq.enable = true;
      services.dnsmasq.resolveLocalQueries = false;
      services.dnsmasq.settings.interface = "tailscale0";
      services.dnsmasq.settings.bind-dynamic = true;
      services.dnsmasq.settings.no-resolv = true;
      services.dnsmasq.settings.address = "/yvnth.dev/100.68.204.96";

      programs.zsh.enable = true;

      users.users.yvnth.isNormalUser = true;
      users.users.yvnth.description = "yvnth";
      users.users.yvnth.shell = pkgs.zsh;
      users.users.yvnth.extraGroups = [
        "wheel"
        "networkmanager"
        "audio"
        "video"
      ];
      users.users.yvnth.openssh.authorizedKeys.keys = [
        "ecdsa-sha2-nistp384 AAAAE2VjZHNhLXNoYTItbmlzdHAzODQAAAAIbmlzdHAzODQAAABhBIGLE8UrsyJPENjrm/+s9igpH1bIl0RL5IauOlGGVSoQ6eep1BrWrfAq/naVt49qZly8e2ouDR2VzaIu2Y9TEDWL7LojsIOIPOSrOCZS99ORMuEiK/4pbWLfT5dIRgrbDA== yvnth@satella"
      ];

      sops.secrets.ssh_private_key.sopsFile = ../../../secrets/echidna/yvnth/ssh.yaml;
      sops.secrets.ssh_private_key.key = "private_key";
      sops.secrets.ssh_private_key.path = "/home/yvnth/.ssh/id_ecdsa";
      sops.secrets.ssh_private_key.owner = "yvnth";
      sops.secrets.ssh_private_key.mode = "0400";

      security.pki.certificateFiles = [
        ../../../certificates/caddy.crt
      ];

      time.timeZone = "Asia/Tokyo";
      i18n.defaultLocale = "en_US.UTF-8";

      system.stateVersion = "26.05";
    };
}
