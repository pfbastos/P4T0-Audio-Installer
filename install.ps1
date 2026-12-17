# install.ps1

$ErrorActionPreference = "Stop"

$P4T0 = @{
 Name = "P4T0 Audio"
 Version = "0.1.0"
 Repository = "https://github.com/pfbastos/P4T0-Audio-Installer"
 Branch = "main"
}

param(
    [switch]$Silent,
    [switch]$Verbose,
    [string]$Component,
    [string]$LocalInstallersPath
)

function Write-Banner {
 Clear-Host
 Write-Host ""
 Write-Host " P4T0 AUDIO" -ForegroundColor DarkYellow
 Write-Host " Installer v$($P4T0.Version)" -ForegroundColor White
 Write-Host " Windows 10/11 x64" -ForegroundColor Gray
 Write-Host ""
}

function Write-VerboseWriteLine {
 if ($Verbose) {
  Write-Host $args[0] -ForegroundColor Gray
 }
}

function Start-P4T0 {
 Write-Banner

 Write-VerboseWriteLine "Iniciando P4T0 Audio Installer..."

 $coreUrl = "https://raw.githubusercontent.com/pfbastos/P4T0-Audio-Installer/main/modules/core.ps1"
 $coreUrl += "?v=" + [guid]::NewGuid().ToString()

 Write-VerboseWriteLine "Baixando modulo principal..."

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

 # Definir caminho de instaladores locais se fornecido
 if ($PSBoundParameters.ContainsKey('LocalInstallersPath')) {
  Write-VerboseWriteLine "Definindo caminho de instaladores locais: $LocalInstallersPath"
  $env:P4T0_LOCAL_INSTALLERS = $LocalInstallersPath
 }

 # Se especificado um componente específico, definir variável de ambiente
 if ($PSBoundParameters.ContainsKey('Component')) {
  Write-VerboseWriteLine "Instalando componente especificado: $Component"
  $env:P4T0_TARGET_COMPONENT = $Component
 }

 Initialize-P4T0
 Write-P4T0Log "Verificando compatibilidade..."
 Test-P4T0Compatibility

 Write-Host ""
 Write-Host "P4T0 Audio carregado com sucesso." -ForegroundColor Green

 if (-not $Silent) {
  Read-Host "Pressione ENTER para sair"
 }
}

try {
 Start-P4T0
}
catch {
 Write-Host ""
 Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red
 if ($Verbose) {
  Write-Host "StackTrace: $($_.ScriptStackTrace)" -ForegroundColor Gray
 }
 if (-not $Silent) {
  Read-Host "Pressione ENTER para sair"
 }
}