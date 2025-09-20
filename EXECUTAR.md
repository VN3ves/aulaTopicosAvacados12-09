# 🚀 Instruções de Execução Rápida - Docker Compose

## ⚠️ Pré-requisitos IMPORTANTES

1. **Docker Desktop deve estar INSTALADO e RODANDO**
   - Baixe em: https://www.docker.com/products/docker-desktop
   - Certifique-se que está rodando (ícone na bandeja do sistema)

2. **Portas livres**: 80, 3306 e 8080 devem estar disponíveis

## 🐳 **3 Containers Separados**
- **web**: Apache + PHP (porta 80)
- **db**: MySQL (porta 3306)  
- **phpmyadmin**: phpMyAdmin (porta 8080)

## 🎯 Execução Passo a Passo

### 1. Verificar se Docker está rodando
```bash
docker --version
```
Se der erro, inicie o Docker Desktop.

### 2. Navegar para o diretório do projeto
```bash
cd C:\Users\VITOR\Desktop\jovanderPHP
```

### 3. Executar todos os 3 serviços
```bash
docker-compose up -d
```

### 4. Acessar os serviços
- **Aplicação PHP**: **http://localhost**
- **phpMyAdmin**: **http://localhost:8080**

## 🛑 Para parar
```bash
docker-compose down
```

## 🔧 Solução de Problemas

### "Docker não encontrado"
- Instale e inicie o Docker Desktop

### "Portas em uso"
- Altere as portas no docker-compose.yml
- Exemplo: `"8081:80"` para web, `"8082:80"` para phpmyadmin

### "Erro de build"
- Execute: `docker system prune -a`
- Tente novamente: `docker-compose up -d --build`

## 📱 O que você verá

### 🌐 **Aplicação PHP** (http://localhost)
- Página web com listagem de 30 clientes
- Tabela com cores alternadas
- Design responsivo e moderno

### 🔧 **phpMyAdmin** (http://localhost:8080)
- Interface para gerenciar MySQL
- Usuário: `appuser` / Senha: `apppass`
- Visualizar tabela Clientes e dados
