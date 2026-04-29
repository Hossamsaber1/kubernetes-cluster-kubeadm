#!/bin/bash
set -e

echo "[1/4] Install dependencies..."
sudo apt update
sudo apt install -y apt-transport-https ca-certificates curl gpg

echo "[2/4] Add Kubernetes apt repository..."
sudo mkdir -p /etc/apt/keyrings

curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.35/deb/Release.key | \
sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg

echo 'deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/v1.35/deb/ /' | \
sudo tee /etc/apt/sources.list.d/kubernetes.list

echo "[3/4] Install kubelet kubeadm kubectl..."
sudo apt update
sudo apt install -y kubelet kubeadm kubectl

echo "[4/4] Hold Kubernetes packages..."
sudo apt-mark hold kubelet kubeadm kubectl

echo "Kubernetes tools installation completed."
