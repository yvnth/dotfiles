# secret management

secrets are encrypted with [sops-nix](https://github.com/Mic92/sops-nix) using [age](https://github.com/FiloSottile/age).

## structure

```
secrets/
├── common/          # shared across all hosts
│   └── <name>.yaml
└── <hostname>/      # host or user specific
    └── <username>/
        └── <name>.yaml
```

echidna's secrets live in `secrets/echidna/` and are encrypted to the echidna key only. `secrets/common/` is encrypted to both the satella and echidna keys. rules in [.sops.yaml](../.sops.yaml) are matched top to bottom.

## age key

the age key used to decrypt secrets on a host lives at `~/.config/sops/age/keys.txt` and is referenced via:

```nix
sops.age.keyFile = "/home/<username>/.config/sops/age/keys.txt";
```

## adding a new secret

### 1. create or edit a secrets file

```bash
sops secrets/<path>/<to>/<key>.yaml
```

### 2. reference it in [sops/default.nix](../modules/system/sops/default.nix)

```nix
sops.secrets.<name> = {
  sopsFile = ../../../secrets/<path>/<to>/<key>.yaml;
  key = "<key>";
  path = "/home/<username>/path/to/secret";
  owner = "<username>";
  mode = "0400";
};
```

## extracting a single value (e.g. a cert)

use `--extract` to print just one key's raw content, useful for piping to a file:

```bash
sops -d --extract '["cert"]' secrets/<path>/<to>/<key>.yaml > out.crt
```

if unsure of the key name, decrypt the whole file first to inspect its structure:

```bash
sops -d secrets/<path>/<to>/<key>.yaml
```

## adding a new age key

### 1. generate a new age key

```bash
mkdir -p ~/.config/sops/age
age-keygen -o ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
```

### 2. get the public key

```bash
age-keygen -y ~/.config/sops/age/keys.txt
```

### 3. add the public key to [.sops.yaml](../.sops.yaml)

```yaml
keys:
  - &<hostname>_<username> age1...
creation_rules:
  - path_regex: secrets/.*\.(yaml|json|ini|env|bin)$
    key_groups:
      - age:
          - *<hostname>_<username>
```

### 4. re-encrypt all secrets with the new key

```bash
sops updatekeys secrets/<path>/<to>/<key>.yaml
```

## rotating an age key

### 1. generate a new age key alongside the old one

keep the old key in place for now.

```bash
age-keygen -o ~/.config/sops/age/keys.txt.new
```

### 2. extract the new public key

```bash
age-keygen -y ~/.config/sops/age/keys.txt.new
```

### 3. add the new public key to [.sops.yaml](../.sops.yaml) while keeping the old one

```yaml
keys:
  - &<hostname>_<username>_old age1...  # old key, still needed to decrypt
  - &<hostname>_<username> age1...      # new key
creation_rules:
  - path_regex: secrets/.*\.(yaml|json|ini|env|bin)$
    key_groups:
      - age:
          - *<hostname>_<username>_old
          - *<hostname>_<username>
```

### 4. re-encrypt all secrets so they're accessible by both keys

```bash
sops updatekeys secrets/<path>/<to>/<key>.yaml
```

### 5. replace the old key file with the new one

```bash
mv ~/.config/sops/age/keys.txt.new ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
```

### 6. verify decryption still works

```bash
sops -d secrets/<path>/<to>/<key>.yaml
```

### 7. remove the old key from [.sops.yaml](../.sops.yaml) and re-encrypt one final time

```yaml
keys:
  - &<hostname>_<username> age1...  # new key only
creation_rules:
  - path_regex: secrets/.*\.(yaml|json|ini|env|bin)$
    key_groups:
      - age:
          - *<hostname>_<username>
```

```bash
sops updatekeys secrets/<path>/<to>/<key>.yaml
```
