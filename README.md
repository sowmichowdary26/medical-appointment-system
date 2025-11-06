# Medical Appointment System - Kubernetes Helm Deployment

This package contains:
- Dockerfiles for frontend and backend (example)
- A Helm chart `medical-appointment` that deploys frontend and backend,
  with Service, Deployment, HorizontalPodAutoscaler, Ingress, ConfigMap and Secret templates.
- `values.yaml` contains sensible defaults and placeholders for image names and repository.

## How to use (example)

1. Build images (replace <registry> and <tag>):

   Backend:
   ```
   docker build -t <registry>/medical-backend:<tag> ./backend
   docker push <registry>/medical-backend:<tag>
   ```

   Frontend:
   ```
   docker build -t <registry>/medical-frontend:<tag> ./frontend
   docker push <registry>/medical-frontend:<tag>
   ```

2. Edit `chart/medical-appointment/values.yaml` and set `image.repository` and `image.tag` for frontend/backend to your pushed images.

3. Install the chart:
   ```
   helm repo add local-file https://example.invalid/   # optional
   helm install med-app ./chart/medical-appointment --namespace medical --create-namespace
   ```

4. Check rollout:
   ```
   kubectl get pods -n medical
   kubectl get svc,ingress -n medical
   ```

5. To upgrade after changing values or images:
   ```
   helm upgrade med-app ./chart/medical-appointment -n medical --reuse-values
   ```

## Notes & best practices
- Replace the placeholder image repository with your private registry or Docker Hub repo.
- Store secrets in a sealed-secrets manager or external secret store in production.
- Configure TLS on the Ingress (the example uses a host and an optional tls block).
- Use CI/CD (GitHub Actions, GitLab CI) to build/push images and run `helm upgrade --install`.
- Add resource requests/limits and Node affinity as needed per your cluster.

