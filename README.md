# Kubernetes Cluster Setup Using kubeadm

A complete GitHub-ready documentation repo for building a Kubernetes cluster from scratch using **kubeadm**, **containerd**, and **Calico CNI**.

## Project Goal

Build a practical Kubernetes cluster with:

- 1 Control Plane / Master Node
- 2 Worker Nodes
- containerd as container runtime
- kubeadm for cluster bootstrap
- kubelet on all nodes
- kubectl for cluster management
- Calico as CNI network plugin
- Nginx test deployment

---

## Architecture
![Architecture](/screenshots/Architecture%20Diagram.png)
```text
User / Admin
    |
    v
kubectl
    |
    v
+-----------------------------+
| Master / Control Plane      |
|-----------------------------|
| API Server                  |
| etcd                        |
| Scheduler                   |
| Controller Manager          |
| kubelet                     |
| containerd                  |
+-------------+---------------+
              |
              |
  ---------------------------
  |                         |
  v                         v
+----------------+     +----------------+
| Worker01       |     | Worker02       |
|----------------|     |----------------|
| kubelet        |     | kubelet        |
| containerd     |     | containerd     |
| Pods           |     | Pods           |
+----------------+     +----------------+
```

---

## Lab Environment

| Node | Hostname | Role | Example IP |
|---|---|---|---|
| Node 1 | master | Control Plane | 192.168.223.128 |
| Node 2 | worker01 | Worker | 192.168.223.xxx |
| Node 3 | worker02 | Worker | 192.168.223.xxx |

---

## Repository Structure

```text
kubernetes-cluster-kubeadm/
├── README.md
├── .gitignore
├── docs/
│   ├── 01-architecture.md
│   ├── 02-prerequisites.md
│   ├── 03-master-setup.md
│   ├── 04-worker-setup.md
│   ├── 05-deploy-test-app.md
│   └── 06-troubleshooting.md
├── scripts/
│   ├── 01-common-setup.sh
│   ├── 02-install-kubernetes-tools.sh
│   ├── 03-master-init.sh
│   ├── 04-install-calico.sh
│   ├── 05-generate-join-command.sh
│   └── 06-worker-join-template.sh
├── manifests/
│   └── nginx-test.yaml
├── screenshots/
│   └── .gitkeep
└── .github/
    └── workflows/
        └── markdown-check.yml
```

---

## Quick Start

> Run the common setup and Kubernetes installation scripts on **all nodes**.

### 1. Prepare all nodes

```bash
chmod +x scripts/*.sh
./scripts/01-common-setup.sh
./scripts/02-install-kubernetes-tools.sh
```

### 2. Initialize master

Run only on the master node:

```bash
./scripts/03-master-init.sh
```

### 3. Install Calico

Run on master:

```bash
./scripts/04-install-calico.sh
```

### 4. Generate join command

Run on master:

```bash
./scripts/05-generate-join-command.sh
```

Copy the generated command.

### 5. Join workers

Run the generated `kubeadm join` command on each worker node.

### 6. Verify cluster

Run on master:

```bash
kubectl get nodes

```
![node](/screenshots/cluster-ready.PNG)
Expected output:

```text
NAME       STATUS   ROLES           VERSION
master     Ready    control-plane   v1.35.x
worker01   Ready    <none>          v1.35.x
worker02   Ready    <none>          v1.35.x
```

---

## Test Deployment

Deploy Nginx:

```bash
kubectl apply -f manifests/nginx-test.yaml
```

Check pods and service:

```bash
kubectl get pods -o wide
kubectl get svc
```

Access app:

```text
http://<NODE-IP>:<NODE-PORT>
```

Use `http://`, not `https://`, unless you configured TLS.

---

## Important Notes

- `kubeadm init` runs only on the master.
- `kubeadm join` runs on workers.
- `kubelet` and `containerd` are required on all nodes.
- `kubectl` mainly runs from the master/admin machine.
- Calico is required to make nodes become `Ready`.

---

## Author

**Hossam Saber**
DevOps Engineer | Kubernetes | Docker | Linux | Cloud
