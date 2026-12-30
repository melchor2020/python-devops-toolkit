# python-devops-toolkit / sre-linux-automation-toolkit

[![Linux](https://img.shields.io/badge/Linux-Production%20Ready-FCC624?style=for-the-badge&logo=linux&logoColor=black)](#)
[![Bash](https://img.shields.io/badge/Bash-Shell%20Scripting-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)](#)
[![Python](https://img.shields.io/badge/Python-3.11+-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![SRE](https://img.shields.io/badge/SRE-Automation%20%26%20DR-0A66C2?style=for-the-badge)](#)

**EN:** **Bash** and **Python** operational toolkit for Linux hardening audits, verified PostgreSQL backups, and automated health checks in 24/7 production environments.

**ES:** Caja de herramientas en **Bash** y **Python** para auditoría de *hardening* en Linux, respaldos verificados de PostgreSQL y *health checks* automatizados en entornos de producción 24/7.  

---

## Arquitectura del flujo / Workflow Architecture

```mermaid
flowchart LR
    Cron[Cron / CI Scheduler] --> Audit[linux_hardening_audit.sh]
    Cron --> Backup[postgres_backup_verify.sh]
    Cron --> Health[service_health_check.py]
    Audit --> Report[JSON / Log Report]
    Backup --> Verify[Checksum & Restore Test]
    Health --> Alert[Webhook / Incident Alert]
```

## Scripts incluidos / Included Scripts (ES / EN)

| Script | Language/lenguaje | Purpose/propósito | File/Archivo |
| :--- | :--- | :--- | :--- |
| **Hardening Audit** | **Bash** | Checks SSH, firewall, users and base updates / Verifica SSH, firewall, usuarios y actualizaciones base | scripts/linux_hardening_audit.sh |
| **PostgreSQL Backup & Verify** | **Bash/Python** | Generates compressed backup, SHA-256 and validates integrity / Genera respaldo comprimido, SHA-256 y valida integridad | scripts/postgres_backup_verify.sh |
| **Service Health Check** | **Python** | Monitor HTTP/HTTPS endpoints with timeout and JSON output / Monitorea endpoints HTTP/HTTPS con timeout y salida JSON | scripts/service_health_check.py |


**Documentación técnica / Technical Docs (EN/ES)**

    [docs/01-automation-and-idempotency.md](https://github.com/melchor2020/python-devops-toolkit/docs/01-automation-and-idempotency.md) — Idempotent scripting patterns for safe production operations.

    [docs/02-backup-dr-verification.md](https://github.com/melchor2020/python-devops-toolkit/docs/02-backup-dr-verification.md) — Backup integrity, RTO/RPO 
    verification, and restore drills.

**Autor / Author:** Melchor Armando Morales García — LinkedIn | GitHub
