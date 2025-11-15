#!/bin/bash
set -e

echo "============================================"
echo "  Corrigindo Docker (Snap -> APT)"
echo "============================================"
echo ""

# 1. Parar stack e sair do swarm
echo "1️⃣  Parando stack e saindo do swarm..."
docker stack rm aula10 2>/dev/null || true
sleep 5
docker swarm leave --force 2>/dev/null || true

# 2. Remover Docker Snap
echo ""
echo "2️⃣  Removendo Docker Snap..."
snap remove docker --purge

# 3. Limpar resíduos
echo ""
echo "3️⃣  Limpando resíduos..."
rm -rf /var/snap/docker
rm -rf ~/snap/docker

# 4. Instalar dependências
echo ""
echo "4️⃣  Instalando dependências..."
apt-get update
apt-get install -y ca-certificates curl gnupg lsb-release

# 5. Adicionar repositório oficial do Docker
echo ""
echo "5️⃣  Adicionando repositório Docker..."
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null

# 6. Instalar Docker
echo ""
echo "6️⃣  Instalando Docker via APT..."
apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# 7. Iniciar Docker
echo ""
echo "7️⃣  Iniciando Docker..."
systemctl start docker
systemctl enable docker

# 8. Verificar instalação
echo ""
echo "8️⃣  Verificando instalação..."
docker --version
docker info | grep "Docker Root Dir"

echo ""
echo "✅ Docker instalado com sucesso via APT!"
echo ""
echo "⚠️  IMPORTANTE: Execute este script em TODOS os nós (manager e workers)!"
echo ""
