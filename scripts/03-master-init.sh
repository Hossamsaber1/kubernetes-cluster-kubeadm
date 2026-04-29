#!/bin/bash
set -e

POD_CIDR="192.168.0.0/16"

echo "Initializing Kubernetes control plane..."
sudo kubeadm init --pod-network-cidr=${POD_CIDR}

echo "Configuring kubectl..."
mkdir -p $HOME/.kube
sudo cp /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config

echo "Master initialization completed."
echo "Next: run ./scripts/04-install-calico.sh"
