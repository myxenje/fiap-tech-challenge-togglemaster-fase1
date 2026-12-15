#!/bin/sh
set -eu

# O que este script faz:
# 1. Checa as variáveis de ambiente para o banco de dados.
# 2. Aguarda o PostgreSQL ficar pronto para aceitar conexões.
# 3. Executa o comando de inicialização do banco (cria a tabela 'flags').
# 4. Inicia o servidor Gunicorn.

# Verifica se as variáveis de ambiente obrigatórias estão definidas.
# O padrão ${VAR:-} evita erro do "set -u" quando a variável não existe.
if [ -z "${DB_HOST:-}" ] || [ -z "${DB_PORT:-}" ] || [ -z "${DB_NAME:-}" ]; then
  echo "Erro: As variáveis de ambiente do banco de dados (DB_HOST, DB_PORT, DB_NAME) devem ser definidas."
  exit 1
fi

echo "Aguardando o banco de dados em ${DB_HOST}:${DB_PORT}..."

# Aguarda o banco ficar disponível (pg_isready vem do postgresql-client)
until pg_isready -h "$DB_HOST" -p "$DB_PORT" -d "$DB_NAME" -U "${DB_USER:-postgres}" >/dev/null 2>&1; do
  echo "Banco de dados indisponível - aguardando..."
  sleep 1
done

echo "Banco de dados disponível!"

# Informa ao Flask onde está o app para o comando "flask init-db"
export FLASK_APP=app.py

echo "Executando a inicialização do banco de dados..."
flask init-db

# Inicia a aplicação principal.
# Se algum comando for passado (CMD), usa ele; senão, inicia o gunicorn.
echo "Iniciando o servidor Gunicorn..."
if [ "$#" -gt 0 ]; then
  exec "$@"
fi
exec gunicorn --bind 0.0.0.0:5000 --workers 2 app:app