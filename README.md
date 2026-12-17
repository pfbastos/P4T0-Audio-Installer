# P4T0-Audio-Installer

Custom PowerShell audio installer and configuration manager.

## Visão Geral

O P4T0-Audio-Installer automatiza a instalação e configuração de componentes de áudio em sistemas Windows. Ele foi desenhado para trabalhar com:

- **VB-CABLE** - Driver de cabo virtual
- **Voicemeeter Standard** - Mixer de áudio virtual
- **Equalizer APO** - Equalizador paramétrico
- **ReaPlugs** - Plugins da ReaTeam
- **P4T0 Presets** - Presets personalizados
- **HRIR Files** - Arquivos para áudio espacial
- **JSFX Plugins** - Plugins do REAPER
- **ATK Spatial Engine** - Engine espacial da ASUS

## Requisitos

- Windows 10 ou Windows 11 (64-bit)
- Permissões de Administrador
- PowerShell 5.1+ ou PowerShell 7+

## Como Usar

### Execução Interativa

```powershell
# Baixar e executar
iwr https://raw.githubusercontent.com/pfbastos/P4T0-Audio-Installer/main/install.ps1 | iex

# Ou clonar e executar
.\install.ps1
```

### Flags Disponíveis

| Flag | Descrição |
|------|-----------|
| `-Silent` | Modo silencioso, sem prompts interativos |
| `-Verbose` | Saída detalhada do processo |
| `-Component` | Instalar apenas um componente específico (ex: `-Component EqualizerAPO`) |

### Exemplos

```powershell
# Instalação silenciosa
.\install.ps1 -Silent

# Apenas instalar Equalizer APO
.\install.ps1 -Component EqualizerAPO
```

## Componentes Instalados

O script gerencia os seguintes componentes de áudio:

1. **VB-CABLE** - Driver de áudio virtual de alta qualidade
2. **Voicemeeter Standard** - Virtual audio mixer
3. **Equalizer APO** - Equalização avançada (sistema-wide)
4. **ReaPlugs** - Coleção de plugins de áudio open-source
5. **P4T0 Presets** - Configurações de áudio personalizadas
6. **HRIR Files** - Impulse responses para áudio espacial
7. **JSFX Plugins** - Plugins nativos do REAPER
8. **ATK Spatial Engine** - Tecnologia espacial da ASUS (se presente)

Logs são salvos em: `%ProgramData%\P4T0Audio\Logs\`

## Licença

Este projeto está licenciado sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## Contribuindo

1. Fork o repositório
2. Crie uma branch (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## Suporte

Se encontrar problemas, por favor abra uma issue no repositório ou entre em contato.