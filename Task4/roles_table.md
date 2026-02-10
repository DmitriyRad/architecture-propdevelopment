| Роль | Права роли | Группы пользователей |
| --- | --- | --- |
| **Cluster Admin** | Полный доступ ко всем ресурсам кластера (create, read, update, delete, управление RBAC, nodes, namespaces, secrets). | DevOps лиды, руководители платформенной команды |
| **Namespace Admin** | Полный доступ к ресурсам внутри своего namespace (deployments, services, configmaps, secrets, pods). Нет доступа к настройкам кластера | Тимлиды разработки, старшие DevOps инженеры |
| **Developer** | Деплой и обновление приложений (deployments, pods, services, configmaps — create/read/update). Просмотр логов и статусов | Backend разработчики, интеграционные разработчики |
| **Read Only / Auditor** | Только просмотр ресурсов (get, list, watch). Без доступа к secrets и изменению конфигурации | Безопасность, аудиторы, архитекторы, аналитики |
| **CI/CD Service Account** | Деплой приложений, обновление образов, чтение configmaps, ограниченный доступ к secrets (только необходимые для деплоя) | CI/CD системы (GitLab CI, Jenkins, ArgoCD, Flux) |
| **Monitoring Role** | Чтение метрик, pod статусов, events, доступ к monitoring endpoints | Команда мониторинга, SRE, системы Prometheus / Grafana |
| **Support / L1 Operations** | Просмотр логов, pod статусов, рестарт pod (delete pod), без доступа к secrets и configmaps | Первая линия поддержки, NOC |