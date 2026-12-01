default:
    @just --list

samba:
    helm upgrade --install samba k8s/apps/samba \
      -n samba --create-namespace \
      -f k8s/apps/samba/secrets.yaml
