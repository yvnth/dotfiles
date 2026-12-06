{ ... }:
{
  flake.nixosModules.sops =
    { ... }:
    {
      config.sops.age.keyFile = "/home/yvnth/.config/sops/age/keys.txt";

      config.sops.secrets.gpg_private_key.sopsFile = ../../../secrets/common/gpg.yaml;
      config.sops.secrets.gpg_private_key.key = "private_key";
      config.sops.secrets.gpg_private_key.path = "/home/yvnth/.gnupg/secret-key.asc";
      config.sops.secrets.gpg_private_key.owner = "yvnth";
      config.sops.secrets.gpg_private_key.mode = "0400";

      config.sops.secrets.gpg_owner_trust.sopsFile = ../../../secrets/common/gpg.yaml;
      config.sops.secrets.gpg_owner_trust.key = "owner_trust";
      config.sops.secrets.gpg_owner_trust.path = "/home/yvnth/.gnupg/ownertrust.txt";
      config.sops.secrets.gpg_owner_trust.owner = "yvnth";
      config.sops.secrets.gpg_owner_trust.mode = "0400";
    };
}
