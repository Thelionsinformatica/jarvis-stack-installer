# 🚀 Guia de Instalação - JARVIS-RL v4.1 + n8n + Ollama

## 📋 Stack Completa

Esta instalação configura um ambiente completo de IA autônoma com:

- **JARVIS-RL v4.1**: Sistema de agentes autônomos com aprendizado por reforço
- **n8n**: Plataforma de automação e integração (400+ serviços)
- **Ollama**: Servidor de LLMs locais com suporte GPU RTX 4070

## 🎯 Arquitetura

```
┌─────────────────────────────────────┐
│      JARVIS-RL v4.1                 │
│    (Orquestrador Inteligente)       │
│  - Raciocínio e planejamento        │
│  - Gerenciamento de agentes         │
│  - Aprendizado por reforço          │
└──────────┬──────────────────────────┘
           │
           ├──→ Ollama (GPU RTX 4070)
           │    └─ Llama 3.2, Mistral, etc
           │
           ├──→ APIs Externas
           │    ├─ DeepSeek (código)
           │    ├─ ChatGPT-5 (complexo)
           │    └─ Gemini (multimodal)
           │
           └──→ n8n (Automações)
                └─ 400+ integrações
```

## 📦 Pré-requisitos

Antes de instalar, verifique se você tem:

- ✅ **Ubuntu 24.04 LTS** (WSL2)
- ✅ **Node.js v22+** e npm
- ✅ **Docker** instalado e rodando
- ✅ **Ollama** instalado e rodando (porta 11434)
- ✅ **GPU NVIDIA RTX 4070** com drivers instalados
- ✅ **953GB** de espaço em disco disponível

## 🔧 Instalação

### Passo 1: Copiar arquivo JARVIS para o WSL

Certifique-se de que o arquivo `jarvis-rl-v4.1-final-100percent.tar.gz` está em `$HOME`:

```bash
# Verificar se o arquivo existe
ls -lh ~/jarvis-rl-v4.1-final-100percent.tar.gz
```

Se não estiver, copie do sandbox:

```bash
# Copiar do sandbox (ajuste o caminho conforme necessário)
cp /caminho/para/jarvis-rl-v4.1-final-100percent.tar.gz ~/
```

### Passo 2: Executar script de instalação

```bash
# Dar permissão de execução
chmod +x ~/install_jarvis_stack.sh

# Executar instalação
bash ~/install_jarvis_stack.sh
```

O script irá:
1. ✅ Verificar todos os pré-requisitos
2. ✅ Criar estrutura de diretórios
3. ✅ Instalar n8n via Docker
4. ✅ Extrair e instalar JARVIS-RL v4.1
5. ✅ Configurar variáveis de ambiente
6. ✅ Configurar integração JARVIS + n8n
7. ✅ Criar scripts de gerenciamento

### Passo 3: Configurar API Keys

Edite o arquivo de configuração:

```bash
nano ~/jarvis-stack/jarvis-rl/.env
```

Adicione suas chaves de API:

```bash
# APIs Externas
DEEPSEEK_API_KEY=sk-xxxxxxxxxxxxxxxxxxxxxxxx
OPENAI_API_KEY=sk-xxxxxxxxxxxxxxxxxxxxxxxx
GEMINI_API_KEY=AIzaSyxxxxxxxxxxxxxxxxxxxxxxxx
```

Salve com `Ctrl+O` e saia com `Ctrl+X`.

### Passo 4: Iniciar o Stack

```bash
cd ~/jarvis-stack
./start.sh
```

## 🎮 Gerenciamento

### Iniciar o Stack

```bash
cd ~/jarvis-stack
./start.sh
```

### Parar o Stack

```bash
cd ~/jarvis-stack
./stop.sh
```

### Verificar Status

```bash
cd ~/jarvis-stack
./status.sh
```

Saída esperada:

```
📊 Status do JARVIS Stack:

✅ n8n: RODANDO (http://localhost:5678)
✅ JARVIS-RL: RODANDO (http://localhost:3000)
✅ Ollama: RODANDO (http://localhost:11434)
✅ GPU: DISPONÍVEL
   12%, 2048 MiB, 12288 MiB
```

## 🌐 URLs de Acesso

Após iniciar o stack:

- **n8n**: http://localhost:5678
  - Interface de automação visual
  - Criar workflows e integrações

- **JARVIS-RL**: http://localhost:3000
  - API do JARVIS
  - Interface de gerenciamento

- **Ollama**: http://localhost:11434
  - API de LLMs locais
  - Gerenciamento de modelos

## 📚 Configuração Avançada

### Modelos Ollama Recomendados

```bash
# Instalar modelos locais
ollama pull llama3.2:latest      # Modelo geral (3B)
ollama pull codellama:latest     # Especializado em código
ollama pull mistral:latest       # Raciocínio avançado
```

### Configurar n8n

1. Acesse http://localhost:5678
2. Crie uma conta (primeira vez)
3. Configure credenciais para serviços externos
4. Importe workflows do JARVIS (se disponível)

### Integração JARVIS + n8n

O JARVIS pode chamar workflows do n8n via webhooks:

```javascript
// Exemplo de chamada de workflow
const response = await jarvis.callN8nWorkflow('process-data', {
  input: 'dados para processar'
});
```

## 🔍 Troubleshooting

### n8n não inicia

```bash
# Verificar logs do Docker
docker logs n8n

# Reiniciar container
docker restart n8n
```

### JARVIS não conecta ao Ollama

```bash
# Verificar se Ollama está rodando
curl http://localhost:11434/api/tags

# Reiniciar Ollama
systemctl restart ollama  # ou service ollama restart
```

### GPU não detectada

```bash
# Verificar drivers NVIDIA
nvidia-smi

# Verificar se Docker tem acesso à GPU
docker run --rm --gpus all nvidia/cuda:12.0-base nvidia-smi
```

### Erro de permissão

```bash
# Dar permissão aos scripts
chmod +x ~/jarvis-stack/*.sh

# Verificar propriedade dos arquivos
ls -la ~/jarvis-stack/
```

## 📊 Monitoramento

### Logs do JARVIS

```bash
# Ver logs em tempo real
tail -f ~/jarvis-stack/jarvis-rl/logs/jarvis.log
```

### Logs do n8n

```bash
# Ver logs do Docker
docker logs -f n8n
```

### Uso da GPU

```bash
# Monitorar GPU em tempo real
watch -n 1 nvidia-smi
```

## 🎯 Próximos Passos

1. **Configure suas API keys** no arquivo `.env`
2. **Teste o JARVIS** com tarefas simples
3. **Crie workflows no n8n** para automações
4. **Monitore o aprendizado** do JARVIS
5. **Ajuste configurações** conforme necessário

## 📖 Documentação Adicional

- [Documentação JARVIS-RL](~/jarvis-stack/jarvis-rl/docs/)
- [Documentação n8n](https://docs.n8n.io/)
- [Documentação Ollama](https://ollama.ai/docs)

## 🆘 Suporte

Se encontrar problemas:

1. Verifique os logs de cada componente
2. Consulte a seção de Troubleshooting
3. Verifique a documentação oficial
4. Entre em contato com o suporte

## 📝 Notas Importantes

- **Backup**: Faça backup regular de `~/jarvis-stack/jarvis-rl/memory/`
- **Segurança**: Nunca compartilhe suas API keys
- **Performance**: Monitore uso de GPU e memória
- **Atualizações**: Mantenha o stack atualizado

---

**Instalação criada por:** Manus AI  
**Data:** 14 de Dezembro de 2025  
**Versão:** 1.0
