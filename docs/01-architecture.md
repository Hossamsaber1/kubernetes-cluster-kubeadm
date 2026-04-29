# Kubernetes Cluster Architecture

This cluster contains:

- Master node / Control Plane
- Worker nodes
- containerd runtime
- Calico networking
- Nginx test workload

## Main Components

### API Server
The main entry point for all Kubernetes operations.

### etcd
The key-value database that stores cluster state.

### Scheduler
Chooses which worker node will run each pod.

### Controller Manager
Keeps the current state aligned with the desired state.

### kubelet
Runs on every node and communicates with the API Server.

### containerd
Runs containers requested by kubelet.

### Calico
Provides pod networking and network policy support.
