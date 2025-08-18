# Airflow 3 + MinIO Data Engineering Stack

![Docker](https://img.shields.io/badge/Docker-3.0.3-blue)
![Airflow](https://img.shields.io/badge/Airflow-3.0.3-green)
![MinIO](https://img.shields.io/badge/MinIO-Latest-orange)

A complete local development environment for modern data engineering workflows featuring Apache Airflow 3.0.3 and MinIO object storage.

## ✨ Key Features

- **Pre-configured Airflow 3.0.3** with Python 3.11
- **MinIO S3-compatible storage** with automatic bucket creation
- **PostgreSQL 15** backend option
- **Automated setup** with health checks and password capture
- **Sample DAGs** for common data engineering patterns
- **Production-ready** Docker configuration

## 🚀 Quick Start

### Prerequisites
- Docker Engine 20.10+
- Docker Compose 2.0+
- 4GB+ available memory

### Installation

1. Clone the repository:
```bash
git clone https://github.com/Alberto-Oliveira-Barbosa/airflow3_minio.git
cd airflow3_minio
```

2. Start the environment:
```bash
./start_project.sh
```

### Access Services

| Service  | URL                  | Credentials               |
|----------|----------------------|---------------------------|
| Airflow  | http://localhost:8080| admin / (auto-generated)  |
| MinIO    | http://localhost:9001| minioadmin / minioadmin   |

The Airflow admin password will be automatically captured and displayed in your terminal.

## 📂 Project Structure

```
.
├── airflow/                  # Airflow configuration
│   ├── dags/                 # Your DAGs directory
│   ├── plugins/              # Custom plugins
│   ├── config/               # Configuration files
│   └── Dockerfile            # Custom Airflow image
├── minio/                    # MinIO configuration
│   ├── config/               # MinIO config files
│   └── data/                 # MinIO data storage
├── postgres/                 # PostgreSQL data
├── scripts/                  # Initialization scripts
│   └── init/                 # Service setup scripts
├── compose.yaml              # Docker Compose definition
├── .env                      # Environment variables
├── start_project.sh          # Startup script
├── stop_project.sh           # Shutdown script
└── check_services.sh         # Service health check
```

## 🔧 Configuration

Customize your environment by editing the `.env` file:

```env
# Core Settings
COMPOSE_PROJECT_NAME=my_project

# Airflow
AIRFLOW_VERSION=3.0.3
AIRFLOW__CORE__EXECUTOR=LocalExecutor

# MinIO
MINIO_ROOT_USER=admin
MINIO_ROOT_PASSWORD=securepassword
BUCKETS_LIST="bronze silver gold"
```

## 🛠️ Management Commands

| Command               | Description                          |
|-----------------------|--------------------------------------|
| `./start_project.sh`  | Start all services                   |
| `./stop_project.sh`   | Stop all services                    |
| `./check_services.sh` | Check service health                 |
| `docker compose logs -f` | View real-time logs             |

## 🧑‍💻 Development

### Adding DAGs

Place your Python DAG files in the `airflow/dags/` directory. Example DAGs are provided demonstrating:

- MinIO file operations
- Data processing pipelines
- S3-to-S3 transfers

### Custom Plugins

Add custom Airflow plugins to the `airflow/plugins/` directory.

## 🚨 Troubleshooting

**Problem**: Buckets not being created  
**Solution**: Ensure MinIO is healthy before running setup:
```bash
docker compose logs minio
```

**Problem**: Airflow password not captured  
**Solution**: Check Airflow logs:
```bash
docker compose logs airflow
```
