#!/bin/bash

echo "=== Installation K3s Worker ==="

# Attendre le token du Server
echo "Attente du token..."
while [ ! -f /vagrant/node-token ]; do
  echo "Token pas encore disponible..."
  sleep 3
done
echo "Token reçu !"

# Lire le token
TOKEN=$(cat /vagrant/node-token)

# Rejoindre le cluster
curl -sfL https://get.k3s.io | \
  K3S_URL=https://192.168.56.110:6443 \
  K3S_TOKEN=$TOKEN \
  sh -s - agent \
  --flannel-iface=eth1

# Configurer SSH
mkdir -p /home/vagrant/.ssh
cp /tmp/id_rsa     /home/vagrant/.ssh/id_rsa
cp /tmp/id_rsa.pub /home/vagrant/.ssh/id_rsa.pub
cat /tmp/id_rsa.pub >> /home/vagrant/.ssh/authorized_keys
chmod 600 /home/vagrant/.ssh/id_rsa
chmod 644 /home/vagrant/.ssh/id_rsa.pub
chown -R vagrant:vagrant /home/vagrant/.ssh

echo "=== Worker prêt ==="
