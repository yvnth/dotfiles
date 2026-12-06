hostname := `hostname -s`

# list all recipes when you execute just
_default:
    @just --list

# switch to the new config
[group("build")]
rebuild host=hostname:
    nh os switch . -H {{ host }}

# activate the new config without adding a boot entry
[group("build")]
test host=hostname:
    nh os test . -H {{ host }}

# add the new config as boot entry, activate on next reboot
[group("build")]
boot host=hostname:
    nh os boot . -H {{ host }}

# update flake inputs, all if none given
[group("build")]
update *input:
    nix flake update {{ input }}

# update inputs then switch
[group("build")]
upgrade: update rebuild

# run flake checks
[group("build")]
check:
    nix flake check --all-systems --show-trace

# format all nix files
[group("build")]
fmt:
    nix fmt

# gc old generations and optimise the store
[group("build")]
clean:
    nh clean all
    sudo nix-store --optimize
