# Secret Management

Secrets are encrypted with [sops-nix](https://github.com/Mic92/sops-nix) using [age](https://github.com/FiloSottile/age).

## Structure

```
secrets/
├── common/          # shared across all hosts
│   └── <name>.yaml
└── <hostname>/      # host or user specific
    └── <username>/
        └── <name>.yaml
```

Echidna's secrets live in `secrets/echidna/` and are encrypted to the echidna key only. `secrets/common/` is encrypted to both the satella and echidna keys. Rules in [.sops.yaml](../.sops.yaml) are matched top to bottom.

## Age Key

The age key used to decrypt secrets on a host lives at `~/.config/sops/age/keys.txt` and is referenced via:

```nix
sops.age.keyFile = "/home/<username>/.config/sops/age/keys.txt";
```

## Adding a New Secret

### 1. Create or edit a secrets file

```bash
sops secrets/<path>/<to>/<key>.yaml
```

### 2. Reference it in [sops/default.nix](../modules/system/sops/default.nix)

```nix
sops.secrets.<name> = {
  sopsFile = ../../../secrets/<path>/<to>/<key>.yaml;
  key = "<key>";
  path = "/home/<username>/path/to/secret";
  owner = "<username>";
  mode = "0400";
};
```

## Extracting a Single Value (e.g. a cert)

Use `--extract` to print just one key's raw content, useful for piping to a file:

```bash
sops -d --extract '["cert"]' secrets/<path>/<to>/<key>.yaml > out.crt
```

If unsure of the key name, decrypt the whole file first to inspect its structure:

```bash
sops -d secrets/<path>/<to>/<key>.yaml
```

## Adding a New Age Key

### 1. Generate a new age key

```bash
mkdir -p ~/.config/sops/age
age-keygen -o ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
```

### 2. Get the public key

```bash
age-keygen -y ~/.config/sops/age/keys.txt
```

### 3. Add the public key to [.sops.yaml](../.sops.yaml)

```yaml
keys:
  - &<hostname>_<username> age1...
creation_rules:
  - path_regex: secrets/.*\.(yaml|json|ini|env|bin)$
    key_groups:
      - age:
          - *<hostname>_<username>
```

### 4. Re-encrypt all secrets with the new key

```bash
sops updatekeys secrets/<path>/<to>/<key>.yaml
```

## Rotating an Age Key

### 1. Generate a new age key alongside the old one

Keep the old key in place for now.

```bash
age-keygen -o ~/.config/sops/age/keys.txt.new
```

### 2. Extract the new public key

```bash
age-keygen -y ~/.config/sops/age/keys.txt.new
```

### 3. Add the new public key to [.sops.yaml](../.sops.yaml) while keeping the old one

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

### 4. Re-encrypt all secrets so they're accessible by both keys

```bash
sops updatekeys secrets/<path>/<to>/<key>.yaml
```

### 5. Replace the old key file with the new one

```bash
mv ~/.config/sops/age/keys.txt.new ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
```

### 6. Verify decryption still works

```bash
sops -d secrets/<path>/<to>/<key>.yaml
```

### 7. Remove the old key from [.sops.yaml](../.sops.yaml) and re-encrypt one final time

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
