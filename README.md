# sre-linux-automation-toolkit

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
