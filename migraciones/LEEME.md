# Migraciones de base de datos

Scripts para aplicar en la base de producción desde phpMyAdmin (pestaña **SQL** o **Importar**). Antes de ejecutar cualquiera, exporta un respaldo de la base.

## 2026-12-11

Los cambios de ese día (inicio de trámite y créditos en el primer formulario, y ciclo en el reporte SUNEDU) **no necesitan migración**: funcionan con los procedimientos actuales. Estos scripts corrigen dos errores de la base que aparecieron al probar el registro de Bachiller.

| Orden | Archivo | Cuándo ejecutarlo |
|---|---|---|
| 1 | `2026-12-11_01_diagnostico.sql` | Siempre. Solo consulta y no cambia nada. |
| 2 | `2026-12-11_02_corregir_sp_registrar_bachiller.sql` | Si el diagnóstico muestra `columnas_repetidas = 1` y los cotejamientos están bien. |
| 3 | `2026-12-11_03_cotejamiento_procedimientos.sql` | Si el diagnóstico muestra procedimientos con un cotejamiento distinto de `utf8mb4_unicode_ci`. Ya incluye la corrección del archivo 02. |

Los problemas que corrigen:

- **Columnas repetidas:** `SP_REGISTRAR_BACHILLER` repite `DET_ETNICA, COD_ETNIA, DET_LENGUA, COD_LENGUA` al crear el expediente de un estudiante nuevo en la sede 1, y ese registro falla.
- **Cotejamiento:** si los procedimientos se crearon con `utf8mb4_general_ci` y las tablas usan `utf8mb4_unicode_ci`, el registro falla con *Illegal mix of collations*.

Notas:

- Los scripts se generaron desde la copia local de la base. Recrean los procedimientos con el contenido de esa copia, así que, si en producción se cambió algún procedimiento a mano después de exportarla, ese cambio se perdería. Compara antes si tienes dudas.
- Se quitó el `DEFINER` de los procedimientos: se crean con el usuario que ejecuta el script, que es lo que permite un hosting compartido.
- `*.sql` está en `.gitignore`. Para guardar estos archivos en el repositorio hay que agregarlos con `git add -f migraciones/`.
