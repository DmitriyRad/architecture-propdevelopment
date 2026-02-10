
# Управление трафиком внутри кластера Kubernetes

Описание задания
В рамках задания необходимо настроить сетевую изоляцию сервисов внутри Kubernetes-кластера с использованием NetworkPolicy.
Цель — разграничить сетевой трафик между сервисами UI и API и запретить любой неразрешённый доступ.

## Архитектура сервисов
В кластере развернуты 4 сервиса (Pods + Services) на базе образа nginx:

| Сервис                      | Метку              |
|-----------------------------|--------------------| 
| **Front UI**                | front-end          |
| **Backend Api**             | back-end-api       |
| **Admin UI**                | admin-front-end    |
| **Admin Backend API**       | admin-back-end-api |

## Требования безопасности

###  Необходимо разрешить обмен трафиком между:
- front-end ↔ back-end-api
- admin-front-end ↔ admin-back-end-api

### Запретить:
- Любой другой межсервисный трафик
- Доступ к сервисам от других Pod

### Развертывание сервисов
``` 
kubectl run front-end-app --image=nginx --labels role=front-end --expose --port 80
kubectl run back-end-api-app --image=nginx --labels role=back-end-api --expose --port 80
kubectl run admin-front-end-app --image=nginx --labels role=admin-front-end --expose --port 80
kubectl run admin-back-end-api-app --image=nginx --labels role=admin-back-end-api --expose --port 80 
```

### Настройка сетевых политик non-admin-api-allow.yaml
``` 
kubectl apply -f non-admin-api-allow.yaml
``` 
## Используемый подход безопасности
- Default Deny - Сначала блокируется весь входящий и исходящий трафик.
- Allow Only Required Traffic - Разрешается только необходимый трафик между связанными сервисами.

### Подход соответствует принципам:
- Zero Trust
- Least Privilege
- Microsegmentation

## Проверка работы сетевых политик
### Запуск тестового Pod:
``` 
kubectl run test-$RANDOM --rm -i -t --image=alpine -- sh
```
### Проверка доступа:
### Разрешённый доступ
```
wget -qO- http://back-end-api-app
wget -qO- http://admin-back-end-api-app 
```
### Не должно работать
```
front-end -> admin-back-end-api
admin-front-end -> back-end-api
```

### У меня NetworkPolicy работает только если включен CNI. Включал так:
```
minikube start --cni=calico
```