#!/bin/bash

echo "Создание пользователей"

NAMESPACE=default

kubectl create serviceaccount viewer-sa -n $NAMESPACE
kubectl create serviceaccount configurator-sa -n $NAMESPACE
kubectl create serviceaccount privileged-sa -n $NAMESPACE

echo "Пользователий созданы"

echo "Viewer token:"
kubectl create token viewer-sa -n $NAMESPACE

echo "Configurator token:"
kubectl create token configurator-sa -n $NAMESPACE

echo "Privileged token:"
kubectl create token privileged-sa -n $NAMESPACE