default:
    @just --list

metallb:
    helm dependency build k8s/infra/metallb
    helm upgrade --install metallb k8s/infra/metallb \
      -n metallb-system --create-namespace --wait
    helm upgrade --install metallb-pool k8s/infra/metallb-pool \
      -n metallb-system

traefik:
    helm upgrade --install traefik-config k8s/infra/traefik-config \
      -n kube-system

samba:
    helm upgrade --install samba k8s/apps/samba \
      -n samba --create-namespace \
      -f k8s/apps/samba/secrets.yaml
