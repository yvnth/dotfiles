# Bootstrap process

# Echidna

Echidna uses ZFS with an encrypted dataset

## 1. Partition with Disko

```bash
git clone https://github.com/yvnth/dotfiles.git ~/dotfiles
sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko -- \
  --mode destroy,format,mount --flake ~/dotfiles#echidna
```

Enter the ZFS encryption passphrase when prompted.

## 2. Inject Hardware Config

```bash
sudo nixos-generate-config --no-filesystems --root /mnt
sudo cp /mnt/etc/nixos/hardware-configuration.nix ~/dotfiles/modules/hosts/echidna/_hardware-configuration.nix
```

## 3. Install

```bash
sudo nixos-install --flake ~/dotfiles#echidna
sudo nixos-enter --root /mnt -c 'passwd yvnth'
sudo chown -R 1000:100 /mnt/home/yvnth
sudo umount -R /mnt
sudo zpool export zroot
reboot
```

The pool has to be exported before the reboot, otherwise the first boot can't import it. After every reboot the ZFS passphrase is entered at the console.

## 4. Copy Age Key

The key isn't on the system at first boot, so services that use secrets fail until it is in place.

```bash
mkdir -p ~/.config/sops/age
cp /path/to/echidna-keys.txt ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
sudo nixos-rebuild switch --flake ~/dotfiles#echidna
```

# Satella

## 1. Enter nix-shell

Enter a temporary shell with the [additional packages](../shell.nix)

```bash
nix-shell
```

## 2. Clone and Partition with Disko

```bash
git clone https://github.com/yvnth/dotfiles.git ~/dotfiles
sudo nix --experimental-features "nix-command flakes" run github:nix-community/disko -- \
  --mode destroy,format,mount \
  ~/dotfiles/modules/hosts/satella/_disko.nix
```

## 3. Inject Hardware Config

```bash
sudo nixos-generate-config --no-filesystems --root /mnt
rm ~/dotfiles/modules/hosts/satella/_hardware-configuration.nix
sudo cp /mnt/etc/nixos/hardware-configuration.nix ~/dotfiles/modules/hosts/satella/_hardware-configuration.nix
```

## 4. Install

```bash
sudo nixos-install --flake ~/dotfiles#satella
```

## 5. Chroot and First Rebuild

*Required to not get locked on login*

### Enter chroot

```bash
sudo nixos-enter --root /mnt
```

Inside the chroot:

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

## 6. Copy Age Key

```bash
mkdir -p ~/.config/sops/age
cp /path/to/your/keys.txt ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
```

## 7. Restore Secure Boot Keys

```bash
sudo cp -r /path/to/your/sbctl /var/lib/sbctl
sudo chmod 700 /var/lib/sbctl/keys
sudo find /var/lib/sbctl/keys -name "*.key" -exec chmod 600 {} \;
```

## 8. Build and Switch

```bash
sudo nixos-rebuild switch --flake ~/dotfiles#satella
reboot
```

> After reboot, Lanzaboote will automatically enroll your keys into the firmware.
>
> Go into UEFI and enable Secure Boot if it isn't already.

## 9. Regenerate SSH Public Key

```bash
ssh-keygen -y -f ~/.ssh/id_ed25519 > ~/.ssh/id_ed25519.pub
```

## 10. Import GPG Key & Restore Password Store

```bash
gpg --import ~/.gnupg/secret-key.asc
gpg --import-ownertrust ~/.gnupg/ownertrust.txt
cp -r /path/to/your/pass ~/.password-store
```
