#!/bin/bash
set -e

CLUSTER_NAME="prod-lab"
KUBECONFIG_PATH="$HOME/.kube/config"

echo "🚀 STARTING HEALTHCARE PLATFORM"

echo "🔹 Starting Docker..."
sudo systemctl start docker

echo "🔹 Waiting for Docker..."
sleep 5
docker ps >/dev/null

echo "🔹 Creating kubeconfig directory..."
mkdir -p ~/.kube

echo "🔹 Starting k3d cluster: ${CLUSTER_NAME}"
k3d cluster start ${CLUSTER_NAME}

echo "🔹 Generating kubeconfig..."
k3d kubeconfig get ${CLUSTER_NAME} > ${KUBECONFIG_PATH}
export KUBECONFIG=${KUBECONFIG_PATH}

echo "🔹 Switching kubectl context..."
kubectl config use-context k3d-${CLUSTER_NAME}

echo "🔹 Waiting for nodes to be Ready..."
kubectl wait node --all --for=condition=Ready --timeout=180s

echo "🔹 Bringing up infra & apps (if manifests exist)..."
if [ -d "manifests/infra" ]; then
  kubectl apply -f manifests/infra/ || true
fi

if [ -d "manifests/apps" ]; then
  kubectl apply -f manifests/apps/ || true
fi

echo "✅ PLATFORM STARTED SUCCESSFULLY"
kubectl get nodes
