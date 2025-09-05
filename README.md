# n8n + Caddy (com SSL automático e Postgres)

Este projeto sobe o **n8n** atrás do **Caddy**, que atua como reverse proxy com certificados SSL automáticos da Let's Encrypt.  
O n8n está configurado para usar **Postgres** como banco de dados persistente.

---

## 📂 Estrutura do projeto

- `docker-compose.yml` → define os serviços (`n8n`, `caddy`, `postgres`)
- `Caddyfile` → configuração do proxy reverso
- `.env.example` → exemplo de variáveis de ambiente
- `.env` → configuração real do ambiente (criada a partir do exemplo)
- `manage.sh` → script auxiliar para gerenciar os containers
- `backups/` → pasta para armazenar backups do n8n (opcional)

---

## 🚀 Como usar

### 1. Clonar o repositório
```bash
git clone https://github.com/marcosoliveeira1/n8n-caddy
cd n8n-caddy
````

### 2. Criar arquivo `.env`

Copie o exemplo e edite os valores:

```bash
cp .env.example .env
```

Edite o `.env`:

```ini
DOMAIN=n8n.seudominio.com
N8N_USER=admin
N8N_PASSWORD=supersecret
POSTGRES_USER=n8n
POSTGRES_PASSWORD=n8npass
POSTGRES_DB=n8n
```

⚠️ O domínio precisa apontar para o servidor (DNS) para que o Caddy consiga emitir o certificado SSL.

---

### 3. Subir a aplicação

```bash
./manage.sh up
```

### 4. Reiniciar os serviços

```bash
./manage.sh restart
```

### 5. Desligar os serviços

```bash
./manage.sh down
```

### 6. Ver logs

```bash
./manage.sh logs
```

### 7. Ver status dos containers

```bash
./manage.sh status
```

### 8. Fazer backup do n8n

```bash
./manage.sh backup
```

O backup cria um arquivo `.tar.gz` com os dados do volume `n8n_data` na pasta `backups/`.

### 9. Atualizar aplicação

```bash
./manage.sh update
```

Baixa novas versões das imagens (`n8n`, `caddy`, `postgres`) e reinicia os containers.
Os dados do n8n e do Postgres ficam preservados nos volumes.

---

## 💾 Banco de dados

O n8n está configurado para usar **Postgres**.
As credenciais estão definidas no arquivo `.env`.

Volume do banco: `postgres_data`.

---

## 🔐 Acesso ao n8n

Após subir os containers, acesse no navegador:

```
https://seu-dominio.com
```

Use o usuário e senha definidos no `.env` (`N8N_USER` e `N8N_PASSWORD`).

---

## 🛠️ Dependências

* [Docker](https://docs.docker.com/get-docker/)
* [Docker Compose](https://docs.docker.com/compose/)

---

## 📜 Licença

MIT