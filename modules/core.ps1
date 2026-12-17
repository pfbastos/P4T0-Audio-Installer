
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

        Initialize-P4T0Components
    }
    catch {
        Write-P4T0Log "Erro ao carregar componentes: $($_.Exception.Message)" "ERROR"
        throw
    }
}

function Write-P4T0Log {
    param(
        [Parameter(Mandatory)]
        [string]$Message,

        [ValidateSet("INFO", "SUCCESS", "WARNING", "ERROR")]
        [string]$Level = "INFO"
    )

    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $entry = "[$timestamp] [$Level] $Message"

    if ($script:P4T0LogFile) {
        Add-Content -Path $script:P4T0LogFile -Value $entry
    }

    $color = switch ($Level) {
        "SUCCESS" { "Green" }
        "WARNING" { "Yellow" }
        "ERROR"   { "Red" }
        default   { "Gray" }
    }

    Write-Host $entry -ForegroundColor $color
}

function Test-P4T0Administrator {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = [Security.Principal.WindowsPrincipal]::new($identity)

    return $principal.IsInRole(
        [Security.Principal.WindowsBuiltInRole]::Administrator
    )
}

function Test-P4T0Compatibility {
    if (-not [Environment]::Is64BitOperatingSystem) {
        throw "Windows 64-bit é obrigatório."
    }

    $os = Get-CimInstance Win32_OperatingSystem

    if ($os.Caption -notmatch "Windows 10|Windows 11") {
        throw "Sistema não suportado: $($os.Caption)"
    }

    Write-P4T0Log "Sistema compatível: $($os.Caption)" "SUCCESS"
}
