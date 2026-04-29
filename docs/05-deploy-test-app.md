# Deploy Test Application

Deploy Nginx:

```bash
kubectl apply -f manifests/nginx-test.yaml
```

Check deployment:

```bash
kubectl get deployments
kubectl get pods -o wide
kubectl get svc
```

Access using NodePort:

```text
http://<Node-IP>:<NodePort>
```

Example:

```text
http://192.168.223.128:31523
```

If you see SSL error in browser, use `http://` instead of `https://`.
