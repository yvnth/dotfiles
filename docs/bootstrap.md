# bootstrap process

# echidna

echidna uses zfs with an encrypted dataset

## 1. partition with disko

```bash
git clone https://github.com/yvnth/dotfiles.git ~/dotfiles
sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko -- \
  --mode destroy,format,mount --flake ~/dotfiles#echidna
```

enter the zfs encryption passphrase when prompted.

## 2. inject hardware config

```bash
sudo nixos-generate-config --no-filesystems --root /mnt
sudo cp /mnt/etc/nixos/hardware-configuration.nix ~/dotfiles/modules/hosts/echidna/_hardware-configuration.nix
```

## 3. install

```bash
sudo nixos-install --flake ~/dotfiles#echidna
sudo nixos-enter --root /mnt -c 'passwd yvnth'
sudo chown -R 1000:100 /mnt/home/yvnth
sudo umount -R /mnt
sudo zpool export zroot
reboot
```

the pool has to be exported before the reboot, otherwise the first boot can't import it. after every reboot the zfs passphrase is entered at the console.

## 4. copy age key

the key isn't on the system at first boot, so services that use secrets fail until it is in place.

```bash
mkdir -p ~/.config/sops/age
cp /path/to/echidna-keys.txt ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
sudo nixos-rebuild switch --flake ~/dotfiles#echidna
```

# satella

## 1. enter nix-shell

enter a temporary shell with the [additional packages](../shell.nix)

```bash
nix-shell
```

## 2. clone and partition with disko

```bash
git clone https://github.com/yvnth/dotfiles.git ~/dotfiles
sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko -- \
  --mode destroy,format,mount \
  ~/dotfiles/modules/hosts/satella/_disko.nix
```

## 3. inject hardware config

```bash
sudo nixos-generate-config --no-filesystems --root /mnt
rm ~/dotfiles/modules/hosts/satella/_hardware-configuration.nix
sudo cp /mnt/etc/nixos/hardware-configuration.nix ~/dotfiles/modules/hosts/satella/_hardware-configuration.nix
```

## 4. install

```bash
sudo nixos-install --flake ~/dotfiles#satella
```

## 5. chroot and first rebuild

*required to not get locked on login*

### enter chroot

```bash
sudo nixos-enter --root /mnt
```

inside the chroot:

```bash
passwd yvnth
su - yvnth -c 'git clone https://github.com/yvnth/dotfiles.git ~/dotfiles'
rm /home/yvnth/dotfiles/modules/hosts/satella/_hardware-configuration.nix
cp /etc/nixos/hardware-configuration.nix /home/yvnth/dotfiles/modules/hosts/satella/_hardware-configuration.nix
chown yvnth:users /home/yvnth/dotfiles/modules/hosts/satella/_hardware-configuration.nix
nixos-rebuild switch --flake /home/yvnth/dotfiles#satella
exit
```

```bash
reboot
```

## 6. copy age key

```bash
mkdir -p ~/.config/sops/age
cp /path/to/your/keys.txt ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
```

## 7. restore secure boot keys

```bash
sudo cp -r /path/to/your/sbctl /var/lib/sbctl
sudo chmod 700 /var/lib/sbctl/keys
sudo find /var/lib/sbctl/keys -name "*.key" -exec chmod 600 {} \;
```

## 8. build and switch

```bash
sudo nixos-rebuild switch --flake ~/dotfiles#satella
reboot
```

> after reboot, lanzaboote will automatically enroll your keys into the firmware.
>
> go into uefi and enable secure boot if it isn't already.

## 9. regenerate ssh public key

```bash
ssh-keygen -y -f ~/.ssh/id_ed25519 > ~/.ssh/id_ed25519.pub
```

## 10. import gpg key & restore password store

```bash
gpg --import ~/.gnupg/secret-key.asc
gpg --import-ownertrust ~/.gnupg/ownertrust.txt
cp -r /path/to/your/pass ~/.password-store
```
