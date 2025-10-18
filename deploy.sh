set -e

NAME="kubernetes-demo-api"
USERNAME="pehdsa"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image to Docker Hub..."
docker push $IMAGE

echo "Applying Kubernetes configurations..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "getting pod details..."
kubectl get pods

echo "Getting service details..."
kubectl get services

echo "Fetching the main service external IP..."
kubectl get service $NAME-service