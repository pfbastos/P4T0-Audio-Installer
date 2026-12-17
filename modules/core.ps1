# P4T0 Audio - Core Module

$script:P4T0LogPath = Join-Path $env:ProgramData "P4T0Audio\Logs"

function Initialize-P4T0 {
    if (-not (Test-Path $script:P4T0LogPath)) {
        New-Item -ItemType Directory -Path $script:P4T0LogPath -Force | Out-Null
    }

    $script:P4T0LogFile = Join-Path $script:P4T0LogPath (
        "install_{0}.log" -f (Get-Date -Format "yyyyMMdd_HHmmss")
    )

    Write-P4T0Log "P4T0 Audio iniciado."

    try {
        $componentsUrl = "https://raw.githubusercontent.com/pfbastos/P4T0-Audio-Installer/main/modules/components.ps1"
        $componentsUrl += "?v=" + [guid]::NewGuid().ToString()

        $componentsScript = Invoke-RestMethod -Uri $componentsUrl -ErrorAction Stop

        if ([string]::IsNullOrWhiteSpace($componentsScript)) {
            throw "Modulo de componentes vazio."
        }

        . ([scriptblock]::Create($componentsScript))

        # Passar caminho de instaladores locais via parâmetro
        $installersPath = $env:P4T0_LOCAL_INSTALLERS
        if ($installersPath) {
            Initialize-P4T0Components -InstallersPath $installersPath
        }
        else {
            Initialize-P4T0Components
        }
    }
    catch {
        Write-P4T0Log "Erro ao carregar componentes: $($_.Exception.Message)" "ERROR"
        throw
    }
}