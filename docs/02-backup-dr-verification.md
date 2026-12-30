# Backup Integrity and Disaster Recovery Verification / Integridad de Respaldos y Verificación de DR

**Author / Autor:** Melchor Armando Morales García  
**Context / Contexto:** Database continuity and RTO/RPO governance / Continuidad de bases de datos y control de RTO/RPO  
**Focus / Enfoque:** Checksum validation, retention policies, and restore drills / Validación de checksums, retención y simulacros de restauración

---

## Why Unverified Backups Fail / Por qué fallan los respaldos sin verificar

**EN:** A backup that has never been verified or restored is only an assumption. Automated checksums and integrity checks catch corruption early, long before an actual incident.

**ES:** Un respaldo que nunca se ha verificado ni restaurado es solo una suposición. Los *checksums* automáticos y las pruebas de integridad detectan corrupciones mucho antes de un incidente real.

## Standard Verification Pipeline / Pipeline estándar de verificación

1. **Consistent Dump / Volcado consistente:** Generate logical (`pg_dump`) or physical backups compressed with timestamped naming. / Genera volcados lógicos o físicos comprimidos con marca de tiempo.
2. **Cryptographic Checksum / Suma de verificación:** Create and validate a `.sha256` file immediately after compression. / Crea y valida un archivo `.sha256` inmediatamente después de comprimir.
3. **Archive Integrity Test / Prueba de integridad:** Run `gzip -t` to confirm the file is readable and not truncated. / Ejecuta `gzip -t` para confirmar que el archivo no está truncado ni corrupto.
4. **Retention & Restore Drills / Retención y simulacros:** Apply automated retention cleanup and schedule periodic restore tests in an isolated staging environment. / Aplica limpieza por retención y programa restauraciones periódicas en un entorno de pruebas aislado.
