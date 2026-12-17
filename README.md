# 🚩 FIAP ToggleMaster - Tech Challenge Fase 1

## 📖 Sobre o projeto

O **ToggleMaster** é uma plataforma de **Feature Flags** (*Feature Toggles*) criada para a **DevOps Solutions Inc.**, que permite às equipes de desenvolvimento **liberar novas funcionalidades de forma controlada** e **ativá-las ou desativá-las rapidamente em produção, sem um novo deploy**.

O projeto será construído em 4 fases, partindo de um **MVP monolítico** até chegar a um sistema distribuído, resiliente e automatizado na nuvem. Esta é a **Fase 1** do Tech Challenge (FIAP – Pós-graduação em DevOps), cujo objetivo é:

1. Executar e entender a aplicação monolítica localmente;
2. Analisar a arquitetura da aplicação (monólito e 12-Factor App);
3. Projetar a arquitetura na AWS e estimar seu custo;
4. Publicar a aplicação na AWS (EC2 + RDS), com provisionamento manual pelo console.

![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazonwebservices&logoColor=white)
![EC2](https://img.shields.io/badge/EC2-FF9900?style=for-the-badge&logo=amazonec2&logoColor=white)
![RDS](https://img.shields.io/badge/RDS_PostgreSQL-527FFF?style=for-the-badge&logo=amazonrds&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-000000?style=for-the-badge&logo=flask&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![Gunicorn](https://img.shields.io/badge/Gunicorn-499848?style=for-the-badge&logo=gunicorn&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Postman](https://img.shields.io/badge/Postman-FF6C37?style=for-the-badge&logo=postman&logoColor=white)

🔗 **Repositório:** https://github.com/myxenje/fiap-tech-challenge-togglemaster-fase1

---

## 👥 Integrantes do grupo

| Nome |
|---|
| Michel Douglas Cardoso |
| Murilo Ferreira da Silva Pizzigueiro |
| Patrick Tavares dos Santos |
| João Wellington Dorigon |

---

## ✅ Status dos requisitos da Fase 1

| Requisito | Status |
|---|---|
| Executar a aplicação monolítica localmente | ✅ Concluído |
| Análise do monólito (vantagens e desvantagens para um MVP) | ✅ Concluído |
| Análise dos 12 Fatores (12-Factor App) | ✅ Concluído |
| Diagrama de arquitetura AWS (VPC, EC2, RDS, Security Groups) | ✅ Concluído |
| Estimativa de custo mensal (AWS Pricing Calculator) | ✅ Concluído |
| Provisionar a infraestrutura manualmente no console da AWS | ✅ Concluído |
| Conectar na EC2 via SSH e instalar dependências e código | ✅ Concluído |
| Configurar a aplicação para usar o RDS (variáveis de ambiente) | ✅ Concluído |
| Validar o acesso público à aplicação pelo IP/DNS da EC2 | ✅ Concluído |
| Vídeo de demonstração (até 15 min) | 🚧 Pendente |

---

## 📋 Visão geral

| Item | Detalhe |
|---|---|
| **Aplicação** | API REST para criar, consultar e atualizar *feature flags* |
| **Linguagem / framework** | Python 3.9 + Flask 2.3.3 |
| **Servidor de aplicação** | Gunicorn 21.2.0 (2 *workers*) |
| **Banco de dados** | PostgreSQL (container `postgres:13` localmente; **Amazon RDS** na AWS) |
| **Driver** | `psycopg2-binary` 2.9.9 |
| **Configuração** | Variáveis de ambiente (`DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`) |
| **Ambiente local** | Docker + Docker Compose |
| **Porta da aplicação** | `5000` |
| **Região AWS** | `us-east-1` (N. Virginia) |

---

## 📁 Estrutura do projeto

```text
toggle-master-monolith/
├── app.py                 # API Flask (todas as rotas e acesso ao banco)
├── Dockerfile             # Imagem da aplicação
├── docker-compose.yaml    # Ambiente local (app + PostgreSQL)
├── entrypoint.sh          # Aguarda o banco, cria a tabela e inicia o Gunicorn
├── requirements.txt       # Dependências Python
├── .env                   # Credenciais locais (NÃO versionado)
├── .env.example           # Modelo das variáveis de ambiente
├── .gitignore             # Ignora o .env
├── correcoes              # Lista das correções feitas no código original
├── README.md
└── docs/
    └── images/
        ├── arq-fiap-tooglemaster-fase1.drawio   # Diagrama editável (draw.io)
        ├── arq-fiap-tooglemaster-fase1.png      # Diagrama exportado
        ├── test-get-1.png                       # Evidência: GET /flags/{name}
        ├── test-get-2.png                       # Evidência: GET /flags
        ├── test-post.png                        # Evidência: POST /flags
        ├── test-put.png                         # Evidência: PUT /flags/{name}
        ├── evidencia-infra-vpc-aws.png                  # Infra: VPC togglemaster-vpc
        ├── evidencia-infra-vpc-subnets-aws.png          # Infra: sub-redes pública e privadas
        ├── evidencia-infra-vpc-routetables.png          # Infra: tabelas de rota
        ├── evidencia-infra-vpc-igw.png                  # Infra: Internet Gateway
        ├── evidencia-infra-vpc-sg.png                   # Infra: Security Groups ec2-sg e rds-sg
        ├── evidencia-infra-rds-subnetgroup.png          # Infra: DB Subnet Group
        ├── evidencia-infra-rds-database.png             # Infra: RDS togglemaster-db
        ├── evidencia-infra-ec2-keypairs.png             # Infra: key pair togglemaster-key
        ├── evidencia-infra-ec2.png                      # Infra: EC2 togglemaster-ec2
        ├── evidencia-deploy-ssh-ec2.png                 # Deploy: acesso SSH à EC2
        ├── evidencia-deploy-dependencias-codigo-01.png  # Deploy: comandos de instalação
        ├── evidencia-deploy-dependencias-codigo-02.png  # Deploy: resultado da instalação/clone
        ├── evidencia-deploy-variaveisambiente.png       # Deploy: /etc/togglemaster/.env
        ├── evidencia-deploy-conexao-ec2-rds.png         # Deploy: pg_isready EC2 → RDS
        ├── evidencia-deploy-rds-tabelaflags.png         # Deploy: flask init-db no RDS
        ├── evidencia-deploy-service-80.png              # Deploy: serviço systemd na porta 80
        ├── evidencia-deploy-validacao-pclocal.png       # Deploy: curl pelo IP público
        └── evidencia-deploy-validacao-ec2.png           # Deploy: select na tabela flags (RDS)
```

---

## 🔌 Endpoints da API

| Método | Rota | Descrição | Respostas |
|---|---|---|---|
| `GET` | `/health` | Verifica se a API está no ar | `200` |
| `POST` | `/flags` | Cria uma flag (`name` obrigatório, `is_enabled` opcional, padrão `false`) | `201`, `400`, `409` (já existe), `500` |
| `GET` | `/flags` | Lista todas as flags, ordenadas por nome | `200`, `500` |
| `GET` | `/flags/{name}` | Consulta o status de uma flag | `200`, `404`, `500` |
| `PUT` | `/flags/{name}` | Ativa/desativa uma flag (`is_enabled` booleano obrigatório) | `200`, `400`, `404`, `500` |

**Tabela `flags`** (criada automaticamente pelo comando `flask init-db`):

| Coluna | Tipo | Observação |
|---|---|---|
| `id` | `SERIAL` | Chave primária |
| `name` | `VARCHAR(100)` | Único e obrigatório |
| `is_enabled` | `BOOLEAN` | Obrigatório, padrão `false` |
| `created_at` | `TIMESTAMP WITH TIME ZONE` | Padrão `CURRENT_TIMESTAMP` |

---

## 💻 Executando localmente

**Requisitos:** [Docker](https://www.docker.com/products/docker-desktop/) e Docker Compose.

```bash
# 1. Clonar o repositório
git clone https://github.com/myxenje/fiap-tech-challenge-togglemaster-fase1.git
cd fiap-tech-challenge-togglemaster-fase1

# 2. Criar o arquivo de variáveis de ambiente
cp .env.example .env          # Windows: copy .env.example .env
# edite o .env com os valores desejados (veja a tabela abaixo)

# 3. Construir e subir os contêineres
docker compose up --build
```

A API ficará disponível em **http://localhost:5000**.

### Variáveis de ambiente (`.env`)

| Variável | Descrição | Exemplo (local) |
|---|---|---|
| `DB_HOST` | Host do banco (nome do serviço no Compose) | `db` |
| `DB_PORT` | Porta do PostgreSQL | `5432` |
| `DB_NAME` | Nome do banco | `togglemaster` |
| `DB_USER` | Usuário do banco | `togglemaster_user` |
| `DB_PASSWORD` | Senha do banco | *(defina a sua)* |

> 🔒 O `.env` está no `.gitignore` e **nunca deve ser versionado**. O `.env.example` traz apenas valores fictícios.

### Testando com `curl`

```bash
# Health check
curl http://localhost:5000/health

# Criar uma flag
curl -X POST http://localhost:5000/flags \
  -H "Content-Type: application/json" \
  -d '{"name": "teste1", "is_enabled": true}'

# Listar todas
curl http://localhost:5000/flags

# Consultar uma flag
curl http://localhost:5000/flags/teste1

# Desativar uma flag
curl -X PUT http://localhost:5000/flags/teste1 \
  -H "Content-Type: application/json" \
  -d '{"is_enabled": false}'
```

---

## 📸 Evidências – aplicação rodando localmente (Postman)

### `POST /flags` – criação de flag
Retorno `201 Created` com a mensagem de sucesso.

![POST /flags](docs/images/test-post.png)

### `GET /flags/teste1` – consulta de uma flag
Retorno `200 OK` com o nome e o status da flag.

![GET /flags/teste1](docs/images/test-get-1.png)

### `PUT /flags/teste` – atualização de flag
Retorno `200 OK`, desativando a flag (`is_enabled: false`).

![PUT /flags/teste](docs/images/test-put.png)

### `GET /flags` – listagem
Retorno `200 OK` com as flags cadastradas e seus respectivos status.

![GET /flags](docs/images/test-get-2.png)

---

## 🔧 Correções feitas no código original

Para a aplicação funcionar localmente, foram feitos os ajustes abaixo (detalhados também no arquivo [`correcoes`](correcoes)).

| Arquivo | Alteração |
|---|---|
| `requirements.txt` | Flask `2.2.2` → `2.3.3` (compatível com o Werkzeug `2.3.8`); `psycopg2-binary` `2.9.5` → `2.9.9`; `gunicorn` `20.1.0` → `21.2.0` |
| `Dockerfile` | `ENV VAR=valor` no lugar da sintaxe antiga `ENV VAR valor` |
| `Dockerfile` | `apt-get install` movido para antes do `pip install`, com `--no-install-recommends` e limpeza do cache (`rm -rf /var/lib/apt/lists/*`) |
| `Dockerfile` | `entrypoint.sh` copiado para `/usr/local/bin/`, fora da pasta coberta pelo volume `.:/app` |
| `Dockerfile` | `ENTRYPOINT` aponta para o novo caminho e o `CMD` foi removido, pois o entrypoint inicia o Gunicorn |
| `entrypoint.sh` | `${VAR:-}` nas checagens de variáveis, para o `set -u` não abortar antes da mensagem de erro |
| `entrypoint.sh` | `pg_isready` passou a testar também o banco (`-d "$DB_NAME"`) |
| `entrypoint.sh` | `export FLASK_APP=app.py` antes do `flask init-db` |
| `entrypoint.sh` | Removidos o `\|\| true` e o `command -v flask`, para que erros de inicialização apareçam |
| `entrypoint.sh` | Suporte a `CMD` (`exec "$@"`), com Gunicorn como padrão e `--workers 2` |
| `docker-compose.yaml` | `environment` do app trocado por `env_file: - .env` |
| `docker-compose.yaml` | No serviço `db`, valores fixos substituídos por variáveis do `.env` (inclusive no `healthcheck`) |
| **Novos arquivos** | `.env` (credenciais locais), `.gitignore` (contendo `.env`) e `.env.example` (modelo com valores fictícios) |

---

## 🧱 Análise: por que a aplicação é um monólito?

Analisando o código, a aplicação é considerada **monolítica** porque:

- **Uma única unidade de deploy:** toda a aplicação está em um único arquivo (`app.py`), empacotado em uma única imagem e executado como um único processo (Gunicorn).
- **Todas as responsabilidades juntas:** rotas HTTP, regras de negócio, validação de entrada, acesso ao banco de dados e comandos administrativos (`init-db`) convivem no mesmo código.
- **Um único banco de dados:** todas as funcionalidades compartilham a mesma conexão/tabela PostgreSQL.
- **Acoplamento forte:** não há separação em serviços independentes. Qualquer mudança exige novo build e deploy de **toda** a aplicação, e uma falha pode derrubar tudo.
- **Escala em bloco:** não é possível escalar apenas uma funcionalidade (por exemplo, só a consulta de flags), é preciso replicar a aplicação inteira.

### ⚖️ Vantagens e desvantagens para um MVP

| ✅ Vantagens | ⚠️ Desvantagens |
|---|---|
| **Simplicidade:** um só código, uma só imagem, um só deploy | **Escalabilidade limitada:** escala-se a aplicação inteira, mesmo que só uma parte precise |
| **Desenvolvimento rápido:** ideal para validar a ideia com poucos recursos | **Acoplamento:** mudanças em uma parte podem afetar o restante |
| **Fácil de testar e depurar localmente** (um único `docker compose up`) | **Ponto único de falha:** se a aplicação cair, todas as funcionalidades ficam fora do ar |
| **Menor custo operacional:** menos componentes para provisionar e monitorar | **Deploy "tudo ou nada":** qualquer ajuste exige publicar a aplicação completa |
| **Sem latência de rede entre serviços** nem complexidade de comunicação distribuída | **Crescimento do código:** com o tempo, o monólito tende a ficar difícil de manter e a travar a evolução de times independentes |
| **Consistência simples:** um só banco, sem transações distribuídas | **Tecnologia única:** toda a aplicação fica presa à mesma linguagem e frameworks |

**Conclusão:** para um **MVP**, o monólito é uma escolha adequada, pois entrega valor rápido, com baixo custo e baixa complexidade. As desvantagens passam a pesar à medida que o produto cresce, o que justifica a evolução para uma arquitetura distribuída nas próximas fases do projeto.

---

## 🧩 Análise: 12-Factor App

| # | Fator | Situação | Observação |
|---|---|---|---|
| I | **Codebase** | ✅ Atende | Um único repositório Git para a aplicação |
| II | **Dependências** | ✅ Atende | Declaradas e fixadas em `requirements.txt`; isoladas pelo Docker |
| III | **Configuração** | ✅ Atende | Credenciais do banco vêm de variáveis de ambiente (`DB_*`), sem segredos no código; `.env` fora do Git |
| IV | **Serviços de apoio** | ✅ Atende | O PostgreSQL é um recurso anexado, trocável apenas mudando `DB_HOST` (container local → RDS) |
| V | **Build, release, run** | ⚠️ Parcial | O build é separado da execução (Dockerfile), mas não há pipeline de CI/CD nem versionamento de *releases* |
| VI | **Processos** | ✅ Atende | A API é *stateless*; todo o estado fica no banco de dados |
| VII | **Vínculo de porta** | ✅ Atende | A aplicação exporta o serviço pela porta `5000` por meio do Gunicorn |
| VIII | **Concorrência** | ⚠️ Parcial | Há 2 *workers* fixos no Gunicorn, mas sem escalonamento horizontal automático |
| IX | **Descartabilidade** | ⚠️ Parcial | Inicia rápido e o entrypoint usa `exec` (o Gunicorn recebe os sinais de parada), mas não há *graceful shutdown* configurado nem *health check* do banco |
| X | **Paridade dev/prod** | ⚠️ Parcial | Mesma imagem e mesmo tipo de banco, mas o ambiente local usa PostgreSQL em container e um volume `.:/app`, diferentes do RDS na AWS |
| XI | **Logs** | ⚠️ Parcial | A aplicação usa `print` e não tem logs estruturados (JSON) nem agregação centralizada |
| XII | **Processos administrativos** | ✅ Atende | A criação da tabela é um comando avulso (`flask init-db`), reutilizável em qualquer ambiente |

---

## 🏗 Arquitetura na AWS

![Arquitetura AWS – ToggleMaster Fase 1](docs/images/arq-fiap-tooglemaster-fase01.png)

O diagrama editável está em [`docs/images/arq-fiap-tooglemaster-fase1.drawio`](docs/images/arq-fiap-tooglemaster-fase01.drawio) e pode ser aberto em [app.diagrams.net](https://app.diagrams.net).

### 🌐 Rede (VPC)

| Recurso | Detalhe |
|---|---|
| **Região** | `us-east-1` (N. Virginia) |
| **VPC** | `10.0.0.0/16` |
| **Availability Zones** | `us-east-1a` e `us-east-1b` |
| **Sub-rede pública (AZ 1a)** | `10.0.1.0/24`, onde roda a **EC2** com a aplicação |
| **Sub-rede privada (AZ 1a)** | `10.0.2.0/24`, onde roda o **RDS PostgreSQL** (primário) |
| **Sub-rede privada (AZ 1b)** | `10.0.3.0/24` (necessária para o *DB Subnet Group* do RDS, que exige 2 AZs) |
| **Internet Gateway** | Dá acesso à internet para a sub-rede pública |
| **DB Subnet Group do RDS** | `10.0.2.0/24` e `10.0.3.0/24` |

### 🗺 Tabelas de rota

| Tabela | Rotas |
|---|---|
| **Pública** | `10.0.0.0/16` → local · `0.0.0.0/0` → Internet Gateway |
| **Privadas** | `10.0.0.0/16` → local (**sem acesso à internet**) |

### 🔒 Security Groups

**`ec2-sg`** (instância EC2 da aplicação)

| Direção | Protocolo / Porta | Origem / Destino |
|---|---|---|
| Entrada | HTTP · TCP `80` | `0.0.0.0/0` |
| Entrada | HTTPS · TCP `443` | `0.0.0.0/0` |
| Entrada | SSH · TCP `22` | `203.0.113.10/32` (IP autorizado) |
| Saída | Todo o tráfego | `0.0.0.0/0` |

**`rds-sg`** (banco de dados)

| Direção | Protocolo / Porta | Origem / Destino |
|---|---|---|
| Entrada | PostgreSQL · TCP `5432` | Security Group `ec2-sg` (somente a EC2) |
| Saída | Todo o tráfego | `0.0.0.0/0` |

> O banco fica em sub-rede **privada**, sem IP público, e só aceita conexões vindas da EC2. Apenas a EC2 fica exposta à internet.

### 🔄 Fluxo de uma requisição

1. O cliente acessa o IP/DNS público da **EC2** (HTTP/HTTPS) pelo **Internet Gateway**.
2. A aplicação Flask/Gunicorn, na sub-rede pública, recebe a requisição.
3. A aplicação consulta ou grava no **RDS PostgreSQL** (porta `5432`) na sub-rede privada, usando credenciais vindas de variáveis de ambiente.
4. O administrador acessa a EC2 via **SSH**, a partir do IP autorizado.

### 🚀 Melhorias sugeridas para a arquitetura

| Melhoria | Benefícios |
|---|---|
| **EC2 em 2 AZs** com **Auto Scaling Group** (mín. 2, desejado 2, máx. 4) atrás de um **Application Load Balancer** | Alta disponibilidade, elasticidade e escalabilidade |
| **RDS PostgreSQL com Read Replica em outra AZ** ou **cluster Multi-AZ** | Alta disponibilidade, *failover* automático e escalabilidade de leitura |
| **Credenciais no Secrets Manager** ou **SSM Parameter Store** | Rotação automática da senha e acesso controlado por IAM role |
| **Remover o SSH e usar AWS Systems Manager Session Manager** | Sem porta 22 exposta, acesso por IAM e sessões auditadas |
| **Observabilidade com CloudWatch** | Logs centralizados e alarmes de CPU, conexões do RDS e falha no /health |
---

## 💰 Estimativa de custo mensal

> Preenchido com os valores gerados no [AWS Pricing Calculator](https://calculator.aws/).

| Serviço | Configuração a estimar | Custo mensal (USD) |
|---|---|---|
| **EC2** | Tipo da instância: `t3.micro` · SO: `Linux` · 730 h/mês · EBS: `8` GB | `8,23` |
| **RDS PostgreSQL** | Classe: `db.t3.micro` · Single-AZ · Armazenamento: `20` GB | `15,44` |
| **IP público (IPv4)** | 1 endereço público | `3,65` |
| **Transferência de dados** | Saída para a internet: `1` GB/mês | `Incluso no EC2` |
| **Total estimado** | | **`27,32`** |

🔗 Link da estimativa: `https://calculator.aws/#/estimate?id=97a3cfa63a998fd6282c12b87dd72fa43cece9c3`

---

## ☁️ Deploy na AWS

Infraestrutura provisionada manualmente pelo console da AWS, região `us-east-1`, seguindo a arquitetura descrita acima.

### 1. Acesso à EC2 via SSH

```bash
ssh -i togglemaster-key.pem ec2-user@<IP_PUBLICO_EC2>
```

### 2. Instalação das dependências e do código

```bash
sudo dnf update -y
sudo dnf install -y git python3 python3-pip postgresql15
sudo git clone https://github.com/myxenje/fiap-tech-challenge-togglemaster-fase1.git /opt/togglemaster
sudo chown -R ec2-user:ec2-user /opt/togglemaster
cd /opt/togglemaster
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### 3. Variáveis de ambiente (credenciais do RDS)

As credenciais ficam em `/etc/togglemaster/.env`, fora do repositório e com permissão `600` (somente o root lê).

```bash
sudo mkdir -p /etc/togglemaster
sudo tee /etc/togglemaster/.env >/dev/null <<'EOF'
DB_HOST=<endpoint-do-rds>.us-east-1.rds.amazonaws.com
DB_PORT=5432
DB_NAME=togglemaster
DB_USER=toggle_user
DB_PASSWORD=<senha>
EOF
sudo chmod 600 /etc/togglemaster/.env
```

### 4. Teste de conexão EC2 → RDS

```bash
pg_isready -h <endpoint-do-rds>.us-east-1.rds.amazonaws.com -p 5432 -d togglemaster
# <endpoint>:5432 - accepting connections
```

### 5. Criação da tabela `flags` no RDS

```bash
cd /opt/togglemaster && source venv/bin/activate
set -a; source <(sudo cat /etc/togglemaster/.env); set +a
FLASK_APP=app.py flask init-db
# Tabela 'flags' inicializada com sucesso.
```

### 6. Aplicação como serviço (systemd, porta 80)

O Gunicorn roda como serviço, sobe junto com a instância e reinicia em caso de falha. As variáveis são lidas do `.env` pelo `EnvironmentFile`, e a capability `CAP_NET_BIND_SERVICE` permite usar a porta 80 sem rodar como root.

```bash
sudo tee /etc/systemd/system/togglemaster.service >/dev/null <<'EOF'
[Unit]
Description=ToggleMaster (Gunicorn)
After=network-online.target
Wants=network-online.target

[Service]
User=ec2-user
WorkingDirectory=/opt/togglemaster
EnvironmentFile=/etc/togglemaster/.env
ExecStart=/opt/togglemaster/venv/bin/gunicorn --workers 2 --bind 0.0.0.0:80 --access-logfile - app:app
AmbientCapabilities=CAP_NET_BIND_SERVICE
CapabilityBoundingSet=CAP_NET_BIND_SERVICE
Restart=on-failure
RestartSec=3

[Install]
WantedBy=multi-user.target
EOF
sudo systemctl daemon-reload
sudo systemctl enable --now togglemaster
systemctl status togglemaster
```

### 7. Validação pública (a partir do computador local)

```bash
# Windows (cmd): aspas duplas por fora e \" nas aspas internas do JSON
curl http://<IP_PUBLICO_EC2>/health
curl -X POST http://<IP_PUBLICO_EC2>/flags -H "Content-Type: application/json" -d "{\"name\": \"teste1\", \"is_enabled\": true}"
curl http://<IP_PUBLICO_EC2>/flags/teste1
curl -X PUT http://<IP_PUBLICO_EC2>/flags/teste1 -H "Content-Type: application/json" -d "{\"is_enabled\": false}"
curl http://<IP_PUBLICO_EC2>/flags
```

### 8. Validação dos dados no RDS (a partir da EC2)

```bash
psql "host=<endpoint-do-rds>.us-east-1.rds.amazonaws.com dbname=togglemaster user=toggle_user sslmode=require" -c "select * from flags;"
```
---

### 📸 Evidências do deploy na AWS

#### Infraestrutura

##### VPC `togglemaster-vpc`
CIDR `10.0.0.0/16`, DNS hostnames e DNS resolution habilitados; tabela principal `togglemaster-rt-private`.

![VPC](docs/images/evidencia-infra-vpc-aws.png)

##### Sub-redes
Uma sub-rede pública (`togglemaster-public-1a`) e duas privadas (`togglemaster-private-1a` e `togglemaster-private-1b`).

![Sub-redes](docs/images/evidencia-infra-vpc-subnets-aws.png)

##### Tabelas de rota
`togglemaster-rt-public` associada à sub-rede pública; `togglemaster-rt-private` (principal) associada às 2 sub-redes privadas.

![Tabelas de rota](docs/images/evidencia-infra-vpc-routetables.png)

##### Internet Gateway `togglemaster-igw`
Estado `Attached` à `togglemaster-vpc`.

![Internet Gateway](docs/images/evidencia-infra-vpc-igw.png)

##### Security Groups `ec2-sg` e `rds-sg`
Ambos criados na `togglemaster-vpc`.

![Security Groups](docs/images/evidencia-infra-vpc-sg.png)

##### DB Subnet Group `togglemaster-db-subnet-group`
Sub-redes privadas `10.0.2.0/24` (`us-east-1a`) e `10.0.3.0/24` (`us-east-1b`).

![DB Subnet Group](docs/images/evidencia-infra-rds-subnetgroup.png)

##### RDS `togglemaster-db`
PostgreSQL `db.t3.micro` em `us-east-1a`, status `Available`.

![RDS](docs/images/evidencia-infra-rds-database.png)

##### Key pair `togglemaster-key`
Chave RSA usada no acesso SSH à EC2.

![Key pairs](docs/images/evidencia-infra-ec2-keypairs.png)

##### EC2 `togglemaster-ec2`
`t3.micro` em execução na `togglemaster-public-1a`, com IP público atribuído automaticamente.

![EC2](docs/images/evidencia-infra-ec2.png)

#### Deploy da aplicação

##### Acesso SSH à EC2
Conexão com a key pair `togglemaster-key`.

![SSH na EC2](docs/images/evidencia-deploy-ssh-ec2.png)

##### Instalação das dependências e do código
Comandos executados e resultado da instalação e do clone do repositório.

![Dependências – comandos](docs/images/evidencia-deploy-dependencias-codigo-01.png)

![Dependências – resultado](docs/images/evidencia-deploy-dependencias-codigo-02.png)

##### Variáveis de ambiente
Criação do `/etc/togglemaster/.env` com permissão `600` (endpoint e senha ocultados).

![Variáveis de ambiente](docs/images/evidencia-deploy-variaveisambiente.png)

##### Conexão EC2 → RDS
`pg_isready` retornando `accepting connections`, confirmando a regra `5432 ← ec2-sg`.

![Conexão EC2 → RDS](docs/images/evidencia-deploy-conexao-ec2-rds.png)

##### Criação da tabela `flags`
`flask init-db` executado contra o RDS.

![Tabela flags](docs/images/evidencia-deploy-rds-tabelaflags.png)

##### Serviço systemd na porta 80
`togglemaster.service` com status `active (running)`.

![Serviço systemd](docs/images/evidencia-deploy-service-80.png)

##### Validação pública – computador local
`POST`, `GET` e `PUT` em `/flags` pelo IP público da EC2.

![Validação no computador local](docs/images/evidencia-deploy-validacao-pclocal.png)

##### Validação dos dados no RDS
Consulta na EC2 mostrando a flag `teste1` gravada no RDS, com `is_enabled = false` após o `PUT`.

![Validação no RDS](docs/images/evidencia-deploy-validacao-ec2.png)

---

## 🎥 Vídeo de demonstração

> 🚧 **Pendente.** 

## 🛠 Ferramentas e tecnologias

| Categoria | Ferramentas |
|---|---|
| **Linguagem e framework** | Python 3.9, Flask 2.3.3, Werkzeug 2.3.8 |
| **Servidor** | Gunicorn 21.2.0 |
| **Banco de dados** | PostgreSQL (Docker `postgres:13` e Amazon RDS), `psycopg2-binary` 2.9.9 |
| **Contêineres** | Docker e Docker Compose |
| **AWS** | VPC, EC2, RDS, Security Groups, Internet Gateway |
| **Testes de API** | Postman |
| **Diagramas** | draw.io (diagrams.net) |

---

## 👨‍💻 Autores

Projeto desenvolvido pelo grupo para o **Tech Challenge – Fase 1** da pós-graduação em DevOps (FIAP).

- Michel Douglas Cardoso
- Murilo Ferreira da Silva Pizzigueiro
- Patrick Tavares dos Santos
- João Wellington Dorigon
