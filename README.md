# Практична робота №6 — Оркестрація контейнерів за допомогою Kubernetes (Minikube)

**Студент:** Кульомін Нікіта, група З-41
**Варіант:** 1 (21 mod 10 = 1) — простий веб-сервер Nginx

## Завдання
Створити Deployment з образом nginx (1 репліка), експонувати його через Service типу NodePort,
відкрити в браузері через `minikube service` і зробити скріншот.

## Файли
| Файл | Опис |
|---|---|
| `k8s/deployment.yaml` | Deployment `nginx-web`, образ `nginx:1.27`, 1 репліка |
| `k8s/service.yaml` | Service `nginx-web` типу NodePort (порт 80 → nodePort 30080) |
| `run.ps1` | скрипт, який виконує всі команди роботи (Windows, PowerShell) |
| `output/commands.txt` | вивід команд |
| `screenshots/` | скріншоти терміналу і сторінки nginx у браузері |

## Як запустити
```powershell
minikube start --driver=docker
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl get deployments
kubectl get pods
kubectl get services
minikube service nginx-web
```
Або все одразу: `powershell -ExecutionPolicy Bypass -File .\run.ps1`

Зупинити кластер: `minikube stop`.

## Результат
- Deployment `nginx-web` — 1/1 Ready, под `Running`.
- Service `nginx-web` — NodePort `80:30080/TCP`.
- `minikube service nginx-web` відкрив сторінку **Welcome to nginx!**

![kubectl](screenshots/01_kubectl_pods_services.png)
![nginx](screenshots/02_nginx_browser.png)
