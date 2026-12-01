# magpie

magpie is an incomplete homelab setup.

| Hostname  | Host                 | OS                     | Storage                  |
| --------- | -------------------- | ---------------------- | ------------------------ |
| pica      | Raspberry Pi 4, 4 GB | Armbian 26.11.3 Trixie | 64GB microSD             |
| cissa     | ROCK 4A+, 4 GB       | Armbian 26.11.3 Trixie | 32GB eMMC                |
| cyanopica | ROCK 4A+, 4 GB       | Armbian 26.11.3 Trixie | 32GB eMMC                |
| urocissa  | ROCK 4A+, 4 GB       | Armbian 26.11.3 Trixie | 32GB eMMC + 1TB SATA SSD |

## Setup

Download OS images, flash microSD cards, write images to the on-board eMMC on the ROCK 4s.

1. `ssh-keygen -t ed25519 -f ~/.ssh/magpie`
2. `ansible-playbook ansible/bootstrap.yaml`
3. `ansible-playbook ansible/base.yaml`
4. `ansible-playbook ansible/k3s.yaml`

### Configuration

```bash
export ANSIBLE_GATHERING=explicit
export ANSIBLE_INVENTORY=$PWD/ansible/hosts.ini
export ANSIBLE_PYTHON_INTERPRETER=auto_silent
export ANSIBLE_PRIVATE_KEY_FILE=~/.ssh/magpie

export KUBECONFIG=$PWD/.kube/config
```

### Other notes

- ROCK 4 eMMC: boot from microSD, then stream the image to `/dev/mmcblk0` over SSH.
- urocissa's SSD: USB 2.0 port only (USB 3 fails at cold boot).
  After a reboot or poweroff it often stays missing until a power cut.
- `base.yaml` only partitions and formats the SSD when it's blank; wipe it to start over.
- The [ROCK Pi 23W PoE HAT](https://wiki.radxa.com/ROCKPI_23W_PoE_HAT) fan (PWM) isn't set up;
  [this Armbian forum thread](https://forum.armbian.com/topic/20101-open-pwm-on-rockpi4-to-control-fan-on-poe-hat/)
  is a starting point.
