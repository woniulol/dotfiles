# System Configuration

This directory contains system-level configuration files that require root privileges to deploy.

Unlike user-level configurations managed by GNU Stow, these files are copied directly to their corresponding system directories.

## Directory Structure

```
system/
├── README.md
└── etc/
    └── systemd/
        └── system/
            └── nvidia-rtx4060-clocks.service
```

## Systemd Services

### NVIDIA RTX 4060 Clock Configuration

Configures the graphics clock range of the NVIDIA GeForce RTX 4060 Laptop GPU to 900–3105 MHz. This prevents excessive GPU downclocking during idle periods, reducing animation stuttering in Niri caused by delayed GPU frequency scaling.

**Installation**

Run the following commands from the root of the dotfiles repository:

```bash
sudo install -Dm644 \
    system/etc/systemd/system/nvidia-rtx4060-clocks.service \
    /etc/systemd/system/nvidia-rtx4060-clocks.service

sudo systemctl daemon-reload
sudo systemctl enable --now nvidia-rtx4060-clocks.service
```

**Verification**

```bash
systemctl status nvidia-rtx4060-clocks.service
```

**Uninstallation**

```bash
sudo systemctl disable --now nvidia-rtx4060-clocks.service
sudo rm /etc/systemd/system/nvidia-rtx4060-clocks.service
sudo systemctl daemon-reload
```

**Monitoring**

```bash
nvidia-smi \
    --query-gpu=clocks.gr,clocks.mem,pstate \
    --format=csv -lms 200
```

Stopping the service restores NVIDIA's default GPU clock management.

**Notes**

- This service is hardware-specific.
- Verify the GPU PCI address and supported clock frequencies before deploying it on another machine.
- The service executes once during system startup and does not run a continuous background process.
- Increasing the minimum graphics clock may increase idle power consumption.

## Deployment Policy

- Use GNU Stow for user-level configurations.
- Use `sudo install` for system-level configurations.
- Avoid symbolic links from privileged system directories to user-writable files.
- Enable systemd services explicitly after deployment.
- Review hardware-specific configurations before deploying them on other machines.
