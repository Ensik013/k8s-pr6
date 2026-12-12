# Практична робота №6, варіант 1 — Nginx + Service NodePort (Кульомін Нікіта, З-41)
# Запуск:  powershell -ExecutionPolicy Bypass -File .\run.ps1
Set-Location $PSScriptRoot
if (-not (Get-Command minikube -ErrorAction SilentlyContinue)) {
    Write-Host "minikube не встановлено. Виконай: winget install Kubernetes.minikube  і відкрий PowerShell заново." -ForegroundColor Red
    exit 1
}
if (-not (docker info 2>$null)) {
    Write-Host "Docker Desktop не запущено. Запусти його і дочекайся зеленого статусу." -ForegroundColor Red
    exit 1
}

New-Item -ItemType Directory -Force output | Out-Null
$log = "output\commands.txt"
"" | Set-Content $log -Encoding utf8
function Run($cmd) {
    Write-Host "`n> $cmd" -ForegroundColor Cyan
    "`n> $cmd" | Add-Content $log -Encoding utf8
    $out = Invoke-Expression "$cmd 2>&1" | Out-String
    Write-Host $out
    $out | Add-Content $log -Encoding utf8
}
Run "minikube version"
Run "kubectl version --client"
Run "minikube start --driver=docker"
Run "kubectl get nodes"
Run "kubectl apply -f k8s/deployment.yaml"
Run "kubectl apply -f k8s/service.yaml"
Run "kubectl rollout status deployment/nginx-web --timeout=180s"
Run "kubectl get deployments"
Run "kubectl get pods -o wide"
Run "kubectl get services"
Run "kubectl describe service nginx-web"
Write-Host "`n=== ЗРОБИ СКРІНШОТ ЦЬОГО ВІКНА (Win+Shift+S) ===" -ForegroundColor Yellow
Write-Host "Далі відкриється браузер зі сторінкою nginx — зроби скріншот і там." -ForegroundColor Yellow
Write-Host "Щоб завершити, натисни Ctrl+C у цьому вікні.`n" -ForegroundColor Yellow
"`n> minikube service nginx-web" | Add-Content $log -Encoding utf8
minikube service nginx-web
