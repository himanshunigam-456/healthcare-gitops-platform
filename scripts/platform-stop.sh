#!/bin/bash
set -e

CLUSTER_NAME="prod-lab"
KUBECONFIG_PATH="$HOME/.kube/config"

echo "🛑 STOPPING HEALTHCARE PLATFORM"

if [ -f "${KUBECONFIG_PATH}" ]; then
  export KUBECONFIG=${KUBECONFIG_PATH}
  kubectl config use-context k3d-${CLUSTER_NAME} || true

  echo "🔻 Scaling down applications..."
  kubectl scale deployment --all --replicas=0 -n healthcare-dev || true

  echo "🔻 Scaling down infra..."
  kubectl scale deployment --all --replicas=0 -n healthcare-infra || true
fi

echo "🔻 Stopping k3d cluster: ${CLUSTER_NAME}"
k3d cluster stop ${CLUSTER_NAME}

echo "🔻 Stopping Docker..."
sudo systemctl stop docker

echo "🧹 PLATFORM STOPPED – RAM FREED"
