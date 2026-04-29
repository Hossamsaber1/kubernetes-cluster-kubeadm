# Worker Setup

Run on every worker:

```bash
./scripts/01-common-setup.sh
./scripts/02-install-kubernetes-tools.sh
```

Generate join command from master:

```bash
kubeadm token create --print-join-command
```

Run the generated command on the worker:

```bash
sudo kubeadm join <MASTER-IP>:6443 --token <TOKEN> \
  --discovery-token-ca-cert-hash sha256:<HASH>
```

Verify from master:

```bash
kubectl get nodes
```
