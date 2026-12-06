{ ... }:
{
  flake.nixosModules.sops =
    { ... }:
    {
      config = {
        sops.age.keyFile = "/home/yvnth/.config/sops/age/keys.txt";

        sops.secrets.gpg_private_key = {
          sopsFile = ../../../secrets/common/gpg.yaml;
          key = "private_key";
          path = "/home/yvnth/.gnupg/secret-key.asc";
          owner = "yvnth";
          mode = "0400";
        };

        sops.secrets.gpg_owner_trust = {
          sopsFile = ../../../secrets/common/gpg.yaml;
          key = "owner_trust";
          path = "/home/yvnth/.gnupg/ownertrust.txt";
          owner = "yvnth";
          mode = "0400";
        };
      };
    };
}
