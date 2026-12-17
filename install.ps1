
$ErrorActionPreference = "Stop"

$P4T0 = @{
    Name       = "P4T0 Audio"
    Version    = "0.1.0"
    Repository = "https://github.com/pfbastos/P4T0-Audio-Installer"
    Branch     = "main"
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

    $coreUrl = "https://raw.githubusercontent.com/pfbastos/P4T0-Audio-Installer/main/modules/core.ps1"
    $coreUrl += "?v=" + [guid]::NewGuid().ToString()

    Write-Host "Baixando modulo principal..." -ForegroundColor Cyan

    $coreScript = Invoke-RestMethod -Uri $coreUrl

    if ([string]::IsNullOrWhiteSpace($coreScript)) {
        throw "Nao foi possivel baixar o modulo principal."
    }

    . ([scriptblock]::Create($coreScript))

    if (-not (Test-P4T0Administrator)) {
        Write-Host "Solicitando permissao de administrador..." -ForegroundColor Yellow

       $scriptUrl = "https://raw.githubusercontent.com/pfbastos/P4T0-Audio-Installer/main/install.ps1"

Start-Process powershell.exe -Verb RunAs -ArgumentList @(
    "-NoProfile",
    "-ExecutionPolicy", "Bypass",
    "-Command", "Invoke-Expression (Invoke-RestMethod '$scriptUrl')"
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
