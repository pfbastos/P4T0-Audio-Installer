
# ============================================================
# P4T0 AUDIO - INSTALLER
# Author: PFBastos
# Windows 10/11 - x64
# ============================================================

$ErrorActionPreference = "Stop"

$P4T0 = @{
    Name        = "P4T0 Audio"
    Version     = "0.1.0"
    Author      = "PFBastos"
    Repository  = "https://github.com/pfbastos/P4T0-Audio-Installer"
}

function Write-Banner {
    Clear-Host
    Write-Host ""
    Write-Host "  ____  _  _____ ___    Audio" -ForegroundColor DarkYellow
    Write-Host " |  _ \| |/ /_ _|__ \ " -ForegroundColor DarkYellow
    Write-Host " | |_) | ' / | |  / / " -ForegroundColor DarkYellow
    Write-Host " |  __/| . \ | | / /_ " -ForegroundColor DarkYellow
    Write-Host " |_|   |_|\_\___|____|" -ForegroundColor DarkYellow
    Write-Host ""
    Write-Host "  P4T0 AUDIO INSTALLER v$($P4T0.Version)" -ForegroundColor White
    Write-Host "  Windows 10/11 x64" -ForegroundColor Gray
    Write-Host ""
}

function Test-Administrator {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = [Security.Principal.WindowsPrincipal]::new($identity)

    return $principal.IsInRole(
        [Security.Principal.WindowsBuiltInRole]::Administrator
    )
}

function Test-System {
    if (-not [Environment]::Is64BitOperatingSystem) {
        throw "P4T0 Audio requires 64-bit Windows."
    }

    if ([Environment]::OSVersion.Platform -ne "Win32NT") {
        throw "This installer only supports Windows."
    }
}

function Start-P4T0 {
    Write-Banner

    Write-Host " [1] Verificar sistema" -ForegroundColor Cyan
    Test-System
    Write-Host "     Sistema compativel." -ForegroundColor Green

    Write-Host ""
    Write-Host " [2] Verificar privilegios" -ForegroundColor Cyan

    if (-not (Test-Administrator)) {
        Write-Host "     Solicitando permissao de administrador..." -ForegroundColor Yellow

        $scriptPath = $MyInvocation.MyCommand.Path

        if (-not $scriptPath) {
            throw "Execute o arquivo install.ps1 diretamente."
        }

        Start-Process powershell.exe `
            -Verb RunAs `
            -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$scriptPath`""

        return
    }

    Write-Host "     Administrador confirmado." -ForegroundColor Green

    Write-Host ""
    Write-Host " P4T0 Audio - Estrutura inicial carregada." -ForegroundColor Green
    Write-Host ""
    Write-Host " Nenhum driver ou componente foi instalado nesta versao." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Pressione ENTER para sair"
}

try {
    Start-P4T0
}
catch {
    Write-Host ""
    Write-Host " ERRO: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host "Pressione ENTER para sair"
}
