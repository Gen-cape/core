# Automatically prompt before activating/cleaning in all nh commands
export NH_ASK := "1"

# Dotter link non forced
link *args:
    cd areas/external && dotter {{ args }}

# Dotter link forced
link-force *args:
    cd areas/external && dotter -f {{ args }}

# Dotter remove symlinks
undeploy *args:
    cd areas/external && dotter undeploy {{ args }}

# Build only (no sudo, no activation)
build:
    nh os build .

# Build & activate temporarily (reverts on reboot)
test:
    nh os test .

# Switch system via nh (builds first, shows diff, then prompts)
switch:
    nh os switch .

# Boot-switch system via nh
boot:
    nh os boot .

# Switch home manager via nh
home:
    nh home switch .

# Switch both system and home-manager
all:
    nh os switch . && nh home switch .

all-boot:
    nh os boot . && nh home switch .

# Clean old generations while keeping a safety net for rollbacks
clean:
    nh clean all --keep 5 --keep-since 7d
