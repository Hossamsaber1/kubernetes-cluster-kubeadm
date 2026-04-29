#!/bin/bash
set -e

echo "Installing Calico CNI..."
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.31.2/manifests/tigera-operator.yaml || true
kubectl create -f https://raw.githubusercontent.com/projectcalico/calico/v3.31.2/manifests/custom-resources.yaml || true

echo "Waiting for Calico pods..."
kubectl get pods -A

echo "Calico installation submitted."
