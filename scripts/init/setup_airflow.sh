#!/bin/bash
set -e

echo "⚙️ Starting Airflow standalone..."

export AIRFLOW_HOME=/opt/airflow

echo "🔑 Generating a Fernet Key..."
FERNET_KEY=$(python -c "from cryptography.fernet import Fernet; print(Fernet.generate_key().decode())")
export AIRFLOW__CORE__FERNET_KEY=$FERNET_KEY

echo "📝 Creating config directory..."
mkdir -p /opt/airflow/config

# Cria um named pipe para capturar a saída
LOG_PIPE="/opt/airflow/config/airflow_log_pipe"
mkfifo "$LOG_PIPE"

# Inicia o Airflow em background, redirecionando a saída para o pipe
airflow standalone > "$LOG_PIPE" 2>&1 &

# Processa a saída em tempo real procurando pela senha
while read -r line; do
  echo "$line" | tee -a /opt/airflow/config/airflow_output.log
    
  # Verifica se a linha contém a senha
  if [[ "$line" == *"Password for user 'admin':"* ]]; then
    PASSWORD=$(echo "$line" | sed -n "s/.*Password for user 'admin': \(.*\)/\1/p" | tr -d '[:space:]')
    echo "$PASSWORD" > /opt/airflow/config/admin_password.txt
    echo "✅ Airflow password captured and saved!"
  fi
done < "$LOG_PIPE"

# Remove o pipe após uso
rm "$LOG_PIPE"
