# 🤖 JARVIS-RL v4.1 Stack Installer

Instalador automatizado para **JARVIS-RL v4.1 + n8n + Ollama** com suporte GPU NVIDIA.

## 🎯 O que é isso?

Stack completa de IA autônoma que integra:

- **JARVIS-RL v4.1**: Sistema de agentes autônomos com aprendizado por reforço
- **n8n**: Plataforma de automação visual (400+ integrações)
- **Ollama**: Servidor de LLMs locais com aceleração GPU

## 📦 Arquivos Incluídos

- `jarvis-rl-v4.1-final-100percent.tar.gz` - Pacote JARVIS-RL v4.1 (2.2 MB)
- `install_jarvis_stack.sh` - Script de instalação automatizado
- `GUIA_INSTALACAO_JARVIS_STACK.md` - Documentação completa

## 🚀 Instalação Rápida

```bash
# Clone o repositório
git clone https://github.com/SEU_USUARIO/jarvis-stack-installer.git
cd jarvis-stack-installer

# Execute o instalador
bash install_jarvis_stack.sh
```

## 📋 Pré-requisitos

- Ubuntu 24.04 LTS (WSL2 recomendado)
- Node.js v22+
- Docker
- Ollama instalado
- GPU NVIDIA com drivers CUDA

## 📚 Documentação

Veja o [Guia Completo de Instalação](GUIA_INSTALACAO_JARVIS_STACK.md) para instruções detalhadas.

## 🎮 Após a Instalação

```bash
# Iniciar o stack
cd ~/jarvis-stack
./start.sh

# Verificar status
./status.sh

# Parar o stack
./stop.sh
```

## 🌐 URLs de Acesso

- **n8n**: http://localhost:5678
- **JARVIS**: http://localhost:3000
- **Ollama**: http://localhost:11434

## 📄 Licença

MIT License

## 🆘 Suporte

Para problemas ou dúvidas, consulte a documentação completa.

---

**Criado por:** Manus AI  
**Data:** Dezembro 2025
