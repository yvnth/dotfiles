{ ... }:
{
  flake.nixosModules.audio =
    { ... }:
    {
      config.services.pipewire.enable = true;
      config.services.pipewire.alsa.enable = true;
      config.services.pipewire.alsa.support32Bit = true;
      config.services.pipewire.pulse.enable = true;
      config.services.pipewire.wireplumber.enable = true;

      config.services.pulseaudio.enable = false;

      config.security.rtkit.enable = true;
    };
}
