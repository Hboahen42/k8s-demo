set -e

NAME="k8s-demo-api"
USERNAME="hboahen"
IMAGE="$USERNAME/$NAME"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing image to Docker Hub..."
docker push $IMAGE

echo "Applying k8s manifests..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods..."
kubectl get pods

echo "Getting services..."
kubectl get services

echo "fetching the main service..."
kubectl get services $NAME-service