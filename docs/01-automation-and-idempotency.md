# Idempotent Automation Patterns for Production Linux / Patrones de Automatización Idempotente en Linux

**Author / Autor:** Melchor Armando Morales García  
**Context / Contexto:** SRE operations, shell scripting, and safe automation / Operaciones SRE y automatización segura  
**Focus / Enfoque:** Repeatability, fail-fast execution, and minimal blast radius / Repetibilidad, fallo controlado y mínimo impacto

---

## Core Principles / Principios clave

1. **Strict Error Handling / Manejo estricto de errores:** Always start Bash scripts with `set -euo pipefail` so failures stop execution immediately instead of cascading silently. / Inicia siempre los scripts Bash con `set -euo pipefail` para detener la ejecución ante cualquier error y evitar fallos silenciosos.
2. **Read-Only Audits First / Auditorías de solo lectura primero:** Separate discovery/audit scripts from state-changing remediation scripts. / Separa los scripts de diagnóstico y auditoría de los que modifican el sistema.
3. **Structured Output / Salida estructurada:** Emit JSON or predictable key-value logs so schedulers, CI pipelines, and observability tools can parse results automatically. / Genera salidas en JSON o formato clave-valor predecible para integrarlos con CI/CD y observabilidad.
4. **No Hardcoded Secrets / Cero secretos fijos:** Read credentials exclusively from environment variables or secret managers. / Lee credenciales únicamente desde variables de entorno o gestores de secretos.
