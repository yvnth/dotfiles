{ ... }:
{
  flake.nixosModules.flatpak =
    { ... }:
    {
      config.services.flatpak.enable = true;

      config.services.flatpak.remotes = [
        {
          name = "flathub";
          location = "https://flathub.org/repo/flathub.flatpakrepo";
        }
      ];

      config.services.flatpak.update.auto.enable = true;
      config.services.flatpak.update.auto.onCalendar = "*-*-01 00:00:00";
    };
}
