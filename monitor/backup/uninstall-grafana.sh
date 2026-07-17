#!/bin/bash
set -e

NS=monitoring

echo "== 1. 卸载 Helm release（如果存在） =="
helm uninstall grafana -n $NS 2>/dev/null || true

echo "== 2. 删除 Deployment / Service / Ingress =="
kubectl delete deploy,svc,ingress -l app=grafana -n $NS --ignore-not-found

echo "== 3. 删除 Pod =="
kubectl delete pod -l app=grafana -n $NS --force --grace-period=0 --ignore-not-found

echo "== 4. 删除 ConfigMap / Secret =="
kubectl delete configmap,secret -l app=grafana -n $NS --ignore-not-found

echo "== 5. 删除 PVC（非常关键） =="
kubectl delete pvc grafana-pvc -n $NS --ignore-not-found

echo "== 6. 删除 PV（如果你确定不用） =="
kubectl delete pv grafana-pv --ignore-not-found

echo "== 7. 清理残留的 Finalizers（卡死用） =="
for p in $(kubectl get pvc -n $NS | grep grafana | awk '{print $1}'); do
  kubectl patch pvc $p -n $NS -p '{"metadata":{"finalizers":null}}' || true
done

for p in $(kubectl get pv | grep grafana | awk '{print $1}'); do
  kubectl patch pv $p -p '{"metadata":{"finalizers":null}}' || true
done

echo "== 8. 清理本地数据目录（可选，默认不删） =="
echo "如果需要手动删除： rm -rf /data/k8s/pv/grafana"

echo "Grafana 已彻底清理完成"

