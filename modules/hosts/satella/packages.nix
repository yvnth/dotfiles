{ self, ... }:
{
  flake.nixosModules.satella-packages =
    { pkgs, inputs, ... }:
    {
      fonts.packages = with pkgs; [
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-color-emoji
      ];

      services.flatpak = {
        packages = [
          "com.github.tchx84.Flatseal"
        ];
      };

      environment.systemPackages = with pkgs; [
        acpi
        banana-cursor
        brightnessctl
        claude-code
        cliphist
        element-desktop
        fzf
        gh
        grim
        kdePackages.kate
        libnotify
        libreoffice
        localsend
        man-db
        man-pages
        mpv
        nemo
        networkmanagerapplet
        nsxiv
        pass
        pavucontrol
        ripgrep
        rofimoji
        satty
        slurp
        swaybg
        waytrogen
        wl-clipboard
        wl-screenrec
        inputs.nvix.packages.${pkgs.stdenv.hostPlatform.system}.default
        (callPackage ../../../pkgs/rofi-pass {
          rofi = self.packages.${pkgs.stdenv.hostPlatform.system}.rofi;
        })
      ];
    };
}
