#!/bin/bash

set -e

CLUSTER_NAME="lugx-cluster"
REGION="us-east-1"

echo "⚠️ Deleting Kubernetes resources..."

kubectl delete -f order-service-deployment.yaml --ignore-not-found
kubectl delete -f order-postgres-deployment.yaml --ignore-not-found
kubectl delete -f game-service-deployment.yaml --ignore-not-found
kubectl delete -f frontend-deployment.yaml --ignore-not-found
kubectl delete -f analytics-service-deployment.yaml --ignore-not-found

echo "✅ Kubernetes resources deleted."

echo "🧨 Deleting EKS Cluster..."
eksctl delete cluster \
  --name "$CLUSTER_NAME" \
  --region "$REGION"

echo "✅ EKS Cluster and associated EC2 node group deleted."
