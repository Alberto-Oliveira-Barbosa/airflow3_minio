FROM apache/airflow:3.0.3-python3.11

USER root

# Install system dependencies and Java
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential python3-dev openjdk-17-jdk libffi-dev openssl curl jq && \
    rm -rf /var/lib/apt/lists/*

# Set environment variables for Java
ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
ENV PATH="$JAVA_HOME/bin:$PATH"

# Install MinIO client (mc)
RUN curl -o /usr/local/bin/mc https://dl.min.io/client/mc/release/linux-amd64/mc && chmod +x /usr/local/bin/mc

# Create scripts directory and set permissions
RUN mkdir -p /scripts && chown -R airflow:root /scripts && chmod -R 775 /scripts

# Copy necessary files
COPY ./airflow/requirements.txt .
COPY ./scripts/init/setup_minio.sh /scripts/init/
COPY ./scripts/init/setup_airflow.sh /scripts/init/
COPY ./airflow/config/ /opt/airflow/config/

# Set permissions
RUN chmod +x /scripts/init/*.sh && chown -R airflow:root /opt/airflow/config

# Verify if Airflow is available
RUN which airflow || echo "❌ airflow NOT found"
RUN airflow version || echo "❌ airflow version FAIL"

# Build arguments
ARG AIRFLOW_VERSION=3.0.3
ARG PYTHON_VERSION=3.11

# Switch to airflow user for Python package installation (required by Airflow image)
USER airflow

# Install Python dependencies using constraints
RUN pip install --upgrade pip && \
    pip install --no-cache-dir \
        --constraint "https://raw.githubusercontent.com/apache/airflow/constraints-${AIRFLOW_VERSION}/constraints-${PYTHON_VERSION}.txt" \
        -r requirements.txt

# Final command
CMD ["bash", "/scripts/init/setup_airflow.sh"]
