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
        inputs.nvim.packages.${pkgs.stdenv.hostPlatform.system}.default
        (inputs.yvnth-nur.packages.${pkgs.stdenv.hostPlatform.system}.rofi-pass-wayland.override {
          rofi = self.packages.${pkgs.stdenv.hostPlatform.system}.rofi;
        })
      ];
    };
}
