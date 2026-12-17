# P4T0 Audio - Components Module

$script:P4T0Components = @(
    "VB-CABLE",
    "Voicemeeter Standard",
    "ReaPlugs",
    "Equalizer APO",
    "P4T0 Presets",
    "HRIR Files",
    "JSFX Plugins",
    "ATK Spatial Engine"
)

# Caminho padrão para instaladores locais (pode ser sobrescrito via parâmetro)
function Get-P4T0InstallersPath {
    return Join-Path $env:USERPROFILE "P4T0Audio\Installers"
}

function Install-P4T0Component {
    param(
        [string]$ComponentName,
        [string]$InstallersPath
    )

    # Normalizar nome do componente para busca de arquivo
    $normalizedName = $ComponentName -replace '\s+', ''
    
    # Lista de extensões de instalação comuns
    $installerExtensions = @(".exe", ".msi", ".ps1", ".bat")
    
    # Procurar arquivo de instalação local
    $foundInstaller = $null
    foreach ($ext in $installerExtensions) {
        $possiblePath = Join-Path $InstallersPath "$normalizedName$ext"
        if (Test-Path $possiblePath) {
            $foundInstaller = $possiblePath
            break
        }
    }
    
    if ($foundInstaller) {
        Write-P4T0Log "Instalando $ComponentName a partir de $foundInstaller" "INFO"
        
        try {
            # Executar instalador dependendo do tipo
            $ext = [System.IO.Path]::GetExtension($foundInstaller).ToLower()
            
            switch ($ext) {
                ".exe" {
                    # Executar silenciosamente com possível suporte a /silent ou /quiet
                    $process = Start-Process -FilePath $foundInstaller -ArgumentList "/silent" -Wait -PassThru -ErrorAction Stop
                }
                ".msi" {
                    $process = Start-Process -FilePath "msiexec.exe" -ArgumentList "/i `"$foundInstaller`" /quiet" -Wait -PassThru -ErrorAction Stop
                }
                ".ps1" {
                    # Executar script PowerShell
                    & "$foundInstaller" -ErrorAction Stop
                }
                ".bat" {
                    # Executar arquivo batch
                    cmd /c `"$foundInstaller`" -ErrorAction Stop
                }
                default {
                    # Tentar executar diretamente
                    & $foundInstaller -ErrorAction Stop
                }
            }
            
            Write-P4T0Log "✓ $ComponentName instalado com sucesso" "SUCCESS"
            return $true
        }
        catch {
            Write-P4T0Log "✗ Erro ao instalar $ComponentName: $($_.Exception.Message)" "ERROR"
            return $false
        }
    }
    else {
        Write-P4T0Log "⊘ Arquivo de instalação não encontrado para $ComponentName" "WARNING"
        Write-P4T0Log "  Procurado em: $InstallersPath" "INFO"
        return $false
    }
}

function Initialize-P4T0Components {
    Write-P4T0Log "Catalogo de componentes P4T0 carregado." "SUCCESS"
    
    # Obter caminho dos instaladores (pode ser passado como parâmetro ou usar padrão)
    $installersPath = $PSBoundParameters['InstallersPath'] -or Get-P4T0InstallersPath
    
    # Garantir que o diretório existe
    if (-not (Test-Path $installersPath)) {
        Write-P4T0Log "Diretório de instaladores nao encontrado: $installersPath" "WARNING"
        Write-P4T0Log "  Criando diretorio..." "INFO"
        New-Item -ItemType Directory -Path $installersPath -Force | Out-Null
    }
    
    # Instalar cada componente da lista
    Write-P4T0Log "Iniciando instalacao de $($P4T0Components.Count) componentes..." "INFO"
    
    foreach ($component in $P4T0Components) {
        Install-P4T0Component -ComponentName $component -InstallersPath $installersPath
    }
    
    Write-P4T0Log "Processo de instalacao de componentes concluido." "SUCCESS"
}