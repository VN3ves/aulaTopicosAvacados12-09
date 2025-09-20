# 📋 Sistema de Gerenciamento de Clientes - Docker Compose

Este projeto consiste em uma aplicação web desenvolvida em PHP que utiliza MySQL como banco de dados, containerizada usando **Docker Compose** com **3 serviços separados**. A aplicação lista clientes cadastrados em uma tabela com design responsivo e linhas alternadas para melhor visualização.

## 🚀 Características

- **Backend**: PHP 8.1 com Apache (Container separado)
- **Banco de Dados**: MySQL 8.0 (Container separado)
- **Gerenciamento**: phpMyAdmin (Container separado)
- **Orquestração**: Docker Compose
- **Interface**: HTML/CSS responsivo com tabela estilizada
- **Dados**: 30 registros fictícios de clientes
- **Persistência**: Volume Docker para dados do MySQL
- **Rede**: Comunicação entre containers via rede Docker

## 📁 Estrutura do Projeto

```
jovanderPHP/
├── app/                    # Aplicação PHP
│   ├── index.php          # Página principal com listagem de clientes
│   └── config.php         # Configurações do banco de dados
├── database/              # Scripts SQL
│   └── init.sql           # Criação da tabela e inserção de dados
├── Dockerfile             # Container Apache + PHP
├── docker-compose.yml     # Orquestração dos 3 serviços
└── README.md             # Este arquivo
```

## 🐳 Serviços Docker

Este projeto utiliza **3 containers separados**:

### 1. 🌐 **Web (Apache + PHP)**
- **Imagem**: Customizada (baseada em php:8.1-apache)
- **Porta**: 80
- **Função**: Servir a aplicação PHP

### 2. 🗄️ **Database (MySQL)**
- **Imagem**: mysql:8.0
- **Porta**: 3306
- **Função**: Armazenar dados dos clientes
- **Volume**: mysql_data (persistência)

### 3. 🔧 **phpMyAdmin**
- **Imagem**: phpmyadmin/phpmyadmin
- **Porta**: 8080
- **Função**: Interface web para gerenciar MySQL

## 🛠️ Pré-requisitos

- Docker Desktop instalado
- Docker Compose instalado
- Portas 80, 3306 e 8080 livres no sistema

## 📋 Tabela de Clientes

A aplicação utiliza uma tabela MySQL com a seguinte estrutura:

```sql
CREATE TABLE Clientes (
    Id_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(255) NOT NULL,
    Endereco VARCHAR(255) NOT NULL,
    Cidade VARCHAR(100) NOT NULL,
    Telefone VARCHAR(20) NOT NULL
);
```

### Dados de Teste

A aplicação inclui 30 registros fictícios de clientes de diferentes cidades (São Paulo, Rio de Janeiro, Belo Horizonte) com dados realistas.

## 🚀 Como Executar

### Usando Docker Compose (3 Containers)

1. **Clone ou baixe o projeto:**
   ```bash
   git clone <seu-repositorio>
   cd jovanderPHP
   ```

2. **Execute todos os serviços:**
   ```bash
   docker-compose up -d
   ```

3. **Acesse os serviços:**
   - **Aplicação PHP**: http://localhost
   - **phpMyAdmin**: http://localhost:8080

### Comandos Úteis

- **Parar todos os serviços:**
  ```bash
  docker-compose down
  ```

- **Ver logs de todos os serviços:**
  ```bash
  docker-compose logs
  ```

- **Ver logs de um serviço específico:**
  ```bash
  docker-compose logs web
  docker-compose logs db
  docker-compose logs phpmyadmin
  ```

- **Reconstruir e executar:**
  ```bash
  docker-compose up -d --build
  ```

- **Ver status dos containers:**
  ```bash
  docker-compose ps
  ```

## 🔧 Configurações

### 🌐 Aplicação Web
- **URL**: http://localhost
- **Container**: web (jovanderphp-web-1)

### 🗄️ Banco de Dados MySQL
- **Host**: db (dentro da rede Docker)
- **Porta externa**: 3306
- **Database**: cliente_db
- **Usuário**: appuser
- **Senha**: apppass
- **Container**: db (jovanderphp-db-1)

### 🔧 phpMyAdmin
- **URL**: http://localhost:8080
- **Usuário**: appuser
- **Senha**: apppass
- **Container**: phpmyadmin (jovanderphp-phpmyadmin-1)

## 📊 Funcionalidades

- ✅ Listagem completa de todos os clientes
- ✅ Tabela com cores alternadas nas linhas
- ✅ Design responsivo para diferentes tamanhos de tela
- ✅ Contador total de clientes
- ✅ Interface moderna com hover effects
- ✅ Dados persistentes via volume Docker

## 🐳 Docker Hub

Este projeto está disponível no Docker Hub:
- **Repositório**: [Seu usuário]/php-mysql-cliente-app
- **URL**: https://hub.docker.com/r/[seu-usuario]/php-mysql-cliente-app

Para usar a imagem do Docker Hub:
```bash
docker pull [seu-usuario]/php-mysql-cliente-app
docker run -p 8080:80 [seu-usuario]/php-mysql-cliente-app
```

## 🛑 Como Parar

Para parar todos os containers:
```bash
docker-compose down
```

Para remover completamente (incluindo volumes):
```bash
docker-compose down -v
```

## 🔍 Solução de Problemas

### Problema: Portas em uso
**Solução**: Altere as portas no docker-compose.yml:
```yaml
ports:
  - "8081:80"  # Para aplicação web
  - "8081:80"  # Para phpMyAdmin
  - "3307:3306" # Para MySQL
```

### Problema: Erro de conexão com MySQL
**Solução**: Aguarde alguns segundos após iniciar o container. O MySQL pode demorar para inicializar completamente.

### Problema: Página não carrega
**Verificação**:
1. Confirme que os containers estão rodando: `docker-compose ps`
2. Verifique os logs: `docker-compose logs`
3. Teste a conectividade: `curl http://localhost`

## 📝 Logs

Para visualizar os logs da aplicação:
```bash
# Ver logs de todos os serviços
docker-compose logs

# Ver logs de um serviço específico
docker-compose logs web
docker-compose logs db
docker-compose logs phpmyadmin

# Ver logs em tempo real
docker-compose logs -f
```

## 🛠️ Desenvolvimento

Para fazer alterações na aplicação:

1. Modifique os arquivos na pasta `app/`
2. Reconstrua e execute:
   ```bash
   docker-compose up -d --build
   ```

## 📋 Requisitos Atendidos

### 🐳 **Containerização**
- ✅ **3 containers separados** (Apache+PHP, MySQL, phpMyAdmin)
- ✅ **Docker Compose** para orquestração
- ✅ **Volume Docker** para persistência dos dados MySQL
- ✅ **Rede Docker** para comunicação entre containers

### 🌐 **Aplicação Web**
- ✅ **Container Apache + PHP** separado
- ✅ **Aplicação PHP** ajustada para MySQL
- ✅ **Conexão via rede Docker** (host: db)

### 🗄️ **Banco de Dados**
- ✅ **Container MySQL** separado
- ✅ **Script init.sql** para criação automática
- ✅ **30 registros** fictícios inseridos automaticamente
- ✅ **Tabela Clientes** com campos especificados

### 🔧 **Gerenciamento**
- ✅ **Container phpMyAdmin** separado
- ✅ **Interface web** em http://localhost:8080
- ✅ **Acesso configurado** ao MySQL

### 📱 **Interface**
- ✅ **Aplicação acessível** em http://localhost
- ✅ **Listagem em tabela HTML** com cores alternadas
- ✅ **Design responsivo** e moderno

## 🤝 Contribuições

Sinta-se à vontade para contribuir com melhorias:
1. Fork o projeto
2. Crie uma branch para sua feature
3. Commit suas mudanças
4. Push para a branch
5. Abra um Pull Request


https://hub.docker.com/repository/docker/vn3ves/aulatopicosavacados12-09/general