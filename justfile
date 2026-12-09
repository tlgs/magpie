default:
    @just --list --unsorted

up: base storage k3s traefik metallb local-path-provisioner samba blocky ntfy

[group('ansible')]
base:
    ansible-playbook ansible/base.yaml

[group('ansible')]
storage:
    ansible-playbook ansible/storage.yaml

[group('ansible')]
k3s:
    ansible-playbook ansible/k3s.yaml

[group('infra')]
traefik:
    helm upgrade --install traefik-config k8s/infra/traefik-config \
      -n kube-system

[group('infra')]
metallb: traefik
    helm dependency build k8s/infra/metallb
    helm upgrade --install metallb k8s/infra/metallb \
      -n metallb-system --create-namespace --wait
    helm upgrade --install metallb-pool k8s/infra/metallb-pool \
      -n metallb-system

[group('infra')]
local-path-provisioner:
    helm upgrade --install local-path-provisioner k8s/infra/local-path-provisioner \
      -n local-path-storage --create-namespace

[group('apps')]
samba:
    helm upgrade --install samba k8s/apps/samba \
      -n samba --create-namespace \
      -f k8s/apps/samba/secrets.yaml

[group('apps')]
blocky:
    helm upgrade --install blocky k8s/apps/blocky \
      -n blocky --create-namespace

[group('apps')]
ntfy:
    helm upgrade --install ntfy k8s/apps/ntfy \
      -n ntfy --create-namespace
