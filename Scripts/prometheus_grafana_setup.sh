#!/bin/bash

echo "===== STEP 1: INSTALL HELM ====="
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

echo "===== STEP 2: INSTALL PROMETHEUS + GRAFANA ====="
kubectl create namespace monitoring

helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

helm install monitoring prometheus-community/kube-prometheus-stack \
--version 56.2.1 \
-n monitoring

echo "===== WAITING FOR MONITORING PODS ====="
sleep 120

kubectl get pods -n monitoring

echo "===== STEP 3: GRAFANA ACCESS ====="
echo "Run this command to access Grafana:"
echo "kubectl port-forward svc/monitoring-grafana 3000:80 -n monitoring"

echo "Get Grafana password:"
echo "kubectl get secret --namespace monitoring monitoring-grafana -o jsonpath=\"{.data.admin-password}\" | base64 --decode"

echo "===== SETUP COMPLETE ====="
