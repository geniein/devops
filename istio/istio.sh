#!/bin/bash

helm repo add istio https://istio-release.storage.googleapis.com/charts
helm repo update

# Istio CRDs
helm install istio-base istio/base -n istio-system --create-namespace

# Istio control plane
helm install istiod istio/istiod -n istio-system

# NS 단위 Sidecar Auto Injection 
# kubectl label namespace <namespace-name> istio-injection=enabled

# Kiali
helm repo add kiali https://kiali.org/helm-charts
helm repo update

helm install kiali kiali/kiali-server --namespace istio-system