helm repo add kong https://charts.konghq.com
helm repo update    
helm install kong kong/kong-gateway --set ingressController.enabled=true    
helm install kong kong/kong --namespace kong --create-namespace --set ingressController.installCRDs=false --set proxy.type=LoadBalancer    
helm upgrade kong kong/kong --namespace kong -f values-plugin.yaml



https://developer.konghq.com/custom-plugins/python/

https://medium.com/project44-techblog/custom-plugins-on-kong-gateway-f8edf096edb4

https://discuss.konghq.com/t/python-custom-kong-plugin-issue/13737