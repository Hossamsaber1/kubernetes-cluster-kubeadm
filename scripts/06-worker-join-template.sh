#!/bin/bash
set -e

# Replace the command below with the join command generated on the master:
# kubeadm token create --print-join-command

sudo kubeadm join <MASTER-IP>:6443 --token <TOKEN> \
  --discovery-token-ca-cert-hash sha256:<HASH>
