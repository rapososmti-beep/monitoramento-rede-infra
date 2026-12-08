# Script simples de verificação de conectividade de rede
$hosts = @("8.8.8.8", "1.1.1.1", "google.com")

Write-Host "Iniciando teste de conectividade..." -ForegroundColor Cyan

foreach ($alvo in $hosts) {
    if (Test-Connection -ComputerName $alvo -Count 2 -Quiet) {
        Write-Host "[OK] $alvo está acessível." -ForegroundColor Green
    } else {
        Write-Host "[FALHA] $alvo não respondeu." -ForegroundColor Red
    }
}
