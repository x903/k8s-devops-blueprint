#!/bin/bash

# 卸载 Prometheus Helm release
echo "正在卸载 Prometheus Helm release..."
helm uninstall prometheus -n monitoring

# 删除 Prometheus 使用的 PVC
echo "正在删除 Prometheus 使用的 PVC..."
kubectl delete pvc prometheus-pvc -n monitoring

# 删除 Prometheus 使用的 PV（如果不再需要）
echo "如果需要，删除 Prometheus 使用的 PV..."
kubectl delete pv prometheus-pv

# 删除 Prometheus 服务、部署、Pod 等
echo "正在删除 Prometheus 相关的所有资源..."
kubectl delete all -l app=prometheus -n monitoring

# 删除 Prometheus 相关的配置文件（如果存在）
echo "删除 Prometheus 相关的配置文件..."
kubectl delete configmap -l app=prometheus -n monitoring

# 删除持久化存储目录（如果不再需要，可以删除本地存储目录）
echo "如果需要，删除本地存储目录：/data/k8s/pv/prometheus"
# rm -rf /data/k8s/pv/prometheus

# 删除监控命名空间（如果不再需要，可以删除监控命名空间）
echo "如果需要，删除监控命名空间：monitoring"
# kubectl delete namespace monitoring

echo "Prometheus 已成功卸载！"

