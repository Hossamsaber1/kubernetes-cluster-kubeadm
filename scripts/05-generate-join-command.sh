#!/bin/bash
set -e

echo "Generating kubeadm join command..."
kubeadm token create --print-join-command
