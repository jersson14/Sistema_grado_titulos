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

## 2026-12-24 · Historial SUNEDU

Crea la tabla `historial_sunedu` con **todos** los registros enviados a SUNEDU (43 198, de 1992 a 2026, datos ya limpios) a partir de `historial_final.xlsx`. La usan el módulo **Historial SUNEDU** y el botón **BACHILLER** del registro de Título.

**Estos archivos no están en el repositorio** porque tienen datos personales: cópialos desde la PC donde se generaron y no los subas a GitHub.

| Orden | Archivo | Qué hace |
|---|---|---|
| 1 | `2026-12-24_historial_sunedu_01_tabla.sql` | Crea la tabla, o la ajusta si ya existía de la versión anterior. |
| 2 a 19 | `2026-12-24_historial_sunedu_02_datos.sql` … `_19_datos.sql` | Cargan los datos, hasta 1,4 MB cada uno. Ejecútalos en orden. |

- Si ya habías corrido la versión anterior (solo desde 2019), corre igual todos: no se duplica nada y se conservan los diplomas subidos.
- Cada archivo de datos se puede volver a ejecutar: actualiza los registros existentes.
- Cada `INSERT` lleva 100 registros, para que entre en un `max_allowed_packet` de 1 MB.
- Al terminar, `SELECT COUNT(*) FROM historial_sunedu;` debe dar **43198**.
- 165 registros del Excel venían sin ID de SUNEDU y con las columnas corridas: se reacomodaron y su ID es `SN-` + número de diploma.
- `2026-12-24_historial_sunedu_informe_limpieza.txt` resume qué se corrigió. Los scripts que lo generan están en `historial_sunedu_herramientas/`.
- Los diplomas que se suban se guardan en `controller/historial_sunedu/documentos/`. Esa carpeta tampoco va al repositorio: el sistema la crea con un `.htaccess` que impide abrir los PDF sin sesión.
