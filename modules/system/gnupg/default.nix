{ ... }:
{
  flake.nixosModules.gnupg =
    { ... }:
    {
      config.programs.gnupg.agent.enable = true;
      config.programs.gnupg.agent.settings.default-cache-ttl = 34560000;
      config.programs.gnupg.agent.settings.max-cache-ttl = 34560000;
    };
}
