#!/bin/bash

set -e

CLUSTER_NAME="lugx-cluster"
REGION="us-east-1"
NODEGROUP_NAME="lugx-nodegroup"

echo "🔧 Step 1: Creating EKS Cluster with EC2 worker nodes..."
eksctl create cluster \
  --name "$CLUSTER_NAME" \
  --region "$REGION" \
  --nodegroup-name "$NODEGROUP_NAME" \
  --node-type t3.small \
  --nodes 2 \
  --nodes-min 1 \
  --nodes-max 3 \
  --managed

echo "✅ EKS Cluster with EC2 node group created."

echo "📦 Step 2: Deploying Kubernetes Resources..."
kubectl apply -f analytics-service-deployment.yaml
kubectl apply -f frontend-deployment.yaml
kubectl apply -f game-service-deployment.yaml
kubectl apply -f order-service-deployment.yaml

echo "⏳ Step 3: Waiting for Pods to be Ready..."
kubectl wait --for=condition=Ready pods --all --timeout=300s

echo "🌐 Step 4: Fetching LoadBalancer URLs..."
kubectl get svc

echo "✅ Deployment Completed."
