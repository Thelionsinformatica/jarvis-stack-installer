#!/bin/bash
# ============================================================================
# JARVIS-RL v4.1 + n8n + Ollama - Instalação Completa
# Stack de IA Autônoma com GPU RTX 4070
# ============================================================================

set -e  # Exit on error

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║   JARVIS-RL v4.1 + n8n + Ollama - Instalação Completa         ║"
echo "║   Stack de IA Autônoma com GPU RTX 4070                        ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Diretório de instalação
INSTALL_DIR="$HOME/jarvis-stack"
JARVIS_DIR="$INSTALL_DIR/jarvis-rl"
N8N_DIR="$INSTALL_DIR/n8n-data"

echo -e "${BLUE}📁 Diretório de instalação: $INSTALL_DIR${NC}"
echo ""

# ============================================================================
# FASE 1: Verificar Pré-requisitos
# ============================================================================
echo -e "${YELLOW}[FASE 1/7] Verificando pré-requisitos...${NC}"

# Verificar Node.js
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo -e "${GREEN}✅ Node.js instalado: $NODE_VERSION${NC}"
else
    echo -e "${RED}❌ Node.js não encontrado!${NC}"
    exit 1
fi

# Verificar npm
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm --version)
    echo -e "${GREEN}✅ npm instalado: $NPM_VERSION${NC}"
else
    echo -e "${RED}❌ npm não encontrado!${NC}"
    exit 1
fi

# Verificar Docker
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker --version)
    echo -e "${GREEN}✅ Docker instalado: $DOCKER_VERSION${NC}"
else
    echo -e "${RED}❌ Docker não encontrado!${NC}"
    exit 1
fi

# Verificar Ollama
if curl -s http://localhost:11434/api/tags &> /dev/null; then
    echo -e "${GREEN}✅ Ollama rodando na porta 11434${NC}"
else
    echo -e "${YELLOW}⚠️  Ollama não está respondendo${NC}"
fi

# Verificar GPU
if command -v nvidia-smi &> /dev/null; then
    GPU_INFO=$(nvidia-smi --query-gpu=name --format=csv,noheader | head -1)
    echo -e "${GREEN}✅ GPU detectada: $GPU_INFO${NC}"
else
    echo -e "${YELLOW}⚠️  nvidia-smi não encontrado${NC}"
fi

echo ""

# ============================================================================
# FASE 2: Criar estrutura de diretórios
# ============================================================================
echo -e "${YELLOW}[FASE 2/7] Criando estrutura de diretórios...${NC}"

mkdir -p "$INSTALL_DIR"
mkdir -p "$JARVIS_DIR"
mkdir -p "$N8N_DIR"

echo -e "${GREEN}✅ Diretórios criados${NC}"
echo ""

# ============================================================================
# FASE 3: Instalar n8n com Docker
# ============================================================================
echo -e "${YELLOW}[FASE 3/7] Instalando n8n...${NC}"

# Parar container existente se houver
docker stop n8n 2>/dev/null || true
docker rm n8n 2>/dev/null || true

# Criar container n8n
echo "🐳 Criando container n8n..."
docker run -d \
  --name n8n \
  --restart unless-stopped \
  -p 5678:5678 \
  -e N8N_HOST="0.0.0.0" \
  -e N8N_PORT="5678" \
  -e N8N_PROTOCOL="http" \
  -e WEBHOOK_URL="http://localhost:5678/" \
  -e GENERIC_TIMEZONE="America/Sao_Paulo" \
  -v "$N8N_DIR:/home/node/.n8n" \
  n8nio/n8n:latest

# Aguardar n8n iniciar
echo "⏳ Aguardando n8n iniciar..."
sleep 10

if curl -s http://localhost:5678 &> /dev/null; then
    echo -e "${GREEN}✅ n8n instalado e rodando em http://localhost:5678${NC}"
else
    echo -e "${RED}❌ Erro ao iniciar n8n${NC}"
    exit 1
fi

echo ""

# ============================================================================
# FASE 4: Extrair e instalar JARVIS-RL v4.1
# ============================================================================
echo -e "${YELLOW}[FASE 4/7] Instalando JARVIS-RL v4.1...${NC}"

# Verificar se o arquivo tar.gz existe
JARVIS_PACKAGE="$HOME/jarvis-rl-v4.1-final-100percent.tar.gz"

if [ ! -f "$JARVIS_PACKAGE" ]; then
    echo -e "${RED}❌ Pacote JARVIS não encontrado: $JARVIS_PACKAGE${NC}"
    echo "   Copie o arquivo para $HOME primeiro!"
    exit 1
fi

# Extrair
echo "📦 Extraindo JARVIS-RL v4.1..."
cd "$INSTALL_DIR"
tar -xzf "$JARVIS_PACKAGE"

# Verificar se foi extraído
if [ ! -d "$JARVIS_DIR" ]; then
    echo -e "${RED}❌ Erro ao extrair JARVIS${NC}"
    exit 1
fi

echo -e "${GREEN}✅ JARVIS-RL v4.1 extraído${NC}"

# Instalar dependências
echo "📦 Instalando dependências Node.js..."
cd "$JARVIS_DIR"
npm install --production

echo -e "${GREEN}✅ Dependências instaladas${NC}"
echo ""

# ============================================================================
# FASE 5: Configurar variáveis de ambiente
# ============================================================================
echo -e "${YELLOW}[FASE 5/7] Configurando variáveis de ambiente...${NC}"

# Criar arquivo .env
cat > "$JARVIS_DIR/.env" << 'EOF'
# ============================================================================
# JARVIS-RL v4.1 - Configuração de Ambiente
# ============================================================================

# Ollama (Local)
OLLAMA_BASE_URL=http://localhost:11434
OLLAMA_MODEL=llama3.2:latest

# APIs Externas (Adicione suas chaves)
DEEPSEEK_API_KEY=your_deepseek_key_here
OPENAI_API_KEY=your_openai_key_here
GEMINI_API_KEY=your_gemini_key_here

# n8n Integration
N8N_BASE_URL=http://localhost:5678
N8N_API_KEY=

# JARVIS Configuration
JARVIS_PORT=3000
JARVIS_MODE=hybrid
JARVIS_MEMORY_PATH=./memory
JARVIS_LOG_LEVEL=info

# GPU Configuration
CUDA_VISIBLE_DEVICES=0
TF_FORCE_GPU_ALLOW_GROWTH=true

# Sistema
NODE_ENV=production
TZ=America/Sao_Paulo
EOF

echo -e "${GREEN}✅ Arquivo .env criado${NC}"
echo -e "${YELLOW}⚠️  IMPORTANTE: Edite $JARVIS_DIR/.env e adicione suas API keys!${NC}"
echo ""

# ============================================================================
# FASE 6: Configurar integração JARVIS + n8n
# ============================================================================
echo -e "${YELLOW}[FASE 6/7] Configurando integração JARVIS + n8n...${NC}"

# Criar arquivo de configuração de integração
cat > "$JARVIS_DIR/config/n8n-integration.json" << 'EOF'
{
  "n8n": {
    "enabled": true,
    "baseUrl": "http://localhost:5678",
    "webhooks": {
      "jarvis_task": "/webhook/jarvis-task",
      "jarvis_result": "/webhook/jarvis-result"
    }
  },
  "workflows": {
    "autoTrigger": true,
    "defaultTimeout": 300000
  }
}
EOF

echo -e "${GREEN}✅ Integração JARVIS + n8n configurada${NC}"
echo ""

# ============================================================================
# FASE 7: Criar scripts de inicialização
# ============================================================================
echo -e "${YELLOW}[FASE 7/7] Criando scripts de gerenciamento...${NC}"

# Script de start
cat > "$INSTALL_DIR/start.sh" << 'EOF'
#!/bin/bash
echo "🚀 Iniciando JARVIS Stack..."

# Iniciar n8n
docker start n8n
echo "✅ n8n iniciado"

# Iniciar JARVIS
cd ~/jarvis-stack/jarvis-rl
npm start &
echo "✅ JARVIS-RL iniciado"

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║   JARVIS Stack Iniciado!                                       ║"
echo "║   - n8n: http://localhost:5678                                 ║"
echo "║   - JARVIS: http://localhost:3000                              ║"
echo "╚════════════════════════════════════════════════════════════════╝"
EOF

# Script de stop
cat > "$INSTALL_DIR/stop.sh" << 'EOF'
#!/bin/bash
echo "🛑 Parando JARVIS Stack..."

# Parar JARVIS
pkill -f "node.*jarvis"
echo "✅ JARVIS-RL parado"

# Parar n8n
docker stop n8n
echo "✅ n8n parado"

echo "Stack parada com sucesso!"
EOF

# Script de status
cat > "$INSTALL_DIR/status.sh" << 'EOF'
#!/bin/bash
echo "📊 Status do JARVIS Stack:"
echo ""

# n8n
if docker ps | grep -q n8n; then
    echo "✅ n8n: RODANDO (http://localhost:5678)"
else
    echo "❌ n8n: PARADO"
fi

# JARVIS
if pgrep -f "node.*jarvis" > /dev/null; then
    echo "✅ JARVIS-RL: RODANDO (http://localhost:3000)"
else
    echo "❌ JARVIS-RL: PARADO"
fi

# Ollama
if curl -s http://localhost:11434/api/tags &> /dev/null; then
    echo "✅ Ollama: RODANDO (http://localhost:11434)"
else
    echo "❌ Ollama: PARADO"
fi

# GPU
if nvidia-smi &> /dev/null; then
    echo "✅ GPU: DISPONÍVEL"
    nvidia-smi --query-gpu=utilization.gpu,memory.used,memory.total --format=csv,noheader
else
    echo "❌ GPU: NÃO DETECTADA"
fi
EOF

# Tornar scripts executáveis
chmod +x "$INSTALL_DIR/start.sh"
chmod +x "$INSTALL_DIR/stop.sh"
chmod +x "$INSTALL_DIR/status.sh"

echo -e "${GREEN}✅ Scripts de gerenciamento criados${NC}"
echo ""

# ============================================================================
# INSTALAÇÃO CONCLUÍDA
# ============================================================================
echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║   ✅ INSTALAÇÃO CONCLUÍDA COM SUCESSO!                         ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo -e "${GREEN}📁 Localização: $INSTALL_DIR${NC}"
echo ""
echo -e "${YELLOW}⚠️  PRÓXIMOS PASSOS:${NC}"
echo ""
echo "1. Edite o arquivo de configuração:"
echo "   nano $JARVIS_DIR/.env"
echo ""
echo "2. Adicione suas API keys:"
echo "   - DEEPSEEK_API_KEY"
echo "   - OPENAI_API_KEY"
echo "   - GEMINI_API_KEY"
echo ""
echo "3. Inicie o stack:"
echo "   cd $INSTALL_DIR"
echo "   ./start.sh"
echo ""
echo "4. Verifique o status:"
echo "   ./status.sh"
echo ""
echo -e "${BLUE}🌐 URLs de Acesso:${NC}"
echo "   - n8n: http://localhost:5678"
echo "   - JARVIS: http://localhost:3000"
echo "   - Ollama: http://localhost:11434"
echo ""
echo -e "${GREEN}🎉 Boa sorte com seu JARVIS Stack!${NC}"
echo ""
