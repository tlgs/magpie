# magpie

magpie is an incomplete homelab setup.

| Hostname  | Host                 | OS                     | Storage                  |
| --------- | -------------------- | ---------------------- | ------------------------ |
| pica      | Raspberry Pi 4, 4 GB | Armbian 26.11.3 Trixie | 64GB microSD             |
| cissa     | ROCK 4A+, 4 GB       | Armbian 26.11.3 Trixie | 32GB eMMC                |
| cyanopica | ROCK 4A+, 4 GB       | Armbian 26.11.3 Trixie | 32GB eMMC                |
| urocissa  | ROCK 4A+, 4 GB       | Armbian 26.11.3 Trixie | 32GB eMMC + 1TB SATA SSD |

> [!CAUTION]
> urocissa's SSD often doesn't come back after a `reboot` or `poweroff`;
> only a physical power cut recovers it. Use a USB 2.0 port only (USB3 fails at cold boot).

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

To write the image to the on-board eMMC (ROCK 4s),
boot from microSD and stream the image over SSH:
`cat Armbian.img | ssh root@<host> 'dd of=/dev/mmcblk0 bs=4M conv=fsync status=progress'`.

`base.yaml` partitions and formats urocissa's SSD only when blank. To start over:

```bash
ssh <host> sudo umount /mnt/ssd
ssh <host> sudo wipefs -a /dev/disk/by-id/<ssd>-part1
ssh <host> sudo wipefs -a /dev/disk/by-id/<ssd>
```

The [ROCK Pi 23W PoE HAT](https://wiki.radxa.com/ROCKPI_23W_PoE_HAT)
has a PWM controllable fan "supported" by Radxa.
It's not straightforward to set it up using Armbian, so I didn't.
Here's a related
[thread on the Armbian forums](https://forum.armbian.com/topic/20101-open-pwm-on-rockpi4-to-control-fan-on-poe-hat/)
that should be a decent starting point.
