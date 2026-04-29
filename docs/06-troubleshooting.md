# Troubleshooting

## kubeadm: command not found

Install Kubernetes tools:

```bash
sudo apt update
sudo apt install -y kubelet kubeadm kubectl
```

## containerd.service could not be found

Install containerd:

```bash
sudo apt update
sudo apt install -y containerd
```

## ip_forward error

Error:

```text
/proc/sys/net/ipv4/ip_forward contents are not set to 1
```

Fix:

```bash
sudo sh -c 'echo 1 > /proc/sys/net/ipv4/ip_forward'
echo "net.ipv4.ip_forward=1" | sudo tee /etc/sysctl.d/k8s.conf
sudo sysctl --system
```

## Node NotReady

Usually CNI is missing or not ready.

Check:

```bash
kubectl get pods -A
kubectl describe node <node-name>
```

Install Calico if missing.

## kubectl localhost:8080 error

Error:

```text
The connection to the server localhost:8080 was refused
```

Reason: kubeconfig is missing.

Fix on master:

```bash
mkdir -p $HOME/.kube
sudo cp /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config
```

## Browser SSL_ERROR_RX_RECORD_TOO_LONG

You opened an HTTP NodePort service using HTTPS.

Use:

```text
http://<Node-IP>:<NodePort>
```

not:

```text
https://<Node-IP>:<NodePort>
```
