#!/bin/bash

echo "=== Installation K3s Server ==="

# Installer K3s en mode Server
curl -sfL https://get.k3s.io | sh -s - server \
  --flannel-iface=eth1 \
  --write-kubeconfig-mode=644

# Attendre que K3s soit prêt
echo "Attente du démarrage de K3s..."
sleep 10
until kubectl get nodes 2>/dev/null | grep -q "Ready"; do
  echo "Pas encore prêt..."
  sleep 5
done
echo "K3s Server est prêt !"

# Partager le token avec le Worker
cp /var/lib/rancher/k3s/server/node-token /vagrant/node-token
echo "Token partagé !"

# Configurer SSH
mkdir -p /home/vagrant/.ssh
cp /tmp/id_rsa     /home/vagrant/.ssh/id_rsa
cp /tmp/id_rsa.pub /home/vagrant/.ssh/id_rsa.pub
cat /tmp/id_rsa.pub >> /home/vagrant/.ssh/authorized_keys
chmod 600 /home/vagrant/.ssh/id_rsa
chmod 644 /home/vagrant/.ssh/id_rsa.pub
chown -R vagrant:vagrant /home/vagrant/.ssh

echo "=== Server prêt ==="
