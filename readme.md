helm repo add kong https://charts.konghq.com
helm repo update    
helm install kong kong/kong-gateway --set ingressController.enabled=true    
helm install kong kong/kong --namespace kong --create-namespace --set ingressController.installCRDs=false --set proxy.type=LoadBalancer    
helm upgrade kong kong/kong --namespace kong -f values-plugin.yaml