
$ErrorActionPreference = "Stop"

$P4T0 = @{
    Name       = "P4T0 Audio"
    Version    = "0.1.0"
    Repository = "https://github.com/pfbastos/P4T0-Audio-Installer"
}

function Write-Banner {
    Clear-Host
    Write-Host ""
    Write-Host "  P4T0 AUDIO" -ForegroundColor DarkYellow
    Write-Host "  Installer v$($P4T0.Version)" -ForegroundColor White
    Write-Host "  Windows 10/11 x64" -ForegroundColor Gray
    Write-Host ""
}

function Start-P4T0 {
    Write-Banner

    $modulePath = Join-Path $PSScriptRoot "modules\core.ps1"

    if (-not (Test-Path $modulePath)) {
        throw "Modulo principal nao encontrado: $modulePath"
    }

    . $modulePath

    if (-not (Test-P4T0Administrator)) {
        Write-Host "Solicitando permissao de administrador..." -ForegroundColor Yellow

        Start-Process powershell.exe -Verb RunAs -ArgumentList @(
            "-NoProfile",
            "-ExecutionPolicy", "Bypass",
            "-File", "`"$PSCommandPath`""
        )

        return
    }

    Initialize-P4T0
    Write-P4T0Log "Verificando compatibilidade..."
    Test-P4T0Compatibility

    Write-Host ""
    Write-Host "P4T0 Audio carregado com sucesso." -ForegroundColor Green
    Read-Host "Pressione ENTER para sair"
}

try {
    Start-P4T0
}
catch {
    Write-Host ""
    Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host "Pressione ENTER para sair"
}
