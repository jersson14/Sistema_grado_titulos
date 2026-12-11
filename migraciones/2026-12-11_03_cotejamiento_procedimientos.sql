-- Corrige 'Illegal mix of collations (utf8mb4_unicode_ci) and (utf8mb4_general_ci)'.
-- Las tablas usan utf8mb4_unicode_ci; si los procedimientos se crearon con otro cotejamiento, sus
-- parámetros no se pueden comparar con las columnas. Cambia el cotejamiento por defecto de la base
-- y recrea los 171 procedimientos y funciones (incluye ya la corrección del archivo 02).
-- Ejecutar solo si el diagnóstico (archivo 01) muestra rutinas con un cotejamiento distinto de utf8mb4_unicode_ci.

SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;

ALTER DATABASE CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `MOSTRAR_TODOS_MODALIDAD`;
DELIMITER $$
CREATE PROCEDURE `MOSTRAR_TODOS_MODALIDAD`()
BEGIN
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,

estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
date_format(modalidad.created_at, "%d-%m-%Y") AS fecha_registro1,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
WHERE
escuela_profesional.Grado_academico = 'TITULO'
ORDER BY
modalidad.created_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `MOSTRAR_TODOS_MODALIDAD_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `MOSTRAR_TODOS_MODALIDAD_POSGRADO`()
BEGIN
SELECT
estudiante_posgrado.tipo_documento,
	estudiante_posgrado.Dni, 
	estudiante_posgrado.Codigo, 
	estudiante_posgrado.Nombres, 
	estudiante_posgrado.Apellido_paterno, 
	estudiante_posgrado.Apellido_materno, 
	CONCAT_WS( ' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno ) AS Estudiante, 
	estudiante_posgrado.Sexo, 
	estudiante_posgrado.Celular, 
	estudiante_posgrado.Direccion, 
	estudiante_posgrado.Fecha_matricula, 
	estudiante_posgrado.Fecha_egreso, 
	estudiante_posgrado.correo_personal, 
	estudiante_posgrado.correo_institucional, 
	estudiante_posgrado.Observaciones, 
	estudiante_posgrado.`Años_transcurridos`, 
	estudiante_posgrado.Meses_transcurridos, 
	estudiante_posgrado.Dias_transcurridos, 
	estudiante_posgrado.id_usuario, 
	estudiante_posgrado.updated_at, 
	expediente_posgrado.Id_expediente, 
	expediente_posgrado.Id_cede, 
	expediente_posgrado.Dni, 
	expediente_posgrado.Id_programa, 
	expediente_posgrado.Grado_maestro_de, 
	expediente_posgrado.Modalidad, 
	expediente_posgrado.Acto_academico, 
	expediente_posgrado.Acuerdo, 
	expediente_posgrado.Resolucion_rectoral_N, 
	expediente_posgrado.Expedicion, 
	expediente_posgrado.Libro, 
	expediente_posgrado.Folio, 
	expediente_posgrado.Registro, 
	expediente_posgrado.Archivo, 
	expediente_posgrado.Id_usuario, 
	expediente_posgrado.estado as esta, 
	expediente_posgrado.created_at AS expedicion_fecha, 
	date_format( expediente_posgrado.created_at, "%d-%m-%Y" ) AS fecha_registro1, 
	expediente_posgrado.updated_at, 
	expediente_posgrado.id_autoridad, 
	expediente_posgrado.doc_ncorrelativo, 
	modalidad_posgrado.Id_modalidad, 
	modalidad_posgrado.Modo_obtencion, 
	modalidad_posgrado.Abreviatura_modo_estudio, 
	modalidad_posgrado.Trabajo_investigacion, 
	modalidad_posgrado.Modo_estudio, 
	modalidad_posgrado.Turnitin, 
	modalidad_posgrado.Porcentaje, 
	modalidad_posgrado.Centro_investigacion, 
	modalidad_posgrado.Reglamento_metadado, 
	modalidad_posgrado.Proce_pais_ext, 
	modalidad_posgrado.Proce_univ_ext, 
	modalidad_posgrado.Proce_grado_ext, 
	modalidad_posgrado.Fecha_matricula_modalidad, 
	modalidad_posgrado.Fecha_inicio_modalidad, 
	modalidad_posgrado.Fecha_fin_modalidad, 
	modalidad_posgrado.Modo_sustentacion, 
	modalidad_posgrado.Id_usuario, 
	modalidad_posgrado.Id_expediente, 
	modalidad_posgrado.created_at, 
	date_format( modalidad_posgrado.created_at, "%d-%m-%Y" ) AS fecha_registro2, 
	modalidad_posgrado.updated_at, 
	diploma_posgrado.Id_Diploma, 
	diploma_posgrado.fecha_consejo_uni, 
	diploma_posgrado.fecha_firma, 
	diploma_posgrado.Resolucion_numero, 
	diploma_posgrado.fecha_resolucion, 
	diploma_posgrado.Diploma_numero, 
	diploma_posgrado.Registro_numero, 
	diploma_posgrado.Registro_libro, 
	diploma_posgrado.Registro_folio, 
	diploma_posgrado.Diploma_tipo_emitido, 
	diploma_posgrado.Fecha_inicio_tramite, 
	diploma_posgrado.Fecha_finalizacion_tramite, 
	diploma_posgrado.`años_trans`, 
	diploma_posgrado.mes_trans, 
	diploma_posgrado.dia_trand, 
	CONCAT_WS( ' ', diploma_posgrado.años_trans, ' años', diploma_posgrado.mes_trans, ' meses y', diploma_posgrado.dia_trand, ' días' ) AS tiempotrancurrido, 
	diploma_posgrado.Nro_creditos, 
	diploma_posgrado.Nro_oficio, 
	diploma_posgrado.fecha_secreatria_general, 
	diploma_posgrado.id_usuario, 
	diploma_posgrado.id_modalidad, 
	diploma_posgrado.id_colacion, 
	diploma_posgrado.created_at, 
	diploma_posgrado.updated_at, 
	diploma_posgrado.estado AS ESTADO, 
	colacion_posgrado.id_colacion, 
	colacion_posgrado.`año`, 
	colacion_posgrado.nombre_colacion, 
	colacion_posgrado.`fecha_colación`, 
	colacion_posgrado.fecha_consejo_uni, 
	colacion_posgrado.fecha_firma_consejo, 
	colacion_posgrado.fecha_resolucion, 
	colacion_posgrado.numero_oficio, 
	colacion_posgrado.estado, 
	colacion_posgrado.created_at, 
	colacion_posgrado.updated_at, 
	programa_posgrado.Id_programa, 
	programa_posgrado.Nombre AS posgrado, 
	programa_posgrado.Grado_academico, 
	programa_posgrado.Abreviatura_grado, 
	programa_posgrado.`Denominación_grado`, 
	programa_posgrado.Programa_estudio, 
	programa_posgrado.Estado, 
	programa_posgrado.Numero_creditos, 
	programa_posgrado.id_autoridad, 
	programa_posgrado.created_at, 
	programa_posgrado.updated_at, 
	autoridades.Cod_autoridad, 
	autoridades.Autoridad_1, 
	autoridades.Cargo_auto1, 
	autoridades.Cargo_auto2, 
	autoridades.Autoridad_2, 
	autoridades.Autoridad_3, 
	autoridades.Cargo_auto3, 
	autoridades.created_at, 
	autoridades.updated_at, 
	autoridades.Id_empresa, 
	autoridades.estado, 
	cede.cede_nombre, 
	informe_posgrado.id_informe, 
	informe_posgrado.number_informe
FROM
	estudiante_posgrado
	INNER JOIN
	expediente_posgrado
	ON 
		estudiante_posgrado.Dni = expediente_posgrado.Dni
	INNER JOIN
	modalidad_posgrado
	ON 
		expediente_posgrado.Id_expediente = modalidad_posgrado.Id_expediente
	INNER JOIN
	programa_posgrado
	ON 
		expediente_posgrado.Id_programa = programa_posgrado.Id_programa
	INNER JOIN
	diploma_posgrado
	ON 
		modalidad_posgrado.Id_modalidad = diploma_posgrado.id_modalidad
	INNER JOIN
	colacion_posgrado
	ON 
		diploma_posgrado.id_colacion = colacion_posgrado.id_colacion
	INNER JOIN
	cede
	ON 
		expediente_posgrado.Id_cede = cede.Id_cede
	INNER JOIN
	autoridades
	ON 
		expediente_posgrado.id_autoridad = autoridades.Cod_autoridad,
	informe_posgrado

ORDER BY
	diploma_posgrado.estado ASC, 
	diploma_posgrado.updated_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_AGREGAR_DIPLOMA`;
DELIMITER $$
CREATE PROCEDURE `SP_AGREGAR_DIPLOMA`(IN `IDEXPE` CHAR(12), IN `ID` INT, IN `FECHACU` DATE, IN `FECHAFIRMA` DATE, IN `RESONUM` VARCHAR(30), IN `FECHARESO` DATE, IN `DIPLONUM` INT, IN `REGISNUM` INT, IN `REGISLIB` INT, IN `REGIFOL` VARCHAR(100), IN `TIPODIPLO` CHAR(1), IN `FECHA_INICI_TRAMI` DATE, IN `CREDI` INT, IN `OFICIO` VARCHAR(255), IN `FECHASECRE` DATE, IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `CICLO_TE` CHAR(4), IN `USU` INT)
BEGIN
    DECLARE AÑO INT;
    DECLARE MES INT;
    DECLARE DIA INT;
    DECLARE AÑO2 INT;
    DECLARE MES2 INT;
    DECLARE DIA2 INT;
    DECLARE DNI CHAR(8);
    DECLARE CANTIDAD INT;

    -- Diferencia de tiempo trámite
    SET AÑO  := TIMESTAMPDIFF(YEAR, FECHA_INICI_TRAMI, NOW());
    SET MES  := TIMESTAMPDIFF(MONTH, FECHA_INICI_TRAMI, NOW()) % 12;
    SET DIA  := FLOOR(TIMESTAMPDIFF(DAY, FECHA_INICI_TRAMI, NOW()) % 30.4375);

    -- Diferencia entre matrícula y egreso
    SET AÑO2 := TIMESTAMPDIFF(YEAR, FECHAMATRI, FECHAEGRE);
    SET MES2 := TIMESTAMPDIFF(MONTH, FECHAMATRI, FECHAEGRE) % 12;
    SET DIA2 := FLOOR(TIMESTAMPDIFF(DAY, FECHAMATRI, FECHAEGRE) % 30.4375);

    -- Obtener DNI del expediente
    SET DNI := (SELECT expediente.Dni FROM expediente WHERE expediente.Id_expediente = IDEXPE);

    -- Validar si ese mismo estudiante ya tiene un diploma con el mismo número
    SET CANTIDAD := (
        SELECT COUNT(*)
        FROM diploma d
        INNER JOIN modalidad m ON d.id_modalidad = m.Id_modalidad
        INNER JOIN expediente e ON m.Id_expediente = e.Id_expediente
        WHERE e.Dni = DNI
          AND d.Diploma_numero = DIPLONUM
          AND d.Id_Diploma <> ID
    );

    IF CANTIDAD = 0 THEN
        -- Actualizar diploma
        UPDATE diploma 
        SET
            fecha_consejo_uni        = FECHACU,
            fecha_firma              = FECHAFIRMA,
            Resolucion_numero        = RESONUM,
            fecha_resolucion         = FECHARESO,
            Diploma_numero           = DIPLONUM,
            Registro_numero          = REGISNUM,
            Registro_libro           = REGISLIB,
            Registro_folio           = REGIFOL,
            Diploma_tipo_emitido     = TIPODIPLO,
            Fecha_inicio_tramite     = FECHA_INICI_TRAMI,
            Fecha_finalizacion_tramite = NOW(),
            años_trans               = AÑO,
            mes_trans                = MES,
            dia_trand                = DIA,
            Nro_creditos             = CREDI,
            Nro_oficio               = OFICIO,
            fecha_secreatria_general = FECHASECRE,
            id_usuario               = USU,
            updated_at               = NOW(),
            estado                   = 'CON DIPLOMA'
        WHERE Id_Diploma = ID;

        -- Actualizar expediente
        UPDATE expediente
        SET
            Resolucion_rectoral_N = RESONUM,
            Libro                 = REGISLIB,
            Folio                 = REGIFOL,
            Registro              = REGISNUM,
            estado                = 'COLACION'
        WHERE expediente.Id_expediente = IDEXPE;
        
        UPDATE modalidad
        SET
            ciclo_tesis = CICLO_TE
        WHERE modalidad.Id_expediente = IDEXPE;


        -- Actualizar estudiante
        UPDATE estudiante
        SET
            estudiante.Fecha_matricula     = FECHAMATRI,
            estudiante.Fecha_egreso        = FECHAEGRE,
            estudiante.Años_transcurridos  = AÑO2,
            estudiante.Meses_transcurridos = MES2,
            estudiante.Dias_transcurridos  = DIA2
        WHERE estudiante.Dni = DNI;

        -- Respuesta OK
        SELECT 1 AS resultado;
    ELSE
        -- Ya existe diploma duplicado para ese estudiante
        SELECT 2 AS resultado;
    END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_AGREGAR_DIPLOMA_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_AGREGAR_DIPLOMA_POSGRADO`(IN `IDEXPE` CHAR(12), IN `ID` INT, IN `FECHACU` DATE, IN `FECHAFIRMA` DATE, IN `RESONUM` VARCHAR(30), IN `FECHARESO` DATE, IN `DIPLONUM` INT, IN `REGISNUM` INT, IN `REGISLIB` INT, IN `REGIFOL` VARCHAR(100), IN `TIPODIPLO` CHAR(1), IN `FECHA_INICI_TRAMI` DATE, IN `CREDI` INT, IN `OFICIO` VARCHAR(255), IN `FECHASECRE` DATE, IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `USU` INT)
BEGIN
    DECLARE CANTIDAD INT DEFAULT 0;
    DECLARE AÑO INT;
    DECLARE MES INT;
    DECLARE DIA INT;
    DECLARE AÑO2 INT;
    DECLARE MES2 INT;
    DECLARE DIA2 INT;
    DECLARE DNI_ALU CHAR(20);

    -- Obtenemos el DNI del estudiante asociado al expediente
    SET DNI_ALU := (
        SELECT e.Dni
        FROM expediente_posgrado ex
        INNER JOIN estudiante_posgrado e ON ex.Dni = e.Dni
        WHERE ex.Id_expediente = 'E0000028'
        LIMIT 1
    );

    -- Calcular diferencias de tiempo
    SET @AÑO := TIMESTAMPDIFF(YEAR, FECHA_INICI_TRAMI, NOW());
    SET @MES := TIMESTAMPDIFF(MONTH, FECHA_INICI_TRAMI, NOW()) % 12;
    SET @DIA := FLOOR(TIMESTAMPDIFF(DAY, FECHA_INICI_TRAMI, NOW()) % 30.4375);
    
     -- Diferencia entre matrícula y egreso
    SET AÑO2 := TIMESTAMPDIFF(YEAR, FECHAMATRI, FECHAEGRE);
    SET MES2 := TIMESTAMPDIFF(MONTH, FECHAMATRI, FECHAEGRE) % 12;
    SET DIA2 := FLOOR(TIMESTAMPDIFF(DAY, FECHAMATRI, FECHAEGRE) % 30.4375);

    -- Validar que no exista el mismo DNI con el mismo número de diploma
   SELECT COUNT(*) INTO CANTIDAD
    FROM diploma_posgrado d
    INNER JOIN modalidad_posgrado m ON d.id_modalidad = m.Id_modalidad
    INNER JOIN expediente_posgrado e ON m.Id_expediente = e.Id_expediente
    WHERE e.Dni = DNI_ALU
      AND d.Diploma_numero = DIPLONUM
      AND d.Id_Diploma <> ID;  -- evita bloqueo al actualizar el mismo registro

    IF CANTIDAD = 0 THEN
        -- Actualizar diploma_posgrado
        UPDATE diploma_posgrado
        SET
            fecha_consejo_uni = FECHACU,
            fecha_firma = FECHAFIRMA,
            Resolucion_numero = RESONUM,
            fecha_resolucion = FECHARESO,
            Diploma_numero = DIPLONUM,
            Registro_numero = REGISNUM,
            Registro_libro = REGISLIB,
            Registro_folio = REGIFOL,
            Diploma_tipo_emitido = TIPODIPLO,
            Fecha_inicio_tramite = FECHA_INICI_TRAMI,
            Fecha_finalizacion_tramite = NOW(),
            años_trans = @AÑO,
            mes_trans = @MES,
            dia_trand = @DIA,
            Nro_creditos = CREDI,
            Nro_oficio = OFICIO,
            fecha_secreatria_general = FECHASECRE,
            id_usuario = USU,
            updated_at = NOW(),
            estado = 'CON DIPLOMA'
        WHERE Id_Diploma = ID;

        -- Actualizar expediente_posgrado
        UPDATE expediente_posgrado
        SET
            Resolucion_rectoral_N = RESONUM,
            Libro = REGISLIB,
            Folio = REGIFOL,
            Registro = REGISNUM,
            estado = 'COLACION'
        WHERE Id_expediente = IDEXPE;
        
         -- Actualizar estudiante

        UPDATE estudiante_posgrado
        SET
            estudiante_posgrado.Fecha_matricula     = FECHAMATRI,
            estudiante_posgrado.Fecha_egreso        = FECHAEGRE,
            estudiante_posgrado.Años_transcurridos  = AÑO2,
            estudiante_posgrado.Meses_transcurridos = MES2,
            estudiante_posgrado.Dias_transcurridos  = DIA2
        WHERE estudiante_posgrado.Dni = DNI;

        SELECT 1; -- ✅ Actualización exitosa
    ELSE
        SELECT 2; -- ⚠️ El alumno ya tiene un diploma con ese número
    END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_AGREGAR_DIPLOMA_TITULO`;
DELIMITER $$
CREATE PROCEDURE `SP_AGREGAR_DIPLOMA_TITULO`(IN `IDEXPE` CHAR(12), IN `ID` INT, IN `FECHACU` DATE, IN `FECHAFIRMA` DATE, IN `RESONUM` VARCHAR(30), IN `FECHARESO` DATE, IN `DIPLONUM` INT, IN `REGISNUM` INT, IN `REGISLIB` INT, IN `REGIFOL` VARCHAR(100), IN `TIPODIPLO` CHAR(1), IN `FECHA_INICI_TRAMI` DATE, IN `CREDI` INT, IN `OFICIO` VARCHAR(255), IN `FECHASECRE` DATE, IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `USU` INT)
BEGIN
    DECLARE AÑO INT;
    DECLARE MES INT;
    DECLARE DIA INT;
    DECLARE AÑO2 INT;
    DECLARE MES2 INT;
    DECLARE DIA2 INT;
    DECLARE DNI CHAR(8);
    DECLARE CANTIDAD INT;

    -- Diferencia de tiempo trámite
    SET AÑO  := TIMESTAMPDIFF(YEAR, FECHA_INICI_TRAMI, NOW());
    SET MES  := TIMESTAMPDIFF(MONTH, FECHA_INICI_TRAMI, NOW()) % 12;
    SET DIA  := FLOOR(TIMESTAMPDIFF(DAY, FECHA_INICI_TRAMI, NOW()) % 30.4375);

    -- Diferencia entre matrícula y egreso
    SET AÑO2 := TIMESTAMPDIFF(YEAR, FECHAMATRI, FECHAEGRE);
    SET MES2 := TIMESTAMPDIFF(MONTH, FECHAMATRI, FECHAEGRE) % 12;
    SET DIA2 := FLOOR(TIMESTAMPDIFF(DAY, FECHAMATRI, FECHAEGRE) % 30.4375);

    -- Obtener DNI del expediente
    SET DNI := (SELECT expediente.Dni FROM expediente WHERE expediente.Id_expediente = IDEXPE);

    -- Validar si ese mismo estudiante ya tiene un diploma con el mismo número
    SET CANTIDAD := (
        SELECT COUNT(*)
        FROM diploma d
        INNER JOIN modalidad m ON d.id_modalidad = m.Id_modalidad
        INNER JOIN expediente e ON m.Id_expediente = e.Id_expediente
        WHERE e.Dni = DNI
          AND d.Diploma_numero = DIPLONUM
          AND d.Id_Diploma <> ID
    );

    IF CANTIDAD = 0 THEN
        -- Actualizar diploma
        UPDATE diploma 
        SET
            fecha_consejo_uni        = FECHACU,
            fecha_firma              = FECHAFIRMA,
            Resolucion_numero        = RESONUM,
            fecha_resolucion         = FECHARESO,
            Diploma_numero           = DIPLONUM,
            Registro_numero          = REGISNUM,
            Registro_libro           = REGISLIB,
            Registro_folio           = REGIFOL,
            Diploma_tipo_emitido     = TIPODIPLO,
            Fecha_inicio_tramite     = FECHA_INICI_TRAMI,
            Fecha_finalizacion_tramite = NOW(),
            años_trans               = AÑO,
            mes_trans                = MES,
            dia_trand                = DIA,
            Nro_creditos             = CREDI,
            Nro_oficio               = OFICIO,
            fecha_secreatria_general = FECHASECRE,
            id_usuario               = USU,
            updated_at               = NOW(),
            estado                   = 'CON DIPLOMA'
        WHERE Id_Diploma = ID;

        -- Actualizar expediente
        UPDATE expediente
        SET
            Resolucion_rectoral_N = RESONUM,
            Libro                 = REGISLIB,
            Folio                 = REGIFOL,
            Registro              = REGISNUM,
            estado                = 'COLACION'
        WHERE expediente.Id_expediente = IDEXPE;

        -- Actualizar estudiante
        UPDATE estudiante
        SET
            estudiante.Fecha_matricula     = FECHAMATRI,
            estudiante.Fecha_egreso        = FECHAEGRE,
            estudiante.Años_transcurridos  = AÑO2,
            estudiante.Meses_transcurridos = MES2,
            estudiante.Dias_transcurridos  = DIA2
        WHERE estudiante.Dni = DNI;

        -- Respuesta OK
        SELECT 1 AS resultado;
    ELSE
        -- Ya existe diploma duplicado para ese estudiante
        SELECT 2 AS resultado;
    END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_BLOQUEAR_VAR_ETNICA`;
DELIMITER $$
CREATE PROCEDURE `SP_BLOQUEAR_VAR_ETNICA`(IN `dni_param` VARCHAR(20))
BEGIN
    -- Bloquea la edición después de que el estudiante guarda
    UPDATE estudiante 
    SET estado_var_etnica = 1
    WHERE Dni = dni_param;
    
    SELECT ROW_COUNT() as filas_afectadas;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_BUSCAR_PERSONA_POR_DOCUMENTO`;
DELIMITER $$
CREATE PROCEDURE `SP_BUSCAR_PERSONA_POR_DOCUMENTO`(IN `NRODOC` CHAR(20))
BEGIN
    SELECT
        expediente.Id_expediente,
        expediente.Id_cede,
        expediente.Dni,
        expediente.Id_escuela,
        expediente.Titulo_de,
        expediente.Grado_bachiller_de,
        expediente.Modalidad,
        expediente.Acto_academico,
        expediente.Acuerdo,
        expediente.Resolucion_rectoral_N,
        expediente.Expedicion,
        expediente.Libro,
        expediente.Folio,
        expediente.Registro,
        expediente.Archivo,
        expediente.Id_usuario,
        expediente.aumento,
        expediente.estado,
        expediente.created_at AS expe,
        DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
        expediente.updated_at,
        expediente.id_autoridad,
        expediente.doc_ncorrelativo,
        expediente.DET_ETNICA,
        expediente.COD_ETNIA,
        expediente.DET_LENGUA,
        expediente.COD_LENGUA,
        escuela_profesional.Nombre AS Escuela,
        escuela_profesional.Grado_academico,
        escuela_profesional.`Denominación_grado`,
        escuela_profesional.Cod_Escuela,
        escuela_profesional.Id_facultad,
        estudiante.Dni,
        estudiante.Codigo,
        CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
        estudiante.tipo_documento,
        estudiante.Nombres,
        estudiante.Apellido_paterno,
        estudiante.Apellido_materno,
        estudiante.Sexo,
        estudiante.Celular,
        estudiante.Direccion,
        estudiante.correo_personal,
        estudiante.correo_institucional,
        estudiante.Fecha_matricula,
        estudiante.Fecha_egreso,
        estudiante.Observaciones,
        cede.cede_nombre,
        facultad.Nombre AS Facultad,
        modalidad.Modo_obtencion,
        modalidad.Abreviatura_modo_estudio,
        modalidad.Modo_estudio,
        modalidad.Id_modalidad,
        modalidad.Trabajo_investigacion,
        modalidad.Turnitin,
        modalidad.Porcentaje,
        modalidad.Centro_investigacion,
        modalidad.Reglamento_metadado,
        modalidad.Fecha_matricula_modalidad,
        modalidad.Fecha_inicio_modalidad,
        modalidad.Fecha_fin_modalidad,
        modalidad.Modo_sustentacion,
        diploma.Id_Diploma,
        diploma.fecha_consejo_uni,
        diploma.fecha_firma,
        diploma.Resolucion_numero,
        diploma.fecha_resolucion,
        diploma.Diploma_numero,
        diploma.Registro_numero,
        diploma.Registro_libro,
        diploma.Registro_folio,
        diploma.Diploma_tipo_emitido,
        diploma.Nro_creditos,
        colacion.id_colacion,
        colacion.nombre_colacion,
        colacion.`fecha_colación`,
        autoridades.Autoridad_1,
        autoridades.Cargo_auto1,
        autoridades.Autoridad_2,
        autoridades.Cargo_auto2,
        autoridades.Autoridad_3,
        autoridades.Cargo_auto3
    FROM
        expediente
    INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
    INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
    INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
    INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
    INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
    INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
    INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
    INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad
    LEFT JOIN informe ON informe.id_informe = expediente.id_informe
    WHERE
        estudiante.Dni = NRODOC AND escuela_profesional.Grado_academico = 'BACHILLER'
    ORDER BY
        diploma.estado ASC,
        diploma.updated_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_NUMERITO`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_NUMERITO`()
SELECT MAX(id_informe) AS ultimo_id,
       (MAX(number_informe) + 1) AS siguiente_number_informe
FROM informe$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_NUMERITO_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_NUMERITO_POS`()
SELECT
informe_posgrado.id_informe,
informe_posgrado.number_informe
FROM
informe_posgrado$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_NUMERO_GENERAL`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_NUMERO_GENERAL`()
SELECT 
    MAX(diploma.Resolucion_numero) + 1 AS Resolucion,
    MAX(diploma.Diploma_numero) + 1 AS diploma,
    MAX(diploma.Registro_numero) + 1 AS registro,
    MAX(diploma.Registro_libro) AS libro,
    MAX(diploma.Registro_folio) AS folio,
    escuela_profesional.Grado_academico
FROM 
    diploma 
INNER JOIN 
    modalidad ON diploma.id_modalidad = modalidad.Id_modalidad 
INNER JOIN 
    expediente ON modalidad.Id_expediente = expediente.Id_expediente 
INNER JOIN 
    escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
WHERE 
    diploma.Diploma_numero > 100
    AND diploma.updated_at = (
        SELECT 
            MAX(d.updated_at) 
        FROM 
            diploma d
        INNER JOIN 
            modalidad m ON d.id_modalidad = m.Id_modalidad
        INNER JOIN 
            expediente e ON m.Id_expediente = e.Id_expediente
        INNER JOIN 
            escuela_profesional ep ON e.Id_escuela = ep.Id_escuela
        WHERE 
            d.Diploma_numero > 100
            AND ep.Grado_academico = 'BACHILLER'
    )
    AND escuela_profesional.Grado_academico = 'BACHILLER'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_NUMERO_GENERAL_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_NUMERO_GENERAL_POS`()
SELECT 
    MAX(diploma_posgrado.Resolucion_numero) + 1 AS Resolucion,
    MAX(diploma_posgrado.Diploma_numero) + 1 AS diploma,
    MAX(diploma_posgrado.Registro_numero) + 1 AS registro,
    MAX(diploma_posgrado.Registro_libro) AS libro,
    MAX(diploma_posgrado.Registro_folio) AS folio
FROM 
    diploma_posgrado
WHERE 
    diploma_posgrado.updated_at = (
        SELECT MAX(diploma_posgrado.updated_at) 
        FROM diploma_posgrado
				WHERE NOT diploma_posgrado.Diploma_numero=0
    )$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_NUMERO_GENERAL_TITULO`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_NUMERO_GENERAL_TITULO`()
SELECT 
    MAX(diploma.Resolucion_numero) + 1 AS Resolucion,
    MAX(diploma.Diploma_numero) + 1 AS diploma,
    MAX(diploma.Registro_numero) + 1 AS registro,
    MAX(diploma.Registro_libro) AS libro,
    MAX(diploma.Registro_folio) AS folio,
    escuela_profesional.Grado_academico
FROM 
    diploma 
INNER JOIN 
    modalidad ON diploma.id_modalidad = modalidad.Id_modalidad 
INNER JOIN 
    expediente ON modalidad.Id_expediente = expediente.Id_expediente 
INNER JOIN 
    escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
WHERE 
    diploma.Diploma_numero NOT IN (0, 1) 
    AND diploma.updated_at = (
        SELECT 
            MAX(d.updated_at) 
        FROM 
            diploma d
        INNER JOIN 
            modalidad m ON d.id_modalidad = m.Id_modalidad
        INNER JOIN 
            expediente e ON m.Id_expediente = e.Id_expediente
        INNER JOIN 
            escuela_profesional ep ON e.Id_escuela = ep.Id_escuela
        WHERE 
            d.Diploma_numero NOT IN (0, 1)
            AND ep.Grado_academico = 'TITULO'
    )
    AND escuela_profesional.Grado_academico = 'TITULO'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SEGUIMIENTO_GRADUADO`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SEGUIMIENTO_GRADUADO`(IN `DNI` CHAR(20))
SELECT
estudiante.Dni, 
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
	CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Completos
FROM
	estudiante
WHERE estudiante.Dni=DNI$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SEGUIMIENTO_GRADUADO_DETALLE`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SEGUIMIENTO_GRADUADO_DETALLE`(IN `CODIGO` CHAR(20))
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad AS Modo_obtencion,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado AS estadoexpediente,
expediente.created_at AS expe,
DATE_FORMAT(expediente.created_at, '%d-%m-%Y') AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,

escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,

estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,

cede.Id_cede,
cede.cede_nombre,

facultad.Nombre AS Facultad,

modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,

diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans,'años', diploma.mes_trans,'meses y', diploma.dia_trand,'días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
DATE_FORMAT(diploma.fecha_secreatria_general, '%d-%m-%Y') AS fecha_secretaria,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,

autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,

-- ===== COLACIÓN GENERAL =====
colacion.fecha_colación,
DATE_FORMAT(colacion.fecha_colación, '%d') AS dia,
CASE MONTH(colacion.fecha_colación)
    WHEN 1 THEN 'enero' WHEN 2 THEN 'febrero' WHEN 3 THEN 'marzo'
    WHEN 4 THEN 'abril' WHEN 5 THEN 'mayo' WHEN 6 THEN 'junio'
    WHEN 7 THEN 'julio' WHEN 8 THEN 'agosto' WHEN 9 THEN 'septiembre'
    WHEN 10 THEN 'octubre' WHEN 11 THEN 'noviembre' WHEN 12 THEN 'diciembre'
END AS mes,
DATE_FORMAT(colacion.fecha_colación, '%Y') AS año,
CONCAT(
    DATE_FORMAT(colacion.fecha_colación, '%d'), ' de ',
    CASE MONTH(colacion.fecha_colación)
        WHEN 1 THEN 'enero' WHEN 2 THEN 'febrero' WHEN 3 THEN 'marzo'
        WHEN 4 THEN 'abril' WHEN 5 THEN 'mayo' WHEN 6 THEN 'junio'
        WHEN 7 THEN 'julio' WHEN 8 THEN 'agosto' WHEN 9 THEN 'septiembre'
        WHEN 10 THEN 'octubre' WHEN 11 THEN 'noviembre' WHEN 12 THEN 'diciembre'
    END,
    ' del ', DATE_FORMAT(colacion.fecha_colación, '%Y')
) AS fecha_larga,

-- ===== CUSCO =====
colacion.fecha_cusco,
CONCAT(
    DATE_FORMAT(colacion.fecha_cusco, '%d'), ' de ',
    CASE MONTH(colacion.fecha_cusco)
        WHEN 1 THEN 'enero' WHEN 2 THEN 'febrero' WHEN 3 THEN 'marzo'
        WHEN 4 THEN 'abril' WHEN 5 THEN 'mayo' WHEN 6 THEN 'junio'
        WHEN 7 THEN 'julio' WHEN 8 THEN 'agosto' WHEN 9 THEN 'septiembre'
        WHEN 10 THEN 'octubre' WHEN 11 THEN 'noviembre' WHEN 12 THEN 'diciembre'
    END,
    ' del ', DATE_FORMAT(colacion.fecha_cusco, '%Y')
) AS fecha_larga_cusco,

-- ===== ANDAHUAYLAS =====
colacion.fecha_andahuaylas,
CONCAT(
    DATE_FORMAT(colacion.fecha_andahuaylas, '%d'), ' de ',
    CASE MONTH(colacion.fecha_andahuaylas)
        WHEN 1 THEN 'enero' WHEN 2 THEN 'febrero' WHEN 3 THEN 'marzo'
        WHEN 4 THEN 'abril' WHEN 5 THEN 'mayo' WHEN 6 THEN 'junio'
        WHEN 7 THEN 'julio' WHEN 8 THEN 'agosto' WHEN 9 THEN 'septiembre'
        WHEN 10 THEN 'octubre' WHEN 11 THEN 'noviembre' WHEN 12 THEN 'diciembre'
    END,
    ' del ', DATE_FORMAT(colacion.fecha_andahuaylas, '%Y')
) AS fecha_larga_andahuaylas

FROM expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN autoridades ON facultad.Cod_autoridad = autoridades.Cod_autoridad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion

WHERE estudiante.Dni = CODIGO
ORDER BY expediente.created_at ASC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SEGUIMIENTO_GRADUADO_DETALLE_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SEGUIMIENTO_GRADUADO_DETALLE_POSGRADO`(IN `CODIGO` CHAR(20))
SELECT
    estudiante_posgrado.Dni,
    estudiante_posgrado.Codigo,
    estudiante_posgrado.Nombres,
    estudiante_posgrado.Apellido_paterno,
    estudiante_posgrado.Apellido_materno,
    CONCAT_WS(' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno) AS Estudiante,
    estudiante_posgrado.Sexo,
    estudiante_posgrado.Celular,
    estudiante_posgrado.Direccion,
    estudiante_posgrado.Fecha_matricula,
    estudiante_posgrado.Fecha_egreso,
    estudiante_posgrado.correo_personal,
    estudiante_posgrado.correo_institucional,
    estudiante_posgrado.Observaciones,
    estudiante_posgrado.`Años_transcurridos`,
    estudiante_posgrado.Meses_transcurridos,
    estudiante_posgrado.Dias_transcurridos,
    estudiante_posgrado.id_usuario,
    estudiante_posgrado.updated_at,
    expediente_posgrado.Id_expediente,
    expediente_posgrado.Id_cede,
    expediente_posgrado.Dni,
    expediente_posgrado.Id_programa,
    expediente_posgrado.Grado_maestro_de,
    expediente_posgrado.Modalidad,
    expediente_posgrado.Acto_academico,
    expediente_posgrado.Acuerdo,
    expediente_posgrado.Resolucion_rectoral_N,
    expediente_posgrado.Expedicion,
    expediente_posgrado.Libro,
    expediente_posgrado.Folio,
    expediente_posgrado.Registro,
    expediente_posgrado.Archivo,
    expediente_posgrado.Id_usuario,
    expediente_posgrado.estado AS esta,
    expediente_posgrado.created_at AS expedicion_fecha,
    date_format(expediente_posgrado.created_at, "%d-%m-%Y") AS fecha_registro1,
    expediente_posgrado.updated_at,
    expediente_posgrado.id_autoridad,
    expediente_posgrado.doc_ncorrelativo,
    modalidad_posgrado.Id_modalidad,
    modalidad_posgrado.Modo_obtencion,
    modalidad_posgrado.Abreviatura_modo_estudio,
    modalidad_posgrado.Trabajo_investigacion,
    modalidad_posgrado.Modo_estudio,
    modalidad_posgrado.Turnitin,
    modalidad_posgrado.Porcentaje,
    modalidad_posgrado.Centro_investigacion,
    modalidad_posgrado.Reglamento_metadado,
    modalidad_posgrado.Proce_pais_ext,
    modalidad_posgrado.Proce_univ_ext,
    modalidad_posgrado.Proce_grado_ext,
    modalidad_posgrado.Fecha_matricula_modalidad,
    modalidad_posgrado.Fecha_inicio_modalidad,
    modalidad_posgrado.Fecha_fin_modalidad,
    modalidad_posgrado.Modo_sustentacion,
    modalidad_posgrado.Id_usuario,
    modalidad_posgrado.Id_expediente,
    modalidad_posgrado.created_at,
    date_format(modalidad_posgrado.created_at, "%d-%m-%Y") AS fecha_registro2,
    modalidad_posgrado.updated_at,
    diploma_posgrado.Id_Diploma,
    diploma_posgrado.fecha_consejo_uni,
    diploma_posgrado.fecha_firma,
    diploma_posgrado.Resolucion_numero,
    diploma_posgrado.fecha_resolucion,
    diploma_posgrado.Diploma_numero,
    diploma_posgrado.Registro_numero,
    diploma_posgrado.Registro_libro,
    diploma_posgrado.Registro_folio,
    diploma_posgrado.Diploma_tipo_emitido,
    diploma_posgrado.Fecha_inicio_tramite,
    diploma_posgrado.Fecha_finalizacion_tramite,
    diploma_posgrado.`años_trans`,
    diploma_posgrado.mes_trans,
    diploma_posgrado.dia_trand,
    CONCAT_WS(' ', diploma_posgrado.años_trans, ' años', diploma_posgrado.mes_trans, ' meses y', diploma_posgrado.dia_trand, ' días') AS tiempotrancurrido,
    diploma_posgrado.Nro_creditos,
    diploma_posgrado.Nro_oficio,
    diploma_posgrado.fecha_secreatria_general,
    diploma_posgrado.id_usuario,
    diploma_posgrado.id_modalidad,
    diploma_posgrado.id_colacion,
    diploma_posgrado.created_at,
    diploma_posgrado.updated_at,
    diploma_posgrado.estado AS ESTADO,
    cp.id_colacion,
    cp.`año`,
    cp.nombre_colacion,
    cp.`fecha_colación`,
    cp.fecha_consejo_uni,
    cp.fecha_firma_consejo,
    cp.fecha_resolucion,
    cp.numero_oficio,
    cp.estado,
    cp.created_at,
    cp.updated_at,
    programa_posgrado.Id_programa,
    programa_posgrado.Nombre AS posgrado,
    programa_posgrado.Grado_academico,
    programa_posgrado.Abreviatura_grado,
    programa_posgrado.`Denominación_grado`,
    programa_posgrado.Programa_estudio,
    programa_posgrado.Estado,
    programa_posgrado.Numero_creditos,
    programa_posgrado.id_autoridad,
    programa_posgrado.created_at,
    programa_posgrado.updated_at,
    autoridades.Cod_autoridad,
    autoridades.Autoridad_1,
    autoridades.Cargo_auto1,
    autoridades.Cargo_auto2,
    autoridades.Autoridad_2,
    autoridades.Autoridad_3,
    autoridades.Cargo_auto3,
    autoridades.created_at,
    autoridades.updated_at,
    autoridades.Id_empresa,
    autoridades.estado,
    cede.cede_nombre,
    cp.`fecha_colación`,
		DATE_FORMAT(cp.fecha_colación, '%d') AS dia,
        CASE MONTH(cp.fecha_colación)
            WHEN 1 THEN 'enero'
            WHEN 2 THEN 'febrero'
            WHEN 3 THEN 'marzo'
            WHEN 4 THEN 'abril'
            WHEN 5 THEN 'mayo'
            WHEN 6 THEN 'junio'
            WHEN 7 THEN 'julio'
            WHEN 8 THEN 'agosto'
            WHEN 9 THEN 'septiembre'
            WHEN 10 THEN 'octubre'
            WHEN 11 THEN 'noviembre'
            WHEN 12 THEN 'diciembre'
        END AS mes,
        DATE_FORMAT(cp.fecha_colación, '%Y') AS año,
        CONCAT(DATE_FORMAT(cp.fecha_colación, '%d'), ' de ', 
               CASE MONTH(cp.fecha_colación)
                   WHEN 1 THEN 'enero'
                   WHEN 2 THEN 'febrero'
                   WHEN 3 THEN 'marzo'
                   WHEN 4 THEN 'abril'
                   WHEN 5 THEN 'mayo'
                   WHEN 6 THEN 'junio'
                   WHEN 7 THEN 'julio'
                   WHEN 8 THEN 'agosto'
                   WHEN 9 THEN 'septiembre'
                   WHEN 10 THEN 'octubre'
                   WHEN 11 THEN 'noviembre'
                   WHEN 12 THEN 'diciembre'
               END, 
               ' del ', DATE_FORMAT(cp.fecha_colación, '%Y')) AS fecha_larga

FROM
    estudiante_posgrado
INNER JOIN expediente_posgrado ON estudiante_posgrado.Dni = expediente_posgrado.Dni
INNER JOIN modalidad_posgrado ON expediente_posgrado.Id_expediente = modalidad_posgrado.Id_expediente
INNER JOIN programa_posgrado ON expediente_posgrado.Id_programa = programa_posgrado.Id_programa
INNER JOIN diploma_posgrado ON modalidad_posgrado.Id_modalidad = diploma_posgrado.id_modalidad
INNER JOIN colacion_posgrado ON diploma_posgrado.id_colacion = colacion_posgrado.id_colacion
INNER JOIN cede ON expediente_posgrado.Id_cede = cede.Id_cede
INNER JOIN autoridades ON expediente_posgrado.id_autoridad = autoridades.Cod_autoridad
INNER JOIN colacion_posgrado cp ON diploma_posgrado.id_colacion = cp.id_colacion
WHERE
    estudiante_posgrado.Dni = CODIGO
ORDER BY
    expedicion_fecha asc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SEGUIMIENTO_GRADUADO_DETALLE_UNIFICADO`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SEGUIMIENTO_GRADUADO_DETALLE_UNIFICADO`(IN `CODIGO` CHAR(20))
BEGIN
    SELECT
        e.Id_expediente,
        e.Id_cede,
        e.Dni,
        e.Id_escuela,
        e.Titulo_de,
        e.Grado_bachiller_de,
        e.Modalidad,
        e.Acto_academico,
        e.Acuerdo,
        e.Resolucion_rectoral_N,
        e.Expedicion,
        e.Libro,
        e.Folio,
        e.Registro,
        e.Archivo,
        e.Id_usuario,
        e.estado AS estadoexpediente,
        e.created_at AS expe,
        DATE_FORMAT(e.created_at, "%d-%m-%Y") AS fecha_registro1,
        e.updated_at,
        e.doc_ncorrelativo,
        ep.Id_escuela,
        ep.Nombre AS Escuela,
        ep.Grado_academico,
        ep.Denominación_grado,
        ep.Cod_Escuela,
        ep.Id_facultad,
        est.Dni,
        est.Codigo,
        CONCAT_WS(' ', est.Nombres, est.Apellido_paterno, est.Apellido_materno) AS Estudiante,
        est.Nombres,
        est.Apellido_paterno,
        est.Apellido_materno,
        est.Sexo,
        est.Celular,
        est.Direccion,
        est.correo_personal,
        est.correo_institucional,
        est.Fecha_matricula,
        est.Fecha_egreso,
        est.Observaciones,
        c.Id_cede,
        c.cede_nombre,
        f.Nombre AS Facultad,
        m.Modo_obtencion,
        m.Abreviatura_modo_estudio,
        m.Modo_estudio,
        m.Id_usuario,
        m.Id_expediente,
        m.created_at,
        DATE_FORMAT(m.created_at, "%d-%m-%Y") AS fecha_registro2,
        m.Id_modalidad,
        m.Proce_insti_origen,
        m.Proce_titulo_peda,
        m.Proce_bachiller,
        m.Trabajo_investigacion,
        m.Turnitin,
        m.Porcentaje,
        m.Centro_investigacion,
        m.Reglamento_metadado,
        m.Fecha_matricula_modalidad,
        m.Fecha_inicio_modalidad,
        m.Fecha_fin_modalidad,
        m.Modo_sustentacion,
        d.Id_Diploma,
        d.fecha_consejo_uni,
        d.fecha_firma,
        d.Resolucion_numero,
        d.fecha_resolucion,
        d.Diploma_numero,
        d.Registro_numero,
        d.Registro_libro,
        d.Registro_folio,
        d.Diploma_tipo_emitido,
        d.Fecha_inicio_tramite,
        d.Fecha_finalizacion_tramite,
        d.años_trans,
        d.mes_trans,
        d.dia_trand,
        CONCAT_WS(' ', d.años_trans, ' años', d.mes_trans, ' meses y', d.dia_trand, ' días') AS tiempotrancurrido,
        d.Nro_creditos,
        d.Nro_oficio,
        d.fecha_secreatria_general,
        DATE_FORMAT(d.fecha_secreatria_general, "%d-%m-%Y") AS fecha_secretaria,
        d.id_usuario,
        d.id_modalidad,
        d.created_at,
        d.updated_at,
        d.estado,
        a.Autoridad_1,
        a.Cargo_auto1,
        a.Autoridad_2,
        a.Cargo_auto2,
        a.Autoridad_3,
        a.Cargo_auto3,
        colacion.fecha_colación,
        DATE_FORMAT(colacion.fecha_colación, '%d') AS dia,
        CASE MONTH(colacion.fecha_colación)
            WHEN 1 THEN 'enero'
            WHEN 2 THEN 'febrero'
            WHEN 3 THEN 'marzo'
            WHEN 4 THEN 'abril'
            WHEN 5 THEN 'mayo'
            WHEN 6 THEN 'junio'
            WHEN 7 THEN 'julio'
            WHEN 8 THEN 'agosto'
            WHEN 9 THEN 'septiembre'
            WHEN 10 THEN 'octubre'
            WHEN 11 THEN 'noviembre'
            WHEN 12 THEN 'diciembre'
        END AS mes,
        DATE_FORMAT(colacion.fecha_colación, '%Y') AS año,
        CONCAT(DATE_FORMAT(colacion.fecha_colación, '%d'), ' de ', 
               CASE MONTH(colacion.fecha_colación)
                   WHEN 1 THEN 'enero'
                   WHEN 2 THEN 'febrero'
                   WHEN 3 THEN 'marzo'
                   WHEN 4 THEN 'abril'
                   WHEN 5 THEN 'mayo'
                   WHEN 6 THEN 'junio'
                   WHEN 7 THEN 'julio'
                   WHEN 8 THEN 'agosto'
                   WHEN 9 THEN 'septiembre'
                   WHEN 10 THEN 'octubre'
                   WHEN 11 THEN 'noviembre'
                   WHEN 12 THEN 'diciembre'
               END, 
               ' del ', DATE_FORMAT(colacion.fecha_colación, '%Y')) AS fecha_larga,
        m.updated_at
    FROM
        expediente e
    INNER JOIN escuela_profesional ep ON e.Id_escuela = ep.Id_escuela
    INNER JOIN estudiante est ON e.Dni = est.Dni
    INNER JOIN cede c ON e.Id_cede = c.Id_cede
    INNER JOIN facultad f ON ep.Id_facultad = f.Cod_facultad
    INNER JOIN modalidad m ON e.Id_expediente = m.Id_expediente
    INNER JOIN diploma d ON m.Id_modalidad = d.id_modalidad
    INNER JOIN autoridades a ON f.Cod_autoridad = a.Cod_autoridad
    INNER JOIN colacion colacion ON d.id_colacion = colacion.id_colacion
    WHERE
        est.Dni = CODIGO

    UNION ALL

    SELECT
        ep.Id_expediente,
        ep.Id_cede,
        ep.Dni,
        ep.Id_programa,
        ep.Grado_maestro_de,
        ep.Modalidad,
        ep.Acto_academico,
        ep.Acuerdo,
        ep.Resolucion_rectoral_N,
        ep.Expedicion,
        ep.Libro,
        ep.Folio,
        ep.Registro,
        ep.Archivo,
        ep.Id_usuario,
        ep.estado AS esta,
        ep.created_at AS expedicion_fecha,
        DATE_FORMAT(ep.created_at, "%d-%m-%Y") AS fecha_registro1,
        ep.updated_at,
        ep.id_autoridad,
        ep.doc_ncorrelativo,
        mp.Id_modalidad,
        mp.Modo_obtencion,
        mp.Abreviatura_modo_estudio,
        mp.Trabajo_investigacion,
        mp.Modo_estudio,
        mp.Turnitin,
        mp.Porcentaje,
        mp.Centro_investigacion,
        mp.Reglamento_metadado,
        mp.Proce_pais_ext,
        mp.Proce_univ_ext,
        mp.Proce_grado_ext,
        mp.Fecha_matricula_modalidad,
        mp.Fecha_inicio_modalidad,
        mp.Fecha_fin_modalidad,
        mp.Modo_sustentacion,
        mp.Id_usuario,
        mp.Id_expediente,
        mp.created_at,
        DATE_FORMAT(mp.created_at, "%d-%m-%Y") AS fecha_registro2,
        mp.updated_at,
        dp.Id_Diploma,
        dp.fecha_consejo_uni,
        dp.fecha_firma,
        dp.Resolucion_numero,
        dp.fecha_resolucion,
        dp.Diploma_numero,
        dp.Registro_numero,
        dp.Registro_libro,
        dp.Registro_folio,
        dp.Diploma_tipo_emitido,
        dp.Fecha_inicio_tramite,
        dp.Fecha_finalizacion_tramite,
        dp.años_trans,
        dp.mes_trans,
        dp.dia_trand,
        CONCAT_WS(' ', dp.años_trans, ' años', dp.mes_trans, ' meses y', dp.dia_trand, ' días') AS tiempotrancurrido,
        dp.Nro_creditos,
        dp.Nro_oficio,
        dp.fecha_secreatria_general,
        dp.id_usuario,
        dp.id_modalidad,
        dp.id_colacion,
        dp.created_at,
        dp.updated_at,
        dp.estado AS ESTADO,
        cp.id_colacion,
        cp.`año`,
        cp.nombre_colacion,
        cp.fecha_colación,
        cp.fecha_consejo_uni,
        cp.fecha_firma_consejo,
        cp.fecha_resolucion,
        cp.numero_oficio,
        cp.estado,
        cp.created_at,
        cp.updated_at,
        pp.Id_programa,
        pp.Nombre AS posgrado,
        pp.Grado_academico,
        pp.Abreviatura_grado,
        pp.`Denominación_grado`,
        pp.Programa_estudio,
        pp.Estado,
        pp.Numero_creditos,
        pp.id_autoridad,
        pp.created_at,
        pp.updated_at,
        a.Cod_autoridad,
        a.Autoridad_1,
        a.Cargo_auto1,
        a.Autoridad_2,
        a.Autoridad_3,
        a.Cargo_auto3,
        a.created_at,
        a.updated_at,
        a.Id_empresa,
        a.estado,
        c.cede_nombre,
        cp.fecha_colación,
        DATE_FORMAT(cp.fecha_colación, '%d') AS dia,
        CASE MONTH(cp.fecha_colación)
            WHEN 1 THEN 'enero'
            WHEN 2 THEN 'febrero'
            WHEN 3 THEN 'marzo'
            WHEN 4 THEN 'abril'
            WHEN 5 THEN 'mayo'
            WHEN 6 THEN 'junio'
            WHEN 7 THEN 'julio'
            WHEN 8 THEN 'agosto'
            WHEN 9 THEN 'septiembre'
            WHEN 10 THEN 'octubre'
            WHEN 11 THEN 'noviembre'
            WHEN 12 THEN 'diciembre'
        END AS mes,
        DATE_FORMAT(cp.fecha_colación, '%Y') AS año,
        CONCAT(DATE_FORMAT(cp.fecha_colación, '%d'), ' de ', 
               CASE MONTH(cp.fecha_colación)
                   WHEN 1 THEN 'enero'
                   WHEN 2 THEN 'febrero'
                   WHEN 3 THEN 'marzo'
                   WHEN 4 THEN 'abril'
                   WHEN 5 THEN 'mayo'
                   WHEN 6 THEN 'junio'
                   WHEN 7 THEN 'julio'
                   WHEN 8 THEN 'agosto'
                   WHEN 9 THEN 'septiembre'
                   WHEN 10 THEN 'octubre'
                   WHEN 11 THEN 'noviembre'
                   WHEN 12 THEN 'diciembre'
               END, 
               ' del ', DATE_FORMAT(cp.fecha_colación, '%Y')) AS fecha_larga
    FROM
        expediente_posgrado ep
    INNER JOIN modalidad_posgrado mp ON ep.Id_expediente = mp.Id_expediente
    INNER JOIN diploma_posgrado dp ON mp.Id_modalidad = dp.id_modalidad
    INNER JOIN colacion_posgrado cp ON dp.id_colacion = cp.id_colacion
    INNER JOIN cede c ON ep.Id_cede = c.Id_cede
    INNER JOIN autoridades a ON ep.id_autoridad = a.Cod_autoridad
    INNER JOIN programa_posgrado pp ON ep.Id_programa = pp.Id_programa
    INNER JOIN estudiante est ON ep.Dni = est.Dni  -- Aquí se añade la tabla estudiante
    WHERE
        est.Dni = CODIGO;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SEGUIMIENTO_GRADUADO_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SEGUIMIENTO_GRADUADO_POSGRADO`(IN `DNI` CHAR(20))
SELECT
estudiante_posgrado.Dni, 
estudiante_posgrado.Nombres,
estudiante_posgrado.Apellido_paterno,
estudiante_posgrado.Apellido_materno,
	CONCAT_WS(' ',estudiante_posgrado.Nombres,estudiante_posgrado.Apellido_paterno,estudiante_posgrado.Apellido_materno) AS Completos
FROM
	estudiante_posgrado
WHERE estudiante_posgrado.Dni=DNI$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_AREA`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_AREA`()
SELECT
	area.area_cod, 
	area.area_nombre, 
	empleado.emple_nombre, 
	empleado.emple_apepat, 
	empleado.emple_apemat,
	CONCAT_WS(' ',empleado.emple_nombre,empleado.emple_apepat,empleado.emple_apemat) AS ENCARGADO

FROM
	area
	INNER JOIN
	usuario
	ON 
		area.area_cod = usuario.area_id
	INNER JOIN
	empleado
	ON 
		usuario.empleado_id = empleado.empleado_id
WHERE area.area_estado="ACTIVO"$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_AREA_SOLO`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_AREA_SOLO`()
SELECT
area.area_cod,area.area_nombre
FROM area
WHERE area_estado="ACTIVO"$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_AUTORIDAD`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_AUTORIDAD`()
SELECT
autoridades.Cod_autoridad,
autoridades.Autoridad_3
FROM
autoridades$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_AUTORIDAD_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_AUTORIDAD_POS`()
SELECT
autoridades.Cod_autoridad,
autoridades.Autoridad_3


FROM
autoridades
WHERE autoridades.Cargo_auto3='Director'
ORDER BY autoridades.created_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_CARRERASOLO`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_CARRERASOLO`()
SELECT
	escuela_profesional.Id_escuela,
		facultad.Nombre, 
	escuela_profesional.Nombre, 
	escuela_profesional.Cod_Escuela,
		escuela_profesional.Grado_academico
FROM
	escuela_profesional
	INNER JOIN
	facultad
	ON 
		escuela_profesional.Id_facultad = facultad.Cod_facultad
where escuela_profesional.`Grado_academico`='BACHILLER'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_CARRERASOLO_TI`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_CARRERASOLO_TI`()
SELECT
	escuela_profesional.Id_escuela,
		facultad.Nombre, 
	escuela_profesional.Nombre, 
	escuela_profesional.Cod_Escuela
FROM
	escuela_profesional
	INNER JOIN
	facultad
	ON 
		escuela_profesional.Id_facultad = facultad.Cod_facultad
		where escuela_profesional.`Grado_academico`='TITULO'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_CEDES`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_CEDES`()
SELECT
	cede.Id_cede, 
	cede.cede_nombre
FROM
	cede
	WHERE estado='ACTIVO'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_CEDES_TI`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_CEDES_TI`()
SELECT
	cede.Id_cede, 
	cede.cede_nombre
FROM
	cede
	WHERE estado='ACTIVO'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_COLACION`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_COLACION`()
BEGIN
  -- Configurar el idioma de las fechas a español
  SET lc_time_names = 'es_ES';
  
  SELECT
    colacion.id_colacion,
    DATE_FORMAT(colacion.`fecha_colación`, '%W, %d de %M de %Y') AS fecha_colacion_larga
  FROM
    colacion
  ORDER BY id_colacion DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_COLACION_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_COLACION_POSGRADO`()
BEGIN
    SET lc_time_names = 'es_ES';
    SELECT 
        id_colacion, 
        DATE_FORMAT(fecha_colación, '%W, %d de %M de %Y') as colacion 
    FROM colacion_posgrado 
    ORDER BY fecha_colación DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_EMPLEADO`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_EMPLEADO`()
SELECT
	empleado.empleado_id, 
	empleado.emple_nombre, 
	empleado.emple_apepat, 
	empleado.emple_apemat,
	CONCAT_WS(' ',emple_nombre,emple_apepat,emple_apemat)
FROM
	empleado
	WHERE empleado.emple_estatus="ACTIVO"$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_ESCUELAS`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_ESCUELAS`(IN `ID` INT)
SELECT
	escuela_profesional.Id_escuela,
		escuela_profesional.Nombre,  
	escuela_profesional.Cod_Escuela, 
	facultad.Cod_facultad
FROM
	escuela_profesional
	INNER JOIN
	facultad
	ON 
		escuela_profesional.Id_facultad = facultad.Cod_facultad
WHERE Cod_facultad= ID AND 	Grado_academico='BACHILLER'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_ESCUELAS_TITU`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_ESCUELAS_TITU`(IN `ID` INT)
SELECT
	escuela_profesional.Id_escuela,
		escuela_profesional.Nombre,  
	escuela_profesional.Cod_Escuela, 
	facultad.Cod_facultad
FROM
	escuela_profesional
	INNER JOIN
	facultad
	ON 
		escuela_profesional.Id_facultad = facultad.Cod_facultad
WHERE Cod_facultad= ID AND 	Grado_academico='TITULO'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_ESCUELA_BACH`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_ESCUELA_BACH`()
SELECT
	escuela_profesional.Id_escuela,
		escuela_profesional.Nombre,  
	escuela_profesional.Cod_Escuela, 
	facultad.Cod_facultad
FROM
	escuela_profesional
	INNER JOIN
	facultad
	ON 
		escuela_profesional.Id_facultad = facultad.Cod_facultad
WHERE	Grado_academico='BACHILLER'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_ESCUELA_TITU`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_ESCUELA_TITU`()
SELECT
	escuela_profesional.Id_escuela,
		escuela_profesional.Nombre,  
	escuela_profesional.Cod_Escuela, 
	facultad.Cod_facultad
FROM
	escuela_profesional
	INNER JOIN
	facultad
	ON 
		escuela_profesional.Id_facultad = facultad.Cod_facultad
WHERE	Grado_academico='TITULO'
ORDER BY Nombre ASC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_ESTUDIANTES`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_ESTUDIANTES`()
SELECT
	estudiante.Dni,
	CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno)AS Estudiante, 
	estudiante.Codigo, 
	estudiante.Nombres, 
	estudiante.Apellido_paterno, 
	estudiante.Apellido_materno
FROM
	estudiante
	ORDER BY created_at desc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_FACULTAD`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_FACULTAD`()
SELECT
	facultad.Cod_facultad, 
	facultad.Nombre, 
	autoridades.Autoridad_1, 
	autoridades.Autoridad_2, 
	autoridades.Autoridad_3
FROM
	facultad
	INNER JOIN
	autoridades
	ON 
		facultad.Cod_autoridad = autoridades.Cod_autoridad
WHERE NOT facultad.Nombre='DIRECCIÓN POSGRADO'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_CARGAR_SELECT_PROGRAMA`;
DELIMITER $$
CREATE PROCEDURE `SP_CARGAR_SELECT_PROGRAMA`()
SELECT
	programa_posgrado.Id_programa, 
	programa_posgrado.Nombre
FROM
	programa_posgrado$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_ELIMINAR_CEDE`;
DELIMITER $$
CREATE PROCEDURE `SP_ELIMINAR_CEDE`(IN `ID` INT)
DELETE FROM cede WHERE Id_cede=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_ELIMINAR_COLACION`;
DELIMITER $$
CREATE PROCEDURE `SP_ELIMINAR_COLACION`(IN `ID` INT)
DELETE FROM colacion WHERE colacion.id_colacion=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_ELIMINAR_REGISTRO_GENERAL`;
DELIMITER $$
CREATE PROCEDURE `SP_ELIMINAR_REGISTRO_GENERAL`(IN `DNI` CHAR(8))
DELETE FROM estudiante WHERE estudiante.Dni=DNI$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_ELIMINAR_REGISTRO_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_ELIMINAR_REGISTRO_POSGRADO`(IN `DNI` CHAR(8))
DELETE FROM estudiante_posgrado WHERE estudiante_posgrado.Dni=DNI$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_HABILITAR_EDICION_VAR_ETNICA`;
DELIMITER $$
CREATE PROCEDURE `SP_HABILITAR_EDICION_VAR_ETNICA`(IN `dni_param` VARCHAR(20))
BEGIN
    -- Permite al admin habilitar la edición nuevamente
    UPDATE estudiante 
    SET estado_var_etnica = 0
    WHERE Dni = dni_param;
    
    SELECT ROW_COUNT() as filas_afectadas;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_AREA`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_AREA`()
SELECT
	area.area_cod, 
	area.area_nombre,
	date_format(area_fecha_registro, "%d-%m-%Y - %H:%i:%s") as fecha_formateada,
	area.area_fecha_registro, 
	area.area_estado
FROM
	area
	ORDER BY area_nombre asc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_AUTORIDAD`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_AUTORIDAD`()
SELECT
autoridades.Cod_autoridad,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
autoridades.created_at,
autoridades.updated_at,
autoridades.Id_empresa,
autoridades.estado,
autoridades.genero1,
autoridades.genero2,
autoridades.genero3
FROM
autoridades$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_CARRERAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_CARRERAS`()
SELECT
escuela_profesional.Id_escuela,
escuela_profesional.Cod_Escuela,
escuela_profesional.Nombre,
escuela_profesional.Grado_academico,
escuela_profesional.Abreviatura_grado,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Programa_estudio,
escuela_profesional.Numero_creditos,
escuela_profesional.Id_facultad,
escuela_profesional.created_at,
escuela_profesional.updated_at,
escuela_profesional.Estado,
facultad.Nombre AS Facultad

FROM
escuela_profesional
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
ORDER BY `Denominación_grado` DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_CEDES`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_CEDES`()
SELECT
	cede.Id_cede, 
	cede.cede_nombre, 
	cede.descripcion, 
	cede.estado, 
	cede.created_at,
	date_format(created_at, "%d-%m-%Y - %H:%i:%s") as fecha_formateada ,
	cede.updated_at
FROM
	cede$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_COLACION`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_COLACION`()
SELECT
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
date_format(fecha_colación, "%d-%m-%Y") as fechacolacion,

colacion.`fecha_cusco`,
date_format(fecha_cusco, "%d-%m-%Y") as fechacusco,

colacion.`fecha_andahuaylas`,
date_format(fecha_andahuaylas, "%d-%m-%Y") as fechaandahuaylas,

colacion.`fecha_colación`,
date_format(fecha_colación, "%d-%m-%Y") as fechacolacion,

colacion.fecha_consejo_uni,
date_format(fecha_consejo_uni, "%d-%m-%Y") as fechaconsejouni,

colacion.fecha_firma_consejo,
date_format(fecha_firma_consejo, "%d-%m-%Y") as fechafirmaconsejo,

colacion.fecha_resolucion,
date_format(fecha_resolucion, "%d-%m-%Y") as fecharesolucion,

colacion.numero_oficio,
colacion.estado,

colacion.created_at,
colacion.updated_at
FROM
colacion
ORDER BY `fecha_colación` desc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_COLACION_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_COLACION_POS`()
SELECT
	colacion_posgrado.id_colacion, 
	colacion_posgrado.`año`, 
	colacion_posgrado.nombre_colacion, 
	colacion_posgrado.`fecha_colación`,
	date_format(fecha_colación, "%d-%m-%Y") as fechacolacion,
 
	colacion_posgrado.fecha_consejo_uni, 
	date_format(fecha_consejo_uni, "%d-%m-%Y") as fechaconsejouni,

	colacion_posgrado.fecha_firma_consejo, 
	date_format(fecha_firma_consejo, "%d-%m-%Y") as fechafirmaconsejo,

	colacion_posgrado.numero_oficio, 
	colacion_posgrado.fecha_resolucion, 
	date_format(fecha_resolucion, "%d-%m-%Y") as fecharesolucion,

	colacion_posgrado.estado, 
	colacion_posgrado.created_at, 
	colacion_posgrado.updated_at
FROM
	colacion_posgrado
ORDER BY `fecha_colación` desc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_DIPLOMA_BACHILLER_FECHAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_DIPLOMA_BACHILLER_FECHAS`(IN `FECHAINI` DATE, IN `FECHAFI` DATE)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'BACHILLER' AND diploma.estado = 'CON DIPLOMA' AND DATE(diploma.created_at) BETWEEN FECHAINI AND FECHAFI
ORDER BY
    diploma.estado, diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_DIPLOMA_FECHAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_DIPLOMA_FECHAS`(IN `FECHAINI` DATE, IN `FECHAFI` DATE)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'TITULO'
    AND diploma.estado = 'CON DIPLOMA'
    AND DATE(diploma.created_at) BETWEEN FECHAINI AND FECHAFI
ORDER BY
    diploma.estado,
    diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_EMPLEADO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_EMPLEADO`()
SELECT
	empleado.empleado_id, 
	empleado.emple_nombre, 
	empleado.emple_apepat, 
	empleado.emple_apemat, 
	empleado.emple_fechanacimiento, 
	empleado.emple_nrodocumento, 
	empleado.emple_movil,
	empleado.empl_modalidad,
	empleado.emple_email, 
	empleado.emple_estatus, 
	empleado.emple_direccion, 
	empleado.empl_fotoperfil,
	CONCAT_WS(' ',emple_nombre,emple_apepat,emple_apemat)as empleado
FROM
	empleado$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_EMPRESA`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_EMPRESA`()
SELECT empresa_id,emp_razon,emp_email,emp_cod,emp_telefono,emp_direccion,emp_logo
FROM empresa$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_ESTUDIANTES`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_ESTUDIANTES`()
SELECT
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,	
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.Fecha_matricula,
DATE_FORMAT(Fecha_matricula, "%d-%m-%Y")as fecha_matricula_n,
DATE_FORMAT(Fecha_egreso, "%d-%m-%Y")as fecha_egreso_n,
CONCAT_WS(' ',Años_transcurridos,' años',Meses_transcurridos,' meses y',Dias_transcurridos,' días')as tiempotrancurrido,
estudiante.Fecha_egreso,
estudiante.`Años_transcurridos`,
estudiante.Meses_transcurridos,
estudiante.Dias_transcurridos,
estudiante.id_usuario,
estudiante.created_at,
estudiante.updated_at,
estudiante.foto_pasaporte,
estudiante.estado_var_etnica

FROM
estudiante
ORDER BY created_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_ESTUDIANTES_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_ESTUDIANTES_POS`()
SELECT
    estudiante_posgrado.tipo_documento,
    estudiante_posgrado.Dni,
    estudiante_posgrado.Codigo,
    estudiante_posgrado.Nombres,
    estudiante_posgrado.Apellido_paterno,
    estudiante_posgrado.Apellido_materno,
    CONCAT_WS(' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno) AS Estudiante,
    estudiante_posgrado.Sexo,
    estudiante_posgrado.Celular,
    estudiante_posgrado.Direccion,
    estudiante_posgrado.correo_personal,
    estudiante_posgrado.correo_institucional,
    estudiante_posgrado.Posgrado,
    estudiante_posgrado.foto_pasaporte,
    estudiante_posgrado.declaracion_etnica_pdf,
    estudiante_posgrado.DET_ETNICA,
    estudiante_posgrado.COD_ETNIA,
    estudiante_posgrado.DET_LENGUA,
    estudiante_posgrado.COD_LENGUA,
    estudiante_posgrado.Fecha_matricula,
    DATE_FORMAT(estudiante_posgrado.Fecha_matricula, "%d-%m-%Y") as fecha_matricula_n,
    estudiante_posgrado.Fecha_egreso,
    DATE_FORMAT(estudiante_posgrado.Fecha_egreso, "%d-%m-%Y") as fecha_egreso_n,
    CONCAT_WS(' ', 
        estudiante_posgrado.Años_transcurridos, ' años, ', 
        estudiante_posgrado.Meses_transcurridos, ' meses y ', 
        estudiante_posgrado.Dias_transcurridos, ' días') as tiempotrancurrido,
    estudiante_posgrado.id_usuario,
    estudiante_posgrado.created_at,
    estudiante_posgrado.updated_at,
    estudiante_posgrado.foto_pasaporte,
    estudiante_posgrado.estado_var_etnica

FROM
    estudiante_posgrado
ORDER BY 
    estudiante_posgrado.created_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_EXPEDIENTE_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_EXPEDIENTE_BACHILLER`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
autoridades.Cod_autoridad
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad 
WHERE
escuela_profesional.Grado_academico = 'BACHILLER'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_EXPEDIENTE_BACHILLER2`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_EXPEDIENTE_BACHILLER2`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
autoridades.Cod_autoridad
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad 
WHERE
	Grado_academico = 'BACHILLER' AND expediente.estado='PENDIENTE'
	ORDER BY created_at desc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_EXPEDIENTE_BACHILLER_FECHAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_EXPEDIENTE_BACHILLER_FECHAS`(IN `FECHAINI` DATE, IN `FECHAFI` DATE)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
autoridades.Cod_autoridad
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad 

  WHERE escuela_profesional.Grado_academico='BACHILLER' AND expediente.created_at BETWEEN FECHAINI AND FECHAFI
	ORDER BY created_at desc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_EXPEDIENTE_MODALIDAD_FECHAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_EXPEDIENTE_MODALIDAD_FECHAS`(IN `FECHAINICIO` DATE, IN `FECHAFIN` DATE)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
date_format(modalidad.created_at, "%d-%m-%Y") AS fecha_registro1,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
WHERE escuela_profesional.Grado_academico='BACHILLER' AND modalidad.created_at BETWEEN FECHAINICIO AND FECHAFIN AND modalidad.lleno=0
ORDER BY
	modalidad.created_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_EXPEDIENTE_TITULADO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_EXPEDIENTE_TITULADO`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
autoridades.Cod_autoridad
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad 
WHERE
	Grado_academico = 'TITULO'

	ORDER BY created_at desc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_EXPEDIENTE_TITULADO_FECHAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_EXPEDIENTE_TITULADO_FECHAS`(IN `FECHAINI` DATE, IN `FECHAFI` DATE)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
autoridades.Cod_autoridad
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad 

  WHERE escuela_profesional.Grado_academico='TITULO' AND expediente.created_at BETWEEN FECHAINI AND FECHAFI
	ORDER BY created_at desc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_EXPEDIENTE_TITULO2`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_EXPEDIENTE_TITULO2`()
SELECT
	expediente.Id_expediente, 
	expediente.Id_cede, 
	expediente.Dni, 
	expediente.Id_escuela, 
	expediente.Titulo_de, 
	expediente.Grado_bachiller_de, 
	expediente.Modalidad, 
	expediente.Acto_academico, 
	expediente.Acuerdo, 
	expediente.Resolucion_rectoral_N, 
	expediente.Expedicion, 
	expediente.Libro, 
	expediente.Folio, 
	expediente.Registro, 
	expediente.Archivo, 
	expediente.Id_usuario, 
	expediente.estado, 
	expediente.created_at, 
	date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1, 
	expediente.updated_at, 
	expediente.doc_ncorrelativo, 
	escuela_profesional.Id_escuela, 
	escuela_profesional.Nombre AS Escuela, 
	escuela_profesional.Grado_academico, 
	escuela_profesional.`Denominación_grado`, 
	escuela_profesional.Grado_academico, 
	escuela_profesional.Cod_Escuela, 
	escuela_profesional.Id_facultad, 
estudiante.tipo_documento,
	estudiante.Dni, 
	estudiante.Codigo, 
	CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante, 
	estudiante.Nombres, 
	estudiante.Apellido_paterno, 
	estudiante.Apellido_materno, 
	estudiante.Sexo, 
	cede.Id_cede, 
	cede.cede_nombre, 
	facultad.Nombre AS Facultad, 
	autoridades.Cod_autoridad, 
	autoridades.Autoridad_1, 
	autoridades.Autoridad_2, 
	autoridades.Autoridad_3, 
	autoridades.Cargo_auto2, 
	autoridades.Cargo_auto3, 
	autoridades.Cargo_auto1
FROM
	expediente
	INNER JOIN
	escuela_profesional
	ON 
		expediente.Id_escuela = escuela_profesional.Id_escuela
	INNER JOIN
	estudiante
	ON 
		expediente.Dni = estudiante.Dni
	INNER JOIN
	cede
	ON 
		expediente.Id_cede = cede.Id_cede
	INNER JOIN
	facultad
	ON 
		escuela_profesional.Id_facultad = facultad.Cod_facultad
	INNER JOIN
	autoridades
	ON 
		facultad.Cod_autoridad = autoridades.Cod_autoridad
WHERE
	Grado_academico = 'TITULO' AND expediente.estado='PENDIENTE'
	ORDER BY created_at desc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_FACULTAD`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_FACULTAD`()
SELECT
facultad.Cod_facultad,
facultad.Nombre,
facultad.estado,
facultad.Cod_autoridad,
facultad.created_at,
facultad.updated_at,
autoridades.Autoridad_3
FROM
facultad
INNER JOIN autoridades ON facultad.Cod_autoridad = autoridades.Cod_autoridad$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_BACHI_COLA`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_BACHI_COLA`(IN `ID` INT)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
expediente.fecha_validacion,
DATE_FORMAT(expediente.fecha_validacion, "%d-%m-%Y - %H:%i:%s") AS fecha_vali,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.ciclo_tesis,

modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'BACHILLER' AND diploma.estado = 'CON DIPLOMA' AND colacion.id_colacion=ID
ORDER BY
    diploma.estado, diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_BACHI_FECHAS_CEDE`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_BACHI_FECHAS_CEDE`(IN `FECHAINI` DATE, IN `FECHAFI` DATE, IN `ID` INT)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'BACHILLER' AND diploma.estado = 'CON DIPLOMA' AND DATE(diploma.created_at) BETWEEN FECHAINI AND FECHAFI AND cede.Id_cede=ID
ORDER BY
    diploma.estado, diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_COLA`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_COLA`(IN `ID` INT)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
expediente.fecha_validacion,
DATE_FORMAT(expediente.fecha_validacion, "%d-%m-%Y - %H:%i:%s") AS fecha_vali,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'TITULO'
    AND diploma.estado = 'CON DIPLOMA'
    AND colacion.id_colacion=ID
ORDER BY
    diploma.estado,
    diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_FECHAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_FECHAS`(IN `FECHAINI` DATE, IN `FECHAFI` DATE)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.aumento,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,

expediente.fecha_validacion,
DATE_FORMAT(expediente.fecha_validacion, "%d-%m-%Y - %H:%i:%s") AS fecha_vali,

expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
  date_format( expediente.created_at, "%d-%m-%Y - %H:%i:%s" ) AS fecha_registro1, 
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe


  WHERE escuela_profesional.Grado_academico='TITULO' AND DATE(expediente.created_at) BETWEEN FECHAINI AND FECHAFI

ORDER BY
	 diploma.estado,diploma.updated_at  desc$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_FECHAS_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_FECHAS_BACHILLER`(IN `FECHAINI` DATE, IN `FECHAFI` DATE)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.aumento,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
expediente.fecha_validacion,
DATE_FORMAT(expediente.fecha_validacion, "%d-%m-%Y - %H:%i:%s") AS fecha_vali,

expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
  date_format( expediente.created_at, "%d-%m-%Y - %H:%i:%s" ) AS fecha_registro1, 
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.ciclo_tesis,

modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'BACHILLER' 
    AND DATE(expediente.created_at) BETWEEN FECHAINI AND FECHAFI
ORDER BY
diploma.estado ASC,
diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_FECHAS_BACHILLER_SECRE`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_FECHAS_BACHILLER_SECRE`(IN `FECHAINI` DATE, IN `FECHAFIN` DATE, IN `SED` INT)
BEGIN
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.aumento,
expediente.fecha_validacion,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
  date_format( expediente.created_at, "%d-%m-%Y - %H:%i:%s" ) AS fecha_registro1, 
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe


WHERE
escuela_profesional.Grado_academico = 'BACHILLER' AND
expediente.created_at BETWEEN FECHAINI AND FECHAFIN AND
expediente.Id_cede = SED
ORDER BY
diploma.estado ASC,
diploma.updated_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_FECHAS_SECRE`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_FECHAS_SECRE`(IN `FECHAINI` DATE, IN `FECHAFIN` DATE, IN `SED` INT)
BEGIN
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.aumento,
expediente.fecha_validacion,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
  date_format( expediente.created_at, "%d-%m-%Y - %H:%i:%s" ) AS fecha_registro1, 
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe


  WHERE escuela_profesional.Grado_academico='TITULO' AND expediente.created_at BETWEEN FECHAINI AND FECHAFIN AND expediente.Id_cede=SED
ORDER BY
	 diploma.estado,diploma.updated_at  desc;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_POSGRADO_COLACION`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_POSGRADO_COLACION`(IN `ID_COLACION` INT)
BEGIN
SELECT
    empresa.emp_cod,
    empresa.emp_razon,
    programa_posgrado.Nombre as posgrado,
    estudiante_posgrado.Apellido_paterno,
    estudiante_posgrado.Apellido_materno,
    estudiante_posgrado.Nombres,
    estudiante_posgrado.Sexo,
    estudiante_posgrado.Dni,
    estudiante_posgrado.Fecha_matricula,
    estudiante_posgrado.Fecha_egreso,
    programa_posgrado.Abreviatura_grado,
    programa_posgrado.`Denominación_grado`,
    programa_posgrado.Grado_academico,
    programa_posgrado.Programa_estudio,
    programa_posgrado.Numero_creditos,
    expediente_posgrado.Modalidad,
    estudiante_posgrado.DET_ETNICA,
    estudiante_posgrado.COD_ETNIA,
    estudiante_posgrado.DET_LENGUA,
    estudiante_posgrado.COD_LENGUA,
    modalidad_posgrado.Modo_estudio,
    modalidad_posgrado.Reglamento_metadado,
    modalidad_posgrado.Trabajo_investigacion,
    diploma_posgrado.Fecha_inicio_tramite,
    modalidad_posgrado.Turnitin,
    modalidad_posgrado.Porcentaje,
    modalidad_posgrado.Centro_investigacion,
    diploma_posgrado.Resolucion_numero,
    diploma_posgrado.fecha_firma,
    diploma_posgrado.fecha_resolucion,
    diploma_posgrado.Diploma_numero,
    diploma_posgrado.Diploma_tipo_emitido,
    diploma_posgrado.Registro_libro,
    diploma_posgrado.Registro_folio,
    diploma_posgrado.Registro_numero,
    autoridades.Cargo_auto1,
    autoridades.Autoridad_1,
    autoridades.Cargo_auto2,
    autoridades.Autoridad_2,
    autoridades.Cargo_auto3,
    autoridades.Autoridad_3,
    modalidad_posgrado.Proce_pais_ext,
    modalidad_posgrado.Proce_univ_ext,
    modalidad_posgrado.Proce_grado_ext,
    diploma_posgrado.Nro_oficio,
    modalidad_posgrado.Fecha_matricula_modalidad,
    modalidad_posgrado.Fecha_inicio_modalidad,
    modalidad_posgrado.Fecha_fin_modalidad,
    modalidad_posgrado.Modo_sustentacion,
    CONCAT_WS(' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno) AS Estudiante, 
    diploma_posgrado.estado AS ESTADO,
    expediente_posgrado.Archivo,
    date_format( diploma_posgrado.fecha_resolucion, "%d-%m-%Y" ) AS fecha_registro2,
    date_format( diploma_posgrado.fecha_firma, "%d-%m-%Y" ) AS fecha_registro3,
    estudiante_posgrado.tipo_documento,
    estudiante_posgrado.Codigo,
    estudiante_posgrado.Celular,
    estudiante_posgrado.Direccion,
    estudiante_posgrado.correo_personal,
    estudiante_posgrado.correo_institucional,
    estudiante_posgrado.Observaciones,
    expediente_posgrado.Id_expediente,
        date_format( expediente_posgrado.created_at, "%d-%m-%Y - %H:%i:%s" ) AS fecha_registro1, 

    modalidad_posgrado.Id_modalidad,
    diploma_posgrado.Id_Diploma
FROM
    estudiante_posgrado
INNER JOIN expediente_posgrado ON expediente_posgrado.Dni = estudiante_posgrado.Dni
INNER JOIN programa_posgrado ON expediente_posgrado.Id_programa = programa_posgrado.Id_programa
INNER JOIN modalidad_posgrado ON modalidad_posgrado.Id_expediente = expediente_posgrado.Id_expediente
INNER JOIN diploma_posgrado ON diploma_posgrado.id_modalidad = modalidad_posgrado.Id_modalidad
INNER JOIN colacion_posgrado ON diploma_posgrado.id_colacion = colacion_posgrado.id_colacion
INNER JOIN autoridades ON expediente_posgrado.id_autoridad = autoridades.Cod_autoridad
INNER JOIN empresa ON autoridades.Id_empresa = empresa.empresa_id
WHERE
    colacion_posgrado.id_colacion = ID_COLACION
ORDER BY
    diploma_posgrado.estado ASC, 
    diploma_posgrado.updated_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_POSGRADO_COLACION_SUNEDU`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_POSGRADO_COLACION_SUNEDU`(IN `ID_COLACION` INT)
BEGIN
SELECT
    empresa.emp_cod,
    empresa.emp_razon,
    programa_posgrado.Nombre as posgrado,
    estudiante_posgrado.Apellido_paterno,
    estudiante_posgrado.Apellido_materno,
    estudiante_posgrado.Nombres,
    estudiante_posgrado.Sexo,
    estudiante_posgrado.Dni,
    estudiante_posgrado.Fecha_matricula,
    estudiante_posgrado.Fecha_egreso,
    programa_posgrado.Abreviatura_grado,
    programa_posgrado.`Denominación_grado`,
    programa_posgrado.Grado_academico,
    programa_posgrado.Programa_estudio,
    programa_posgrado.Numero_creditos,
    expediente_posgrado.Modalidad,
    estudiante_posgrado.DET_ETNICA,
    estudiante_posgrado.COD_ETNIA,
    estudiante_posgrado.DET_LENGUA,
    estudiante_posgrado.COD_LENGUA,
    modalidad_posgrado.Modo_estudio,
    modalidad_posgrado.Reglamento_metadado,
    modalidad_posgrado.Trabajo_investigacion,
    diploma_posgrado.Fecha_inicio_tramite,
    modalidad_posgrado.Turnitin,
    modalidad_posgrado.Porcentaje,
    modalidad_posgrado.Centro_investigacion,
    diploma_posgrado.Resolucion_numero,
    diploma_posgrado.fecha_firma,
    diploma_posgrado.fecha_resolucion,
    diploma_posgrado.Diploma_numero,
    diploma_posgrado.Diploma_tipo_emitido,
    diploma_posgrado.Registro_libro,
    diploma_posgrado.Registro_folio,
    diploma_posgrado.Registro_numero,
    autoridades.Cargo_auto1,
    autoridades.Autoridad_1,
    autoridades.Cargo_auto2,
    autoridades.Autoridad_2,
    autoridades.Cargo_auto3,
    autoridades.Autoridad_3,
    modalidad_posgrado.Proce_pais_ext,
    modalidad_posgrado.Proce_univ_ext,
    modalidad_posgrado.Proce_grado_ext,
    diploma_posgrado.Nro_oficio,
    modalidad_posgrado.Fecha_matricula_modalidad,
    modalidad_posgrado.Fecha_inicio_modalidad,
    modalidad_posgrado.Fecha_fin_modalidad,
    modalidad_posgrado.Modo_sustentacion,
    CONCAT_WS(' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno) AS Estudiante, 
    diploma_posgrado.estado AS ESTADO,
    expediente_posgrado.Archivo,
    date_format( diploma_posgrado.fecha_resolucion, "%d-%m-%Y" ) AS fecha_registro2,
    date_format( diploma_posgrado.fecha_firma, "%d-%m-%Y" ) AS fecha_registro3,
    estudiante_posgrado.tipo_documento,
    estudiante_posgrado.Codigo,
    estudiante_posgrado.Celular,
    estudiante_posgrado.Direccion,
    estudiante_posgrado.correo_personal,
    estudiante_posgrado.correo_institucional,
    estudiante_posgrado.Observaciones,
    expediente_posgrado.Id_expediente,
    modalidad_posgrado.Id_modalidad,
    diploma_posgrado.Id_Diploma
FROM
    estudiante_posgrado
INNER JOIN expediente_posgrado ON expediente_posgrado.Dni = estudiante_posgrado.Dni
INNER JOIN programa_posgrado ON expediente_posgrado.Id_programa = programa_posgrado.Id_programa
INNER JOIN modalidad_posgrado ON modalidad_posgrado.Id_expediente = expediente_posgrado.Id_expediente
INNER JOIN diploma_posgrado ON diploma_posgrado.id_modalidad = modalidad_posgrado.Id_modalidad
INNER JOIN colacion_posgrado ON diploma_posgrado.id_colacion = colacion_posgrado.id_colacion
INNER JOIN autoridades ON expediente_posgrado.id_autoridad = autoridades.Cod_autoridad
INNER JOIN empresa ON autoridades.Id_empresa = empresa.empresa_id
WHERE
    colacion_posgrado.id_colacion = ID_COLACION
    AND diploma_posgrado.estado = 'CON DIPLOMA'
ORDER BY
    diploma_posgrado.updated_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_POSGRADO_FECHAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_POSGRADO_FECHAS`(IN `FECHAINI` DATE, IN `FECHAFI` DATE)
SELECT
	estudiante_posgrado.tipo_documento,
	estudiante_posgrado.Dni, 
	estudiante_posgrado.Codigo, 
	estudiante_posgrado.Nombres, 
	estudiante_posgrado.Apellido_paterno, 
	estudiante_posgrado.Apellido_materno, 
	CONCAT_WS( ' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno ) AS Estudiante, 
	estudiante_posgrado.Sexo, 
	estudiante_posgrado.Celular, 
	estudiante_posgrado.Direccion, 
	estudiante_posgrado.Fecha_matricula, 
	estudiante_posgrado.Fecha_egreso, 
	estudiante_posgrado.correo_personal, 
	estudiante_posgrado.correo_institucional, 
	estudiante_posgrado.Observaciones, 
	estudiante_posgrado.`Años_transcurridos`, 
	estudiante_posgrado.Meses_transcurridos, 
	estudiante_posgrado.Dias_transcurridos, 
	estudiante_posgrado.id_usuario, 
	estudiante_posgrado.updated_at, 
	expediente_posgrado.Id_expediente, 
	expediente_posgrado.Id_cede, 
	expediente_posgrado.Dni, 
	expediente_posgrado.Id_programa, 
	expediente_posgrado.Grado_maestro_de, 
	expediente_posgrado.Modalidad, 
	expediente_posgrado.Acto_academico, 
	expediente_posgrado.Acuerdo, 
	expediente_posgrado.Resolucion_rectoral_N, 
	expediente_posgrado.Expedicion, 
	expediente_posgrado.Libro, 
	expediente_posgrado.Folio, 
	expediente_posgrado.Registro, 
	expediente_posgrado.Archivo, 
	expediente_posgrado.Id_usuario, 
	expediente_posgrado.estado, 
    	expediente_posgrado.DET_ETNICA,
    expediente_posgrado.COD_ETNIA,
    expediente_posgrado.DET_LENGUA,
    expediente_posgrado.COD_LENGUA,
	expediente_posgrado.created_at AS expedicion_fecha, 
	date_format( expediente_posgrado.created_at, "%d-%m-%Y - %H:%i:%s" ) AS fecha_registro1, 
	expediente_posgrado.updated_at, 
	expediente_posgrado.id_autoridad, 
	expediente_posgrado.doc_ncorrelativo, 
	modalidad_posgrado.Id_modalidad, 
	modalidad_posgrado.Modo_obtencion, 
	modalidad_posgrado.Abreviatura_modo_estudio, 
	modalidad_posgrado.Trabajo_investigacion, 
	modalidad_posgrado.Modo_estudio, 
	modalidad_posgrado.Turnitin, 
	modalidad_posgrado.Porcentaje, 
	modalidad_posgrado.Centro_investigacion, 
	modalidad_posgrado.Reglamento_metadado, 
	modalidad_posgrado.Proce_pais_ext, 
	modalidad_posgrado.Proce_univ_ext, 
	modalidad_posgrado.Proce_grado_ext, 
	modalidad_posgrado.Fecha_matricula_modalidad, 
	modalidad_posgrado.Fecha_inicio_modalidad, 
	modalidad_posgrado.Fecha_fin_modalidad, 
	modalidad_posgrado.Modo_sustentacion, 
	modalidad_posgrado.Id_usuario, 
	modalidad_posgrado.Id_expediente, 
	modalidad_posgrado.created_at, 
	date_format( modalidad_posgrado.created_at, "%d-%m-%Y" ) AS fecha_registro2, 
	modalidad_posgrado.updated_at, 
	diploma_posgrado.Id_Diploma, 
	diploma_posgrado.fecha_consejo_uni, 
	diploma_posgrado.fecha_firma, 
	diploma_posgrado.Resolucion_numero, 
	diploma_posgrado.fecha_resolucion, 
	diploma_posgrado.Diploma_numero, 
	diploma_posgrado.Registro_numero, 
	diploma_posgrado.Registro_libro, 
	diploma_posgrado.Registro_folio, 
	diploma_posgrado.Diploma_tipo_emitido, 
	diploma_posgrado.Fecha_inicio_tramite, 
	diploma_posgrado.Fecha_finalizacion_tramite, 
	diploma_posgrado.`años_trans`, 
	diploma_posgrado.mes_trans, 
	diploma_posgrado.dia_trand, 
	CONCAT_WS( ' ', diploma_posgrado.años_trans, ' años', diploma_posgrado.mes_trans, ' meses y', diploma_posgrado.dia_trand, ' días' ) AS tiempotrancurrido, 
	diploma_posgrado.Nro_creditos, 
	diploma_posgrado.Nro_oficio, 
	diploma_posgrado.fecha_secreatria_general, 
	diploma_posgrado.id_usuario, 
	diploma_posgrado.id_modalidad, 
	diploma_posgrado.id_colacion, 
	diploma_posgrado.created_at, 
	diploma_posgrado.updated_at, 
	diploma_posgrado.estado AS ESTADO,
	diploma_posgrado.estado_diploma_escaneo,
	diploma_posgrado.diploma_escaneado, 
	colacion_posgrado.id_colacion, 
	colacion_posgrado.`año`, 
	colacion_posgrado.nombre_colacion, 
	colacion_posgrado.`fecha_colación`, 
	colacion_posgrado.fecha_consejo_uni, 
	colacion_posgrado.fecha_firma_consejo, 
	colacion_posgrado.fecha_resolucion, 
	colacion_posgrado.numero_oficio, 
	colacion_posgrado.estado, 
	colacion_posgrado.created_at, 
	colacion_posgrado.updated_at, 
	programa_posgrado.Id_programa, 
	programa_posgrado.Nombre AS posgrado, 
	programa_posgrado.Grado_academico, 
	programa_posgrado.Abreviatura_grado, 
	programa_posgrado.`Denominación_grado`, 
	programa_posgrado.Programa_estudio, 
	programa_posgrado.Estado, 
	programa_posgrado.Numero_creditos, 
	programa_posgrado.id_autoridad, 
	programa_posgrado.created_at, 
	programa_posgrado.updated_at, 
	autoridades.Cod_autoridad, 
	autoridades.Autoridad_1, 
	autoridades.Cargo_auto1, 
	autoridades.Cargo_auto2, 
	autoridades.Autoridad_2, 
	autoridades.Autoridad_3, 
	autoridades.Cargo_auto3, 
	autoridades.created_at, 
	autoridades.updated_at, 
	autoridades.Id_empresa, 
	autoridades.estado, 
	cede.cede_nombre, 
	informe_posgrado.id_informe, 
	informe_posgrado.number_informe
FROM
	estudiante_posgrado
	INNER JOIN
	expediente_posgrado
	ON 
		estudiante_posgrado.Dni = expediente_posgrado.Dni
	INNER JOIN
	modalidad_posgrado
	ON 
		expediente_posgrado.Id_expediente = modalidad_posgrado.Id_expediente
	INNER JOIN
	programa_posgrado
	ON 
		expediente_posgrado.Id_programa = programa_posgrado.Id_programa
	INNER JOIN
	diploma_posgrado
	ON 
		modalidad_posgrado.Id_modalidad = diploma_posgrado.id_modalidad
	INNER JOIN
	colacion_posgrado
	ON 
		diploma_posgrado.id_colacion = colacion_posgrado.id_colacion
	INNER JOIN
	cede
	ON 
		expediente_posgrado.Id_cede = cede.Id_cede
	INNER JOIN
	autoridades
	ON 
		expediente_posgrado.id_autoridad = autoridades.Cod_autoridad,
	informe_posgrado
WHERE
	  DATE(expediente_posgrado.created_at) BETWEEN FECHAINI AND FECHAFI
ORDER BY
	diploma_posgrado.estado ASC, 
	diploma_posgrado.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_POSGRADO_FECHAS_CEDE`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_POSGRADO_FECHAS_CEDE`(IN `FECHAINI` DATE, IN `FECHAFI` DATE, IN `ID` INT)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'TITULO' AND diploma.estado = 'CON DIPLOMA' AND DATE(diploma.created_at) BETWEEN FECHAINI AND FECHAFI AND cede.Id_cede=ID
ORDER BY
    diploma.estado, diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_POSGRADO_FECHAS_ESCU`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_POSGRADO_FECHAS_ESCU`(IN `FECHAINI` DATE, IN `FECHAFI` DATE, IN `ID` INT)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'TITULO' AND diploma.estado = 'CON DIPLOMA' AND DATE(diploma.created_at) BETWEEN FECHAINI AND FECHAFI AND escuela_profesional.Id_escuela=ID
ORDER BY
    diploma.estado, diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_POSGRADO_FECHAS_ESCU_BACH`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_POSGRADO_FECHAS_ESCU_BACH`(IN `FECHAINI` DATE, IN `FECHAFI` DATE, IN `ID` INT)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'BACHILLER' AND diploma.estado = 'CON DIPLOMA' AND DATE(diploma.created_at) BETWEEN FECHAINI AND FECHAFI AND escuela_profesional.Id_escuela=ID
ORDER BY
    diploma.estado, diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_POSGRADO_FECHAS_FACU`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_POSGRADO_FECHAS_FACU`(IN `FECHAINI` DATE, IN `FECHAFI` DATE, IN `ID` INT)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'TITULO' AND diploma.estado = 'CON DIPLOMA' AND DATE(diploma.created_at) BETWEEN FECHAINI AND FECHAFI AND facultad.Cod_facultad=ID
ORDER BY
    diploma.estado, diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_POSGRADO_FECHAS_FACU_BACHI`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_POSGRADO_FECHAS_FACU_BACHI`(IN `FECHAINI` DATE, IN `FECHAFI` DATE, IN `ID` INT)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'BACHILLER' AND diploma.estado = 'CON DIPLOMA' AND DATE(diploma.created_at) BETWEEN FECHAINI AND FECHAFI AND facultad.Cod_facultad=ID
ORDER BY
    diploma.estado, diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_POSGRADO_FECHAS_SUNEDU`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_POSGRADO_FECHAS_SUNEDU`(IN `FECHAINI` DATE, IN `FECHAFI` DATE)
SELECT
    empresa.emp_cod,
    empresa.emp_razon,
    programa_posgrado.Nombre as posgrado,
    estudiante_posgrado.Apellido_paterno,
    estudiante_posgrado.Apellido_materno,
    estudiante_posgrado.Nombres,
    estudiante_posgrado.Sexo,
    estudiante_posgrado.Dni,
    estudiante_posgrado.Fecha_matricula,
    estudiante_posgrado.Fecha_egreso,
    programa_posgrado.Abreviatura_grado,
    programa_posgrado.`Denominación_grado`,
    programa_posgrado.Grado_academico,
    programa_posgrado.Programa_estudio,
    programa_posgrado.Numero_creditos,
    expediente_posgrado.Modalidad,
    	expediente_posgrado.DET_ETNICA,
    expediente_posgrado.COD_ETNIA,
    expediente_posgrado.DET_LENGUA,
    expediente_posgrado.COD_LENGUA,
    modalidad_posgrado.Modo_estudio,
    modalidad_posgrado.Reglamento_metadado,
    modalidad_posgrado.Trabajo_investigacion,
    diploma_posgrado.Fecha_inicio_tramite,
    modalidad_posgrado.Turnitin,
    modalidad_posgrado.Porcentaje,
    modalidad_posgrado.Centro_investigacion,
    diploma_posgrado.Resolucion_numero,
		diploma_posgrado.fecha_firma,
		diploma_posgrado.fecha_resolucion,
    diploma_posgrado.Diploma_numero,
    diploma_posgrado.Diploma_tipo_emitido,
    diploma_posgrado.Registro_libro,
    diploma_posgrado.Registro_folio,
    diploma_posgrado.Registro_numero,
    autoridades.Cargo_auto1,
    autoridades.Autoridad_1,
    autoridades.Cargo_auto2,
    autoridades.Autoridad_2,
    autoridades.Cargo_auto3,
    autoridades.Autoridad_3,
    modalidad_posgrado.Proce_pais_ext,
    modalidad_posgrado.Proce_univ_ext,
    modalidad_posgrado.Proce_grado_ext,
    diploma_posgrado.Nro_oficio,
    modalidad_posgrado.Fecha_matricula_modalidad,
    modalidad_posgrado.Fecha_inicio_modalidad,
    modalidad_posgrado.Fecha_fin_modalidad,
    modalidad_posgrado.Modo_sustentacion,
    CONCAT_WS(' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno) AS Estudiante, 
    diploma_posgrado.estado AS ESTADO,
		expediente_posgrado.Archivo,
			date_format( diploma_posgrado.fecha_resolucion, "%d-%m-%Y" ) AS fecha_registro2,
						date_format( diploma_posgrado.fecha_firma, "%d-%m-%Y" ) AS fecha_registro3,
estudiante_posgrado.tipo_documento



FROM
    estudiante_posgrado
INNER JOIN expediente_posgrado ON expediente_posgrado.Dni = estudiante_posgrado.Dni
INNER JOIN programa_posgrado ON expediente_posgrado.Id_programa = programa_posgrado.Id_programa
INNER JOIN modalidad_posgrado ON modalidad_posgrado.Id_expediente = expediente_posgrado.Id_expediente
INNER JOIN diploma_posgrado ON diploma_posgrado.id_modalidad = modalidad_posgrado.Id_modalidad
INNER JOIN autoridades ON expediente_posgrado.id_autoridad = autoridades.Cod_autoridad
INNER JOIN empresa ON autoridades.Id_empresa = empresa.empresa_id
where
expediente_posgrado.created_at BETWEEN FECHAINI AND FECHAFI AND diploma_posgrado.estado='CON DIPLOMA'
ORDER BY
	diploma_posgrado.estado ASC, 
	diploma_posgrado.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_GENERAL_PREGRADO_COLACION`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_GENERAL_PREGRADO_COLACION`(IN `ID` INT)
SELECT 
    empresa.emp_cod,
    empresa.emp_razon,
    estudiante.Apellido_paterno,
    estudiante.Apellido_materno,
    estudiante.Nombres,
    CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
    estudiante.Sexo,
    estudiante.Dni,
    estudiante.Fecha_matricula,
    estudiante.Fecha_egreso,
    escuela_profesional.Abreviatura_grado,
    escuela_profesional.Nombre AS ESCUELA,
    facultad.Nombre AS FACULTAD,
    escuela_profesional.Grado_academico AS GRADO,
    escuela_profesional.`Denominación_grado`,
    escuela_profesional.Programa_estudio,
    escuela_profesional.Numero_creditos,
    expediente.Modalidad,
    expediente.Grado_bachiller_de,
    expediente.Titulo_de,
    expediente.Archivo,
    expediente.aumento,
expediente.fecha_validacion,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,

    modalidad.Modo_estudio,
    modalidad.Reglamento_metadado,
    modalidad.Trabajo_investigacion,
    modalidad.Proce_bachiller,
    modalidad.Proce_titulo_peda,
    modalidad.Proce_insti_origen,
    modalidad.Turnitin,
    modalidad.Porcentaje,
    modalidad.Abreviatura_modo_estudio,
    modalidad.Fecha_matricula_modalidad,
    modalidad.Fecha_inicio_modalidad,
    modalidad.Fecha_fin_modalidad,
    modalidad.Modo_sustentacion,
    modalidad.Centro_investigacion,
    diploma.Diploma_numero,
    diploma.Fecha_inicio_tramite,
    diploma.Fecha_finalizacion_tramite,
    diploma.Resolucion_numero,
    diploma.fecha_resolucion,
    diploma.Registro_numero,
    diploma.Registro_libro,
    diploma.Registro_folio,
    diploma.Nro_creditos,
    diploma.Diploma_tipo_emitido,
    diploma.estado AS ESTADO,
    diploma.id_colacion,
    autoridades.Cargo_auto1,
    autoridades.Autoridad_1,
    autoridades.Cargo_auto2,
    autoridades.Autoridad_2,
    autoridades.Cargo_auto3,
    autoridades.Autoridad_3,
    autoridades.genero1,
    autoridades.genero2,
    autoridades.genero3,
    diploma.Nro_oficio,
    date_format(diploma.fecha_resolucion, "%d-%m-%Y") AS fecha_registro2,
    date_format(diploma.fecha_firma, "%d-%m-%Y") AS fecha_registro3,
    estudiante.tipo_documento,
    colacion.id_colacion,
    colacion.`año`,
    colacion.nombre_colacion,
    colacion.`fecha_colación`,
    colacion.fecha_consejo_uni,
    colacion.fecha_firma_consejo
FROM
    estudiante
INNER JOIN expediente ON expediente.Dni = estudiante.Dni
INNER JOIN modalidad ON modalidad.Id_expediente = expediente.Id_expediente
INNER JOIN diploma ON diploma.id_modalidad = modalidad.Id_modalidad
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad
INNER JOIN empresa ON autoridades.Id_empresa = empresa.empresa_id
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
WHERE
   diploma.id_colacion=ID AND diploma.estado = 'CON DIPLOMA'
ORDER BY
    escuela_profesional.Grado_academico ASC,
    escuela_profesional.Nombre ASC,
    estudiante.Apellido_paterno ASC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_MODALIDAD_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_MODALIDAD_BACHILLER`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
date_format(modalidad.created_at, "%d-%m-%Y") AS fecha_registro1,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
WHERE
escuela_profesional.Grado_academico = 'BACHILLER' AND modalidad=0
ORDER BY
modalidad.created_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_MODALIDAD_BACHILLER_TODO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_MODALIDAD_BACHILLER_TODO`()
BEGIN
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
date_format(modalidad.created_at, "%d-%m-%Y") AS fecha_registro1,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
WHERE
escuela_profesional.Grado_academico = 'BACHILLER'
ORDER BY
modalidad.created_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_MODALIDAD_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_MODALIDAD_POSGRADO`()
BEGIN
SELECT
estudiante_posgrado.tipo_documento,
	estudiante_posgrado.Dni, 
	estudiante_posgrado.Codigo, 
	estudiante_posgrado.Nombres, 
	estudiante_posgrado.Apellido_paterno, 
	estudiante_posgrado.Apellido_materno, 
	CONCAT_WS( ' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno ) AS Estudiante, 
	estudiante_posgrado.Sexo, 
	estudiante_posgrado.Celular, 
	estudiante_posgrado.Direccion, 
	estudiante_posgrado.Fecha_matricula, 
	estudiante_posgrado.Fecha_egreso, 
	estudiante_posgrado.correo_personal, 
	estudiante_posgrado.correo_institucional, 
	estudiante_posgrado.Observaciones, 
	estudiante_posgrado.`Años_transcurridos`, 
	estudiante_posgrado.Meses_transcurridos, 
	estudiante_posgrado.Dias_transcurridos, 
	estudiante_posgrado.id_usuario, 
	estudiante_posgrado.updated_at, 
	expediente_posgrado.Id_expediente, 
	expediente_posgrado.Id_cede, 
	expediente_posgrado.Dni, 
	expediente_posgrado.Id_programa, 
	expediente_posgrado.Grado_maestro_de, 
	expediente_posgrado.Modalidad, 
	expediente_posgrado.Acto_academico, 
	expediente_posgrado.Acuerdo, 
	expediente_posgrado.Resolucion_rectoral_N, 
	expediente_posgrado.Expedicion, 
	expediente_posgrado.Libro, 
	expediente_posgrado.Folio, 
	expediente_posgrado.Registro, 
	expediente_posgrado.Archivo, 
	expediente_posgrado.Id_usuario, 
	expediente_posgrado.estado as esta, 
	expediente_posgrado.created_at AS expedicion_fecha, 
	date_format( expediente_posgrado.created_at, "%d-%m-%Y" ) AS fecha_registro1, 
	expediente_posgrado.updated_at, 
	expediente_posgrado.id_autoridad, 
	expediente_posgrado.doc_ncorrelativo, 
	modalidad_posgrado.Id_modalidad, 
	modalidad_posgrado.Modo_obtencion, 
	modalidad_posgrado.Abreviatura_modo_estudio, 
	modalidad_posgrado.Trabajo_investigacion, 
	modalidad_posgrado.Modo_estudio, 
	modalidad_posgrado.Turnitin, 
	modalidad_posgrado.Porcentaje, 
	modalidad_posgrado.Centro_investigacion, 
	modalidad_posgrado.Reglamento_metadado, 
	modalidad_posgrado.Proce_pais_ext, 
	modalidad_posgrado.Proce_univ_ext, 
	modalidad_posgrado.Proce_grado_ext, 
	modalidad_posgrado.Fecha_matricula_modalidad, 
	modalidad_posgrado.Fecha_inicio_modalidad, 
	modalidad_posgrado.Fecha_fin_modalidad, 
	modalidad_posgrado.Modo_sustentacion, 
	modalidad_posgrado.Id_usuario, 
	modalidad_posgrado.Id_expediente, 
	modalidad_posgrado.created_at, 
	date_format( modalidad_posgrado.created_at, "%d-%m-%Y" ) AS fecha_registro2, 
	modalidad_posgrado.updated_at, 
	diploma_posgrado.Id_Diploma, 
	diploma_posgrado.fecha_consejo_uni, 
	diploma_posgrado.fecha_firma, 
	diploma_posgrado.Resolucion_numero, 
	diploma_posgrado.fecha_resolucion, 
	diploma_posgrado.Diploma_numero, 
	diploma_posgrado.Registro_numero, 
	diploma_posgrado.Registro_libro, 
	diploma_posgrado.Registro_folio, 
	diploma_posgrado.Diploma_tipo_emitido, 
	diploma_posgrado.Fecha_inicio_tramite, 
	diploma_posgrado.Fecha_finalizacion_tramite, 
	diploma_posgrado.`años_trans`, 
	diploma_posgrado.mes_trans, 
	diploma_posgrado.dia_trand, 
	CONCAT_WS( ' ', diploma_posgrado.años_trans, ' años', diploma_posgrado.mes_trans, ' meses y', diploma_posgrado.dia_trand, ' días' ) AS tiempotrancurrido, 
	diploma_posgrado.Nro_creditos, 
	diploma_posgrado.Nro_oficio, 
	diploma_posgrado.fecha_secreatria_general, 
	diploma_posgrado.id_usuario, 
	diploma_posgrado.id_modalidad, 
	diploma_posgrado.id_colacion, 
	diploma_posgrado.created_at, 
	diploma_posgrado.updated_at, 
	diploma_posgrado.estado AS ESTADO, 
	colacion_posgrado.id_colacion, 
	colacion_posgrado.`año`, 
	colacion_posgrado.nombre_colacion, 
	colacion_posgrado.`fecha_colación`, 
	colacion_posgrado.fecha_consejo_uni, 
	colacion_posgrado.fecha_firma_consejo, 
	colacion_posgrado.fecha_resolucion, 
	colacion_posgrado.numero_oficio, 
	colacion_posgrado.estado, 
	colacion_posgrado.created_at, 
	colacion_posgrado.updated_at, 
	programa_posgrado.Id_programa, 
	programa_posgrado.Nombre AS posgrado, 
	programa_posgrado.Grado_academico, 
	programa_posgrado.Abreviatura_grado, 
	programa_posgrado.`Denominación_grado`, 
	programa_posgrado.Programa_estudio, 
	programa_posgrado.Estado, 
	programa_posgrado.Numero_creditos, 
	programa_posgrado.id_autoridad, 
	programa_posgrado.created_at, 
	programa_posgrado.updated_at, 
	autoridades.Cod_autoridad, 
	autoridades.Autoridad_1, 
	autoridades.Cargo_auto1, 
	autoridades.Cargo_auto2, 
	autoridades.Autoridad_2, 
	autoridades.Autoridad_3, 
	autoridades.Cargo_auto3, 
	autoridades.created_at, 
	autoridades.updated_at, 
	autoridades.Id_empresa, 
	autoridades.estado, 
	cede.cede_nombre, 
	informe_posgrado.id_informe, 
	informe_posgrado.number_informe
FROM
	estudiante_posgrado
	INNER JOIN
	expediente_posgrado
	ON 
		estudiante_posgrado.Dni = expediente_posgrado.Dni
	INNER JOIN
	modalidad_posgrado
	ON 
		expediente_posgrado.Id_expediente = modalidad_posgrado.Id_expediente
	INNER JOIN
	programa_posgrado
	ON 
		expediente_posgrado.Id_programa = programa_posgrado.Id_programa
	INNER JOIN
	diploma_posgrado
	ON 
		modalidad_posgrado.Id_modalidad = diploma_posgrado.id_modalidad
	INNER JOIN
	colacion_posgrado
	ON 
		diploma_posgrado.id_colacion = colacion_posgrado.id_colacion
	INNER JOIN
	cede
	ON 
		expediente_posgrado.Id_cede = cede.Id_cede
	INNER JOIN
	autoridades
	ON 
		expediente_posgrado.id_autoridad = autoridades.Cod_autoridad,
	informe_posgrado
WHERE modalidad_posgrado.lleno=0

ORDER BY
	diploma_posgrado.estado ASC, 
	diploma_posgrado.updated_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_MODALIDAD_POSGRADO_FECHAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_MODALIDAD_POSGRADO_FECHAS`(IN `FECHAINICIO` DATE, IN `FECHAFIN` DATE)
BEGIN
SELECT
estudiante_posgrado.tipo_documento,
	estudiante_posgrado.Dni, 
	estudiante_posgrado.Codigo, 
	estudiante_posgrado.Nombres, 
	estudiante_posgrado.Apellido_paterno, 
	estudiante_posgrado.Apellido_materno, 
	CONCAT_WS( ' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno ) AS Estudiante, 
	estudiante_posgrado.Sexo, 
	estudiante_posgrado.Celular, 
	estudiante_posgrado.Direccion, 
	estudiante_posgrado.Fecha_matricula, 
	estudiante_posgrado.Fecha_egreso, 
	estudiante_posgrado.correo_personal, 
	estudiante_posgrado.correo_institucional, 
	estudiante_posgrado.Observaciones, 
	estudiante_posgrado.`Años_transcurridos`, 
	estudiante_posgrado.Meses_transcurridos, 
	estudiante_posgrado.Dias_transcurridos, 
	estudiante_posgrado.id_usuario, 
	estudiante_posgrado.updated_at, 
	expediente_posgrado.Id_expediente, 
	expediente_posgrado.Id_cede, 
	expediente_posgrado.Dni, 
	expediente_posgrado.Id_programa, 
	expediente_posgrado.Grado_maestro_de, 
	expediente_posgrado.Modalidad, 
	expediente_posgrado.Acto_academico, 
	expediente_posgrado.Acuerdo, 
	expediente_posgrado.Resolucion_rectoral_N, 
	expediente_posgrado.Expedicion, 
	expediente_posgrado.Libro, 
	expediente_posgrado.Folio, 
	expediente_posgrado.Registro, 
	expediente_posgrado.Archivo, 
	expediente_posgrado.Id_usuario, 
	expediente_posgrado.estado as esta, 
	expediente_posgrado.created_at AS expedicion_fecha, 
	date_format( expediente_posgrado.created_at, "%d-%m-%Y" ) AS fecha_registro1, 
	expediente_posgrado.updated_at, 
	expediente_posgrado.id_autoridad, 
	expediente_posgrado.doc_ncorrelativo, 
	modalidad_posgrado.Id_modalidad, 
	modalidad_posgrado.Modo_obtencion, 
	modalidad_posgrado.Abreviatura_modo_estudio, 
	modalidad_posgrado.Trabajo_investigacion, 
	modalidad_posgrado.Modo_estudio, 
	modalidad_posgrado.Turnitin, 
	modalidad_posgrado.Porcentaje, 
	modalidad_posgrado.Centro_investigacion, 
	modalidad_posgrado.Reglamento_metadado, 
	modalidad_posgrado.Proce_pais_ext, 
	modalidad_posgrado.Proce_univ_ext, 
	modalidad_posgrado.Proce_grado_ext, 
	modalidad_posgrado.Fecha_matricula_modalidad, 
	modalidad_posgrado.Fecha_inicio_modalidad, 
	modalidad_posgrado.Fecha_fin_modalidad, 
	modalidad_posgrado.Modo_sustentacion, 
	modalidad_posgrado.Id_usuario, 
	modalidad_posgrado.Id_expediente, 
	modalidad_posgrado.created_at, 
	date_format( modalidad_posgrado.created_at, "%d-%m-%Y" ) AS fecha_registro2, 
	modalidad_posgrado.updated_at, 
	diploma_posgrado.Id_Diploma, 
	diploma_posgrado.fecha_consejo_uni, 
	diploma_posgrado.fecha_firma, 
	diploma_posgrado.Resolucion_numero, 
	diploma_posgrado.fecha_resolucion, 
	diploma_posgrado.Diploma_numero, 
	diploma_posgrado.Registro_numero, 
	diploma_posgrado.Registro_libro, 
	diploma_posgrado.Registro_folio, 
	diploma_posgrado.Diploma_tipo_emitido, 
	diploma_posgrado.Fecha_inicio_tramite, 
	diploma_posgrado.Fecha_finalizacion_tramite, 
	diploma_posgrado.`años_trans`, 
	diploma_posgrado.mes_trans, 
	diploma_posgrado.dia_trand, 
	CONCAT_WS( ' ', diploma_posgrado.años_trans, ' años', diploma_posgrado.mes_trans, ' meses y', diploma_posgrado.dia_trand, ' días' ) AS tiempotrancurrido, 
	diploma_posgrado.Nro_creditos, 
	diploma_posgrado.Nro_oficio, 
	diploma_posgrado.fecha_secreatria_general, 
	diploma_posgrado.id_usuario, 
	diploma_posgrado.id_modalidad, 
	diploma_posgrado.id_colacion, 
	diploma_posgrado.created_at, 
	diploma_posgrado.updated_at, 
	diploma_posgrado.estado AS ESTADO, 
	colacion_posgrado.id_colacion, 
	colacion_posgrado.`año`, 
	colacion_posgrado.nombre_colacion, 
	colacion_posgrado.`fecha_colación`, 
	colacion_posgrado.fecha_consejo_uni, 
	colacion_posgrado.fecha_firma_consejo, 
	colacion_posgrado.fecha_resolucion, 
	colacion_posgrado.numero_oficio, 
	colacion_posgrado.estado, 
	colacion_posgrado.created_at, 
	colacion_posgrado.updated_at, 
	programa_posgrado.Id_programa, 
	programa_posgrado.Nombre AS posgrado, 
	programa_posgrado.Grado_academico, 
	programa_posgrado.Abreviatura_grado, 
	programa_posgrado.`Denominación_grado`, 
	programa_posgrado.Programa_estudio, 
	programa_posgrado.Estado, 
	programa_posgrado.Numero_creditos, 
	programa_posgrado.id_autoridad, 
	programa_posgrado.created_at, 
	programa_posgrado.updated_at, 
	autoridades.Cod_autoridad, 
	autoridades.Autoridad_1, 
	autoridades.Cargo_auto1, 
	autoridades.Cargo_auto2, 
	autoridades.Autoridad_2, 
	autoridades.Autoridad_3, 
	autoridades.Cargo_auto3, 
	autoridades.created_at, 
	autoridades.updated_at, 
	autoridades.Id_empresa, 
	autoridades.estado, 
	cede.cede_nombre, 
	informe_posgrado.id_informe, 
	informe_posgrado.number_informe
FROM
	estudiante_posgrado
	INNER JOIN
	expediente_posgrado
	ON 
		estudiante_posgrado.Dni = expediente_posgrado.Dni
	INNER JOIN
	modalidad_posgrado
	ON 
		expediente_posgrado.Id_expediente = modalidad_posgrado.Id_expediente
	INNER JOIN
	programa_posgrado
	ON 
		expediente_posgrado.Id_programa = programa_posgrado.Id_programa
	INNER JOIN
	diploma_posgrado
	ON 
		modalidad_posgrado.Id_modalidad = diploma_posgrado.id_modalidad
	INNER JOIN
	colacion_posgrado
	ON 
		diploma_posgrado.id_colacion = colacion_posgrado.id_colacion
	INNER JOIN
	cede
	ON 
		expediente_posgrado.Id_cede = cede.Id_cede
	INNER JOIN
	autoridades
	ON 
		expediente_posgrado.id_autoridad = autoridades.Cod_autoridad,
	informe_posgrado
WHERE
	expediente_posgrado.created_at BETWEEN FECHAINICIO AND FECHAFIN AND modalidad_posgrado.lleno=0
ORDER BY
	diploma_posgrado.estado ASC, 
	diploma_posgrado.updated_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_MODALIDAD_TITULO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_MODALIDAD_TITULO`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
date_format(modalidad.created_at, "%d-%m-%Y") AS fecha_registro1,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
WHERE
escuela_profesional.Grado_academico = 'TITULO' AND modalidad.lleno=0
ORDER BY
modalidad.created_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_MODALIDAD_TITULO_FECHAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_MODALIDAD_TITULO_FECHAS`(IN `FECHAINICIO` DATE, IN `FECHAFIN` DATE)
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at,
date_format(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ',estudiante.Nombres,estudiante.Apellido_paterno,estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
date_format(modalidad.created_at, "%d-%m-%Y") AS fecha_registro1,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
WHERE escuela_profesional.Grado_academico='TITULO' AND modalidad.created_at BETWEEN FECHAINICIO AND FECHAFIN AND modalidad.lleno=0
ORDER BY
	modalidad.created_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_PROGRAMAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_PROGRAMAS`()
SELECT
	programa_posgrado.Id_programa, 
	programa_posgrado.Nombre, 
	programa_posgrado.Grado_academico, 
	programa_posgrado.Abreviatura_grado, 
	programa_posgrado.`Denominación_grado`, 
	programa_posgrado.Programa_estudio, 
	programa_posgrado.Numero_creditos, 
	programa_posgrado.Estado, 
	programa_posgrado.created_at, 
	programa_posgrado.id_autoridad, 
	programa_posgrado.updated_at, 
	autoridades.Cod_autoridad, 
	autoridades.Autoridad_3
FROM
	programa_posgrado
	INNER JOIN
	autoridades
	ON 
		programa_posgrado.id_autoridad = autoridades.Cod_autoridad$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_ALUMNOS_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_ALUMNOS_POS`()
SELECT
Count(estudiante_posgrado.Dni) AS TOTAL_ALUMNOS_POS
FROM
diploma_posgrado
INNER JOIN modalidad_posgrado ON diploma_posgrado.id_modalidad = modalidad_posgrado.Id_modalidad
INNER JOIN expediente_posgrado ON modalidad_posgrado.Id_expediente = expediente_posgrado.Id_expediente
INNER JOIN programa_posgrado ON expediente_posgrado.Id_programa = programa_posgrado.Id_programa
INNER JOIN estudiante_posgrado ON expediente_posgrado.Dni = estudiante_posgrado.Dni$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_AUTO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_AUTO`()
SELECT
	COUNT(autoridades.Cod_autoridad)AS TOTAL_programa
FROM
	autoridades$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_DIPLO_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_DIPLO_BACHILLER`()
SELECT
Count(diploma.Id_Diploma) AS total_diploma
FROM
diploma
INNER JOIN modalidad ON diploma.id_modalidad = modalidad.Id_modalidad
INNER JOIN expediente ON modalidad.Id_expediente = expediente.Id_expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
WHERE escuela_profesional.Grado_academico ='BACHILLER' AND diploma.estado='CON DIPLOMA'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_DIPLO_TITULO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_DIPLO_TITULO`()
SELECT
Count(diploma.Id_Diploma) AS total_diploma
FROM
diploma
INNER JOIN modalidad ON diploma.id_modalidad = modalidad.Id_modalidad
INNER JOIN expediente ON modalidad.Id_expediente = expediente.Id_expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
WHERE escuela_profesional.Grado_academico ='TITULO' AND diploma.estado='CON DIPLOMA'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_EMPLEADO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_EMPLEADO`()
select count(empleado_id) as total from empleado$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_ESCU`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_ESCU`()
SELECT DISTINCT
	COUNT(escuela_profesional.Id_escuela)AS TOTAL_ESCU
FROM
	escuela_profesional$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_EXPE_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_EXPE_BACHILLER`()
SELECT
Count(expediente.Id_expediente) AS total_expediente
FROM
diploma
INNER JOIN modalidad ON diploma.id_modalidad = modalidad.Id_modalidad
INNER JOIN expediente ON modalidad.Id_expediente = expediente.Id_expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
WHERE escuela_profesional.Grado_academico ='BACHILLER'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_EXPE_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_EXPE_POS`()
SELECT
Count(expediente_posgrado.Id_expediente) AS TOTAL_EXPEDIENTE_POS
FROM
diploma_posgrado
INNER JOIN modalidad_posgrado ON diploma_posgrado.id_modalidad = modalidad_posgrado.Id_modalidad
INNER JOIN expediente_posgrado ON modalidad_posgrado.Id_expediente = expediente_posgrado.Id_expediente
INNER JOIN programa_posgrado ON expediente_posgrado.Id_programa = programa_posgrado.Id_programa
INNER JOIN estudiante_posgrado ON expediente_posgrado.Dni = estudiante_posgrado.Dni$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_EXPE_TITULO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_EXPE_TITULO`()
SELECT
Count(expediente.Id_expediente) AS total_expediente
FROM
diploma
INNER JOIN modalidad ON diploma.id_modalidad = modalidad.Id_modalidad
INNER JOIN expediente ON modalidad.Id_expediente = expediente.Id_expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
WHERE escuela_profesional.Grado_academico ='TITULO'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_FACUL`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_FACUL`()
SELECT
	COUNT(facultad.Cod_facultad)AS TOTAL_FACU
FROM
	facultad$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_POSGRADOS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_POSGRADOS`()
SELECT
Count(diploma_posgrado.Id_Diploma) AS TOTAL_DIPLOMA_POSGRADO
FROM
diploma_posgrado
INNER JOIN modalidad_posgrado ON diploma_posgrado.id_modalidad = modalidad_posgrado.Id_modalidad
INNER JOIN expediente_posgrado ON modalidad_posgrado.Id_expediente = expediente_posgrado.Id_expediente
INNER JOIN programa_posgrado ON expediente_posgrado.Id_programa = programa_posgrado.Id_programa
INNER JOIN estudiante_posgrado ON expediente_posgrado.Dni = estudiante_posgrado.Dni$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_PREGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_PREGRADO`()
SELECT
Count(estudiante.DNI) AS total_expediente,
estudiante.Dni
FROM
diploma
INNER JOIN modalidad ON diploma.id_modalidad = modalidad.Id_modalidad
INNER JOIN expediente ON modalidad.Id_expediente = expediente.Id_expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TOTAL_PROGRAM`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TOTAL_PROGRAM`()
SELECT
	COUNT(programa_posgrado.Id_programa)AS TOTAL_programa
FROM
	programa_posgrado$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TRAE_AUTORI`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TRAE_AUTORI`(IN `ID` INT)
SELECT
	facultad.Cod_facultad, 
	facultad.Nombre, 
		autoridades.Cod_autoridad, 
	autoridades.Autoridad_1, 
	autoridades.Autoridad_2, 
	autoridades.Autoridad_3, 
	escuela_profesional.Id_escuela
FROM
	facultad
	INNER JOIN
	autoridades
	ON 
		facultad.Cod_autoridad = autoridades.Cod_autoridad
	INNER JOIN
	escuela_profesional
	ON 
		facultad.Cod_facultad = escuela_profesional.Id_facultad
WHERE
	escuela_profesional.Id_escuela = ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TRAE_AUTORI_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TRAE_AUTORI_POS`(IN `ID` INT)
SELECT
	programa_posgrado.Id_programa, 
	programa_posgrado.Nombre, 
	programa_posgrado.Grado_academico,
		autoridades.Cod_autoridad,  
	autoridades.Autoridad_1, 
	autoridades.Autoridad_2, 
	autoridades.Autoridad_3
FROM
	programa_posgrado
	INNER JOIN
	autoridades
	ON 
		programa_posgrado.id_autoridad = autoridades.Cod_autoridad
WHERE
	programa_posgrado.Id_programa = ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TRAE_GRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TRAE_GRADO`(IN `ID` INT)
SELECT
	escuela_profesional.Id_escuela,
		escuela_profesional.`Denominación_grado`, 
	escuela_profesional.Cod_Escuela
FROM
	escuela_profesional
WHERE Id_escuela = ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TRAE_GRADO_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TRAE_GRADO_POS`(IN `ID` INT)
SELECT
	programa_posgrado.Id_programa, 
	programa_posgrado.`Denominación_grado` 

FROM
	programa_posgrado
WHERE
	programa_posgrado.Id_programa = ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_TRAE_GRADO_TITU`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_TRAE_GRADO_TITU`(IN `ID` INT)
SELECT
	escuela_profesional.Id_escuela,
		escuela_profesional.`Denominación_grado`, 
	escuela_profesional.Cod_Escuela
FROM
	escuela_profesional
WHERE Id_escuela = ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTAR_USUARIO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTAR_USUARIO`()
SELECT
usuario.usu_id,
usuario.usu_usuario,
usuario.empleado_id,
usuario.usu_estatus,
usuario.area_id,
usuario.usu_rol,
usuario.empresa_id,
usuario.id_sede,
CONCAT_WS(' ',empleado.emple_nombre,empleado.emple_apepat,empleado.emple_apemat) AS nempleado,
area.area_nombre,
area.area_cod,
cede.cede_nombre
FROM
usuario
INNER JOIN empleado ON usuario.empleado_id = empleado.empleado_id
INNER JOIN area ON usuario.area_id = area.area_cod
INNER JOIN cede ON usuario.id_sede = cede.Id_cede
where not area_nombre='SISTEMA WEB'$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_DIPLOMA_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_DIPLOMA_BACHILLER`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'BACHILLER' AND diploma.estado = 'CON DIPLOMA'
ORDER BY
    diploma.estado, diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_DIPLOMA_TITULO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_DIPLOMA_TITULO`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.created_at AS expe,
expediente.aumento,

DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado_diploma_escaneo,
diploma.estado as estadiplo,
diploma.diploma_escaneado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe,
informe.number_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
    escuela_profesional.Grado_academico = 'TITULO' AND diploma.estado = 'CON DIPLOMA'
ORDER BY
    diploma.estado, diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.aumento,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.fecha_validacion,
DATE_FORMAT(expediente.fecha_validacion, "%d-%m-%Y - %H:%i:%s") AS fecha_vali,
expediente.created_at AS expe,
DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
	escuela_profesional.Grado_academico = 'TITULO' 
ORDER BY
	diploma.estado ASC,
	diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL_ALFABETO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL_ALFABETO`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.aumento,

expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,

expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.fecha_validacion,
DATE_FORMAT(expediente.fecha_validacion, "%d-%m-%Y - %H:%i:%s") AS fecha_vali,

expediente.created_at AS expe,
DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
	escuela_profesional.Grado_academico = 'TITULO' AND diploma.estado='SIN DIPLOMA'
ORDER BY
	escuela_profesional.Nombre ASC,
	estudiante.Apellido_paterno ASC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL_BACHILLER`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.aumento,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
expediente.fecha_validacion,
DATE_FORMAT(expediente.fecha_validacion, "%d-%m-%Y - %H:%i:%s") AS fecha_vali,
expediente.estado,
expediente.created_at AS expe,
DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.tipo_documento,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
modalidad.ciclo_tesis,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
escuela_profesional.Grado_academico = 'BACHILLER'
ORDER BY
diploma.estado ASC,
diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL_BACHILLER_ALFABETICO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL_BACHILLER_ALFABETICO`()
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.aumento,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.fecha_validacion,
DATE_FORMAT(expediente.fecha_validacion, "%d-%m-%Y - %H:%i:%s") AS fecha_vali,

expediente.created_at AS expe,
DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.ciclo_tesis,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe


WHERE
	escuela_profesional.Grado_academico = 'BACHILLER' AND diploma.estado='SIN DIPLOMA'
ORDER BY
	escuela_profesional.Nombre ASC,
	estudiante.Apellido_paterno ASC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL_BACHILLER_SECRE`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL_BACHILLER_SECRE`(IN `SED` INT)
BEGIN
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.fecha_validacion,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
expediente.created_at AS expe,
DATE_FORMAT(expediente.created_at, "%d-%m-%Y - %H:%i:%s") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.tipo_documento,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
escuela_profesional.Grado_academico = 'BACHILLER' AND expediente.Id_cede=SED
ORDER BY
diploma.estado ASC,-
diploma.updated_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL_INFORMES_AUDITORIA`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL_INFORMES_AUDITORIA`()
BEGIN
    SELECT
        id_informe,
        number_informe,
        informe.grado_academico,
        facultad.Cod_facultad,
        facultad.Nombre AS facu,
        id_carrera,
        escuela_profesional.Nombre AS carrera,
        año,
        fecha_desde,
        DATE_FORMAT(fecha_desde, "%d-%m-%Y - %H:%i:%s") AS fecha_formateada1,
        fecha_hasta,
        DATE_FORMAT(fecha_hasta, "%d-%m-%Y - %H:%i:%s") AS fecha_formateada2,
        archivo,
        created
    FROM informe
    INNER JOIN escuela_profesional
        ON informe.id_carrera = escuela_profesional.Id_escuela
    INNER JOIN facultad
        ON escuela_profesional.Id_facultad = facultad.Cod_facultad
    ORDER BY id_informe DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL_INFORMES_AUDITORIA_FECHAS`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL_INFORMES_AUDITORIA_FECHAS`(IN `FECHAINICIO` DATE, IN `FECHATERMINO` DATE)
BEGIN
    SELECT
        id_informe,
        number_informe,
        informe.grado_academico,
        facultad.Cod_facultad,
        facultad.Nombre AS facu,
        id_carrera,
        escuela_profesional.Nombre AS carrera,
        año,
        fecha_desde,
        DATE_FORMAT(fecha_desde, "%d-%m-%Y - %H:%i:%s") AS fecha_formateada1,
        fecha_hasta,
        DATE_FORMAT(fecha_hasta, "%d-%m-%Y - %H:%i:%s") AS fecha_formateada2,
        archivo,
        created
    FROM informe
    INNER JOIN escuela_profesional
        ON informe.id_carrera = escuela_profesional.Id_escuela
    INNER JOIN facultad
        ON escuela_profesional.id_facultad = facultad.Cod_facultad
    WHERE created BETWEEN FECHAINICIO AND FECHATERMINO
    ORDER BY id_informe DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL_POSGRADO`()
SELECT
	estudiante_posgrado.tipo_documento,
	estudiante_posgrado.Dni, 
	estudiante_posgrado.Codigo, 
	estudiante_posgrado.Nombres, 
	estudiante_posgrado.Apellido_paterno, 
	estudiante_posgrado.Apellido_materno, 
	CONCAT_WS( ' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno ) AS Estudiante, 
	estudiante_posgrado.Sexo, 
	estudiante_posgrado.Celular, 
	estudiante_posgrado.Direccion, 
	estudiante_posgrado.Fecha_matricula, 
	estudiante_posgrado.Fecha_egreso, 
	estudiante_posgrado.correo_personal, 
	estudiante_posgrado.correo_institucional, 
	estudiante_posgrado.Observaciones, 
	estudiante_posgrado.`Años_transcurridos`, 
	estudiante_posgrado.Meses_transcurridos, 
	estudiante_posgrado.Dias_transcurridos, 
	estudiante_posgrado.id_usuario, 
	estudiante_posgrado.updated_at, 
	expediente_posgrado.Id_expediente, 
	expediente_posgrado.Id_cede, 
	expediente_posgrado.Dni, 
	expediente_posgrado.Id_programa, 
	expediente_posgrado.Grado_maestro_de, 
	expediente_posgrado.Modalidad, 
	expediente_posgrado.Acto_academico, 
	expediente_posgrado.Acuerdo, 
	expediente_posgrado.Resolucion_rectoral_N, 
	expediente_posgrado.Expedicion, 
	expediente_posgrado.Libro, 
	expediente_posgrado.Folio, 
	expediente_posgrado.Registro, 
	expediente_posgrado.Archivo, 
	expediente_posgrado.Id_usuario, 
	expediente_posgrado.estado as estadito, 
	expediente_posgrado.created_at AS expedicion_fecha, 
	expediente_posgrado.DET_ETNICA,
    expediente_posgrado.COD_ETNIA,
    expediente_posgrado.DET_LENGUA,
    expediente_posgrado.COD_LENGUA,
	date_format( expediente_posgrado.created_at, "%d-%m-%Y - %H:%i:%s" ) AS fecha_registro1, 
	expediente_posgrado.updated_at, 
	expediente_posgrado.id_autoridad, 
	expediente_posgrado.doc_ncorrelativo, 
	modalidad_posgrado.Id_modalidad, 
	modalidad_posgrado.Modo_obtencion, 
	modalidad_posgrado.Abreviatura_modo_estudio, 
	modalidad_posgrado.Trabajo_investigacion, 
	modalidad_posgrado.Modo_estudio, 
	modalidad_posgrado.Turnitin, 
	modalidad_posgrado.Porcentaje, 
	modalidad_posgrado.Centro_investigacion, 
	modalidad_posgrado.Reglamento_metadado, 
	modalidad_posgrado.Proce_pais_ext, 
	modalidad_posgrado.Proce_univ_ext, 
	modalidad_posgrado.Proce_grado_ext, 
	modalidad_posgrado.Fecha_matricula_modalidad, 
	modalidad_posgrado.Fecha_inicio_modalidad, 
	modalidad_posgrado.Fecha_fin_modalidad, 
	modalidad_posgrado.Modo_sustentacion, 
	modalidad_posgrado.Id_usuario, 
	modalidad_posgrado.Id_expediente, 
	modalidad_posgrado.created_at, 
	date_format( modalidad_posgrado.created_at, "%d-%m-%Y" ) AS fecha_registro2, 
	modalidad_posgrado.updated_at, 
	diploma_posgrado.Id_Diploma, 
	diploma_posgrado.fecha_consejo_uni AS FECHA_CONSEJO, 
	diploma_posgrado.fecha_firma AS FECHAFIRMA, 
	diploma_posgrado.Resolucion_numero, 
	diploma_posgrado.fecha_resolucion as FECHA_RESO, 
	diploma_posgrado.Diploma_numero, 
	diploma_posgrado.Registro_numero, 
	diploma_posgrado.Registro_libro, 
	diploma_posgrado.Registro_folio, 
	diploma_posgrado.Diploma_tipo_emitido, 
	diploma_posgrado.Fecha_inicio_tramite, 
	diploma_posgrado.Fecha_finalizacion_tramite, 
	diploma_posgrado.`años_trans`, 
	diploma_posgrado.mes_trans, 
	diploma_posgrado.dia_trand, 
	CONCAT_WS( ' ', diploma_posgrado.años_trans, ' años', diploma_posgrado.mes_trans, ' meses y', diploma_posgrado.dia_trand, ' días' ) AS tiempotrancurrido, 
	diploma_posgrado.Nro_creditos, 
	diploma_posgrado.Nro_oficio AS OFICIO, 
	diploma_posgrado.fecha_secreatria_general AS FECHA_SECRE, 
	diploma_posgrado.id_usuario, 
	diploma_posgrado.id_modalidad, 
	diploma_posgrado.id_colacion, 
	diploma_posgrado.created_at, 
	diploma_posgrado.updated_at, 
	diploma_posgrado.estado AS ESTADO,
	diploma_posgrado.estado_diploma_escaneo,
	diploma_posgrado.diploma_escaneado,
	colacion_posgrado.id_colacion, 
	colacion_posgrado.`año`, 
	colacion_posgrado.nombre_colacion, 
	colacion_posgrado.`fecha_colación`, 
	colacion_posgrado.fecha_consejo_uni, 
	colacion_posgrado.fecha_firma_consejo, 
	colacion_posgrado.fecha_resolucion, 
	colacion_posgrado.numero_oficio, 
	colacion_posgrado.estado, 
	colacion_posgrado.created_at, 
	colacion_posgrado.updated_at, 
	programa_posgrado.Id_programa, 
	programa_posgrado.Nombre AS posgrado, 
	programa_posgrado.Grado_academico, 
	programa_posgrado.Abreviatura_grado, 
	programa_posgrado.`Denominación_grado`, 
	programa_posgrado.Programa_estudio, 
	programa_posgrado.Estado, 
	programa_posgrado.Numero_creditos, 
	programa_posgrado.id_autoridad, 
	programa_posgrado.created_at, 
	programa_posgrado.updated_at, 
	autoridades.Cod_autoridad, 
	autoridades.Autoridad_1, 
	autoridades.Cargo_auto1, 
	autoridades.Cargo_auto2, 
	autoridades.Autoridad_2, 
	autoridades.Autoridad_3, 
	autoridades.Cargo_auto3, 
	autoridades.created_at, 
	autoridades.updated_at, 
	autoridades.Id_empresa, 
	autoridades.estado, 
	cede.cede_nombre, 
	informe_posgrado.id_informe, 
	informe_posgrado.number_informe
FROM
	estudiante_posgrado
	INNER JOIN
	expediente_posgrado
	ON 
		estudiante_posgrado.Dni = expediente_posgrado.Dni
	INNER JOIN
	modalidad_posgrado
	ON 
		expediente_posgrado.Id_expediente = modalidad_posgrado.Id_expediente
	INNER JOIN
	programa_posgrado
	ON 
		expediente_posgrado.Id_programa = programa_posgrado.Id_programa
	INNER JOIN
	diploma_posgrado
	ON 
		modalidad_posgrado.Id_modalidad = diploma_posgrado.id_modalidad
	INNER JOIN
	colacion_posgrado
	ON 
		diploma_posgrado.id_colacion = colacion_posgrado.id_colacion
	INNER JOIN
	cede
	ON 
		expediente_posgrado.Id_cede = cede.Id_cede
	INNER JOIN
	autoridades
	ON 
		expediente_posgrado.id_autoridad = autoridades.Cod_autoridad,
	informe_posgrado
ORDER BY
	diploma_posgrado.estado ASC, 
	diploma_posgrado.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL_POSGRADO_ALFABETO`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL_POSGRADO_ALFABETO`()
SELECT
	estudiante_posgrado.tipo_documento,
	estudiante_posgrado.Dni, 
	estudiante_posgrado.Codigo, 
	estudiante_posgrado.Nombres, 
	estudiante_posgrado.Apellido_paterno, 
	estudiante_posgrado.Apellido_materno, 
	CONCAT_WS( ' ', estudiante_posgrado.Nombres, estudiante_posgrado.Apellido_paterno, estudiante_posgrado.Apellido_materno ) AS Estudiante, 
	estudiante_posgrado.Sexo, 
	estudiante_posgrado.Celular, 
	estudiante_posgrado.Direccion, 
	estudiante_posgrado.Fecha_matricula, 
	estudiante_posgrado.Fecha_egreso, 
	estudiante_posgrado.correo_personal, 
	estudiante_posgrado.correo_institucional, 
	estudiante_posgrado.Observaciones, 
	estudiante_posgrado.`Años_transcurridos`, 
	estudiante_posgrado.Meses_transcurridos, 
	estudiante_posgrado.Dias_transcurridos, 
	estudiante_posgrado.id_usuario, 
	estudiante_posgrado.updated_at, 
	expediente_posgrado.Id_expediente, 
	expediente_posgrado.Id_cede, 
	expediente_posgrado.Dni, 
	expediente_posgrado.Id_programa, 
	expediente_posgrado.Grado_maestro_de, 
	expediente_posgrado.Modalidad, 
	expediente_posgrado.Acto_academico, 
	expediente_posgrado.Acuerdo, 
	expediente_posgrado.Resolucion_rectoral_N, 
	expediente_posgrado.Expedicion, 
	expediente_posgrado.Libro, 
	expediente_posgrado.Folio, 
	expediente_posgrado.Registro, 
	expediente_posgrado.DET_ETNICA,
    expediente_posgrado.COD_ETNIA,
    expediente_posgrado.DET_LENGUA,
    expediente_posgrado.COD_LENGUA,
	expediente_posgrado.Archivo, 
	expediente_posgrado.Id_usuario, 
	expediente_posgrado.estado as estadito, 
	expediente_posgrado.created_at AS expedicion_fecha,

	date_format( expediente_posgrado.created_at, "%d-%m-%Y - %H:%i:%s" ) AS fecha_registro1, 
	expediente_posgrado.updated_at, 
	expediente_posgrado.id_autoridad, 
	expediente_posgrado.doc_ncorrelativo, 
	modalidad_posgrado.Id_modalidad, 
	modalidad_posgrado.Modo_obtencion, 
	modalidad_posgrado.Abreviatura_modo_estudio, 
	modalidad_posgrado.Trabajo_investigacion, 
	modalidad_posgrado.Modo_estudio, 
	modalidad_posgrado.Turnitin, 
	modalidad_posgrado.Porcentaje, 
	modalidad_posgrado.Centro_investigacion, 
	modalidad_posgrado.Reglamento_metadado, 
	modalidad_posgrado.Proce_pais_ext, 
	modalidad_posgrado.Proce_univ_ext, 
	modalidad_posgrado.Proce_grado_ext, 
	modalidad_posgrado.Fecha_matricula_modalidad, 
	modalidad_posgrado.Fecha_inicio_modalidad, 
	modalidad_posgrado.Fecha_fin_modalidad, 
	modalidad_posgrado.Modo_sustentacion, 
	modalidad_posgrado.Id_usuario, 
	modalidad_posgrado.Id_expediente, 
	modalidad_posgrado.created_at, 
	date_format( modalidad_posgrado.created_at, "%d-%m-%Y" ) AS fecha_registro2, 
	modalidad_posgrado.updated_at, 
	diploma_posgrado.Id_Diploma, 
	diploma_posgrado.fecha_consejo_uni, 
	diploma_posgrado.fecha_firma, 
	diploma_posgrado.Resolucion_numero, 
	diploma_posgrado.fecha_resolucion, 
	diploma_posgrado.Diploma_numero, 
	diploma_posgrado.Registro_numero, 
	diploma_posgrado.Registro_libro, 
	diploma_posgrado.Registro_folio, 
	diploma_posgrado.Diploma_tipo_emitido, 
	diploma_posgrado.Fecha_inicio_tramite, 
	diploma_posgrado.Fecha_finalizacion_tramite, 
	diploma_posgrado.`años_trans`, 
	diploma_posgrado.mes_trans, 
	diploma_posgrado.dia_trand, 
	CONCAT_WS( ' ', diploma_posgrado.años_trans, ' años', diploma_posgrado.mes_trans, ' meses y', diploma_posgrado.dia_trand, ' días' ) AS tiempotrancurrido, 
	diploma_posgrado.Nro_creditos, 
	diploma_posgrado.Nro_oficio, 
	diploma_posgrado.fecha_secreatria_general, 
	diploma_posgrado.id_usuario, 
	diploma_posgrado.id_modalidad, 
	diploma_posgrado.id_colacion, 
	diploma_posgrado.created_at, 
	diploma_posgrado.updated_at, 
	diploma_posgrado.estado AS ESTADO,
	diploma_posgrado.estado_diploma_escaneo,
	diploma_posgrado.diploma_escaneado,
	colacion_posgrado.id_colacion, 
	colacion_posgrado.`año`, 
	colacion_posgrado.nombre_colacion, 
	colacion_posgrado.`fecha_colación`, 
	colacion_posgrado.fecha_consejo_uni, 
	colacion_posgrado.fecha_firma_consejo, 
	colacion_posgrado.fecha_resolucion, 
	colacion_posgrado.numero_oficio, 
	colacion_posgrado.estado, 
	colacion_posgrado.created_at, 
	colacion_posgrado.updated_at, 
	programa_posgrado.Id_programa, 
	programa_posgrado.Nombre AS posgrado, 
	programa_posgrado.Grado_academico, 
	programa_posgrado.Abreviatura_grado, 
	programa_posgrado.`Denominación_grado`, 
	programa_posgrado.Programa_estudio, 
	programa_posgrado.Estado, 
	programa_posgrado.Numero_creditos, 
	programa_posgrado.id_autoridad, 
	programa_posgrado.created_at, 
	programa_posgrado.updated_at, 
	autoridades.Cod_autoridad, 
	autoridades.Autoridad_1, 
	autoridades.Cargo_auto1, 
	autoridades.Cargo_auto2, 
	autoridades.Autoridad_2, 
	autoridades.Autoridad_3, 
	autoridades.Cargo_auto3, 
	autoridades.created_at, 
	autoridades.updated_at, 
	autoridades.Id_empresa, 
	autoridades.estado, 
	cede.cede_nombre, 
	informe_posgrado.id_informe, 
	informe_posgrado.number_informe
FROM
	estudiante_posgrado
	INNER JOIN
	expediente_posgrado
	ON 
		estudiante_posgrado.Dni = expediente_posgrado.Dni
	INNER JOIN
	modalidad_posgrado
	ON 
		expediente_posgrado.Id_expediente = modalidad_posgrado.Id_expediente
	INNER JOIN
	programa_posgrado
	ON 
		expediente_posgrado.Id_programa = programa_posgrado.Id_programa
	INNER JOIN
	diploma_posgrado
	ON 
		modalidad_posgrado.Id_modalidad = diploma_posgrado.id_modalidad
	INNER JOIN
	colacion_posgrado
	ON 
		diploma_posgrado.id_colacion = colacion_posgrado.id_colacion
	INNER JOIN
	cede
	ON 
		expediente_posgrado.Id_cede = cede.Id_cede
	INNER JOIN
	autoridades
	ON 
		expediente_posgrado.id_autoridad = autoridades.Cod_autoridad,
	informe_posgrado
where diploma_posgrado.estado='SIN DIPLOMA'
 
ORDER BY
	programa_posgrado.Nombre ASC,
	estudiante_posgrado.Apellido_paterno ASC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL_PREGRADO_SNEDU`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL_PREGRADO_SNEDU`(IN `FECHAINI` DATE, IN `FECHAFI` DATE)
SELECT
empresa.emp_cod,
empresa.emp_razon,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Nombres,
    CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante, 

estudiante.Sexo,
estudiante.Dni,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
escuela_profesional.Abreviatura_grado,
escuela_profesional.Nombre AS ESCUELA,
facultad.Nombre as FACULTAD,
escuela_profesional.`Grado_academico`as GRADO,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Programa_estudio,
escuela_profesional.Numero_creditos,
expediente.Modalidad,
expediente.Grado_bachiller_de,
expediente.Titulo_de,
expediente.Archivo,
modalidad.Modo_estudio,
modalidad.Reglamento_metadado,
modalidad.Trabajo_investigacion,
modalidad.Proce_bachiller,
modalidad.Proce_titulo_peda,
modalidad.Proce_insti_origen,
modalidad.Turnitin,
modalidad.Abreviatura_modo_estudio,
modalidad.Porcentaje,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
modalidad.Centro_investigacion,
diploma.Diploma_numero,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
    diploma.Nro_creditos,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.estado as ESTADO,
autoridades.Cargo_auto1,
autoridades.Autoridad_1,
autoridades.Cargo_auto2,
autoridades.Autoridad_2,
autoridades.Cargo_auto3,
autoridades.Autoridad_3,
autoridades.genero1,
autoridades.genero2,
autoridades.genero3,

diploma.Nro_oficio,
			date_format( diploma.fecha_resolucion, "%d-%m-%Y" ) AS fecha_registro2,
						date_format( diploma.fecha_firma, "%d-%m-%Y" ) AS fecha_registro3,
estudiante.tipo_documento
FROM
estudiante
INNER JOIN expediente ON expediente.Dni = estudiante.Dni
INNER JOIN modalidad ON modalidad.Id_expediente = expediente.Id_expediente
INNER JOIN diploma ON diploma.id_modalidad = modalidad.Id_modalidad
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad 
INNER JOIN empresa ON autoridades.Id_empresa = empresa.empresa_id


where
expediente.created_at BETWEEN FECHAINI AND FECHAFI AND diploma.estado='CON DIPLOMA'
ORDER BY
	Grado_academico asc,
	Apellido_paterno asc,
	diploma.estado ASC, 
	diploma.updated_at DESC$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_LISTA_GENERAL_SECRE`;
DELIMITER $$
CREATE PROCEDURE `SP_LISTA_GENERAL_SECRE`(IN `SED` INT)
BEGIN
SELECT
expediente.Id_expediente,
expediente.Id_cede,
expediente.Dni,
expediente.Id_escuela,
expediente.Titulo_de,
expediente.Grado_bachiller_de,
expediente.Modalidad,
expediente.Acto_academico,
expediente.Acuerdo,
expediente.Resolucion_rectoral_N,
expediente.Expedicion,
expediente.Libro,
expediente.Folio,
expediente.Registro,
expediente.Archivo,
expediente.Id_usuario,
expediente.estado,
expediente.DET_ETNICA,
expediente.COD_ETNIA,
expediente.DET_LENGUA,
expediente.COD_LENGUA,
expediente.created_at AS expe,
DATE_FORMAT(expediente.created_at, "%d-%m-%Y") AS fecha_registro1,
expediente.updated_at,
expediente.id_autoridad,
expediente.doc_ncorrelativo,
escuela_profesional.Id_escuela,
escuela_profesional.Nombre AS Escuela,
escuela_profesional.Grado_academico,
escuela_profesional.`Denominación_grado`,
escuela_profesional.Grado_academico,
escuela_profesional.Cod_Escuela,
escuela_profesional.Id_facultad,
estudiante.tipo_documento,

estudiante.Dni,
estudiante.Codigo,
CONCAT_WS(' ', estudiante.Nombres, estudiante.Apellido_paterno, estudiante.Apellido_materno) AS Estudiante,
estudiante.Nombres,
estudiante.Apellido_paterno,
estudiante.Apellido_materno,
estudiante.Sexo,
estudiante.Celular,
estudiante.Direccion,
estudiante.correo_personal,
estudiante.correo_institucional,
estudiante.Fecha_matricula,
estudiante.Fecha_egreso,
estudiante.Observaciones,
cede.Id_cede,
cede.cede_nombre,
facultad.Nombre AS Facultad,
modalidad.Modo_obtencion,
modalidad.Abreviatura_modo_estudio,
modalidad.Modo_estudio,
modalidad.Id_usuario,
modalidad.Id_expediente,
modalidad.created_at,
DATE_FORMAT(modalidad.created_at, "%d-%m-%Y") AS fecha_registro2,
modalidad.updated_at,
modalidad.Id_modalidad,
modalidad.Proce_insti_origen,
modalidad.Proce_titulo_peda,
modalidad.Proce_bachiller,
modalidad.Trabajo_investigacion,
modalidad.Turnitin,
modalidad.Porcentaje,
modalidad.Centro_investigacion,
modalidad.Reglamento_metadado,
modalidad.Fecha_matricula_modalidad,
modalidad.Fecha_inicio_modalidad,
modalidad.Fecha_fin_modalidad,
modalidad.Modo_sustentacion,
diploma.Id_Diploma,
diploma.fecha_consejo_uni,
diploma.fecha_firma,
diploma.Resolucion_numero,
diploma.fecha_resolucion,
diploma.Diploma_numero,
diploma.Registro_numero,
diploma.Registro_libro,
diploma.Registro_folio,
diploma.Diploma_tipo_emitido,
diploma.Fecha_inicio_tramite,
diploma.Fecha_finalizacion_tramite,
diploma.`años_trans`,
diploma.mes_trans,
diploma.dia_trand,
CONCAT_WS(' ', diploma.años_trans, ' años', diploma.mes_trans, ' meses y', diploma.dia_trand, ' días') AS tiempotrancurrido,
diploma.Nro_creditos,
diploma.Nro_oficio,
diploma.fecha_secreatria_general,
diploma.id_usuario,
diploma.id_modalidad,
diploma.created_at,
diploma.updated_at,
diploma.estado,
colacion.id_colacion,
colacion.`año`,
colacion.nombre_colacion,
colacion.`fecha_colación`,
colacion.fecha_consejo_uni,
colacion.fecha_firma_consejo,
colacion.fecha_resolucion,
colacion.numero_oficio,
autoridades.Autoridad_1,
autoridades.Cargo_auto1,
autoridades.Autoridad_2,
autoridades.Cargo_auto2,
autoridades.Autoridad_3,
autoridades.Cargo_auto3,
informe.number_informe,
informe.id_informe
FROM
expediente
INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
INNER JOIN estudiante ON expediente.Dni = estudiante.Dni
INNER JOIN cede ON expediente.Id_cede = cede.Id_cede
INNER JOIN facultad ON escuela_profesional.Id_facultad = facultad.Cod_facultad
INNER JOIN modalidad ON expediente.Id_expediente = modalidad.Id_expediente
INNER JOIN diploma ON modalidad.Id_modalidad = diploma.id_modalidad
INNER JOIN colacion ON diploma.id_colacion = colacion.id_colacion
INNER JOIN autoridades ON expediente.id_autoridad = autoridades.Cod_autoridad INNER JOIN informe
ON informe.id_informe=expediente.id_informe

WHERE
	escuela_profesional.Grado_academico = 'TITULO' AND expediente.Id_cede=SED
ORDER BY
	diploma.estado ASC,
	diploma.updated_at DESC;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_AREA`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_AREA`(IN `ID` INT, IN `NAREA` VARCHAR(255), IN `ESTADO` VARCHAR(20))
BEGIN
DECLARE AREAACTUAL VARCHAR(255);
DECLARE CANTIDAD INT;
SET @AREAACTUAL:=(SELECT area_nombre FROM area WHERE area_cod=ID);
IF @AREAACTUAL = NAREA THEN
	UPDATE area SET
	area_estado=ESTADO,
	area_nombre=NAREA
	WHERE area_cod=ID;
	SELECT 1;
ELSE
SET @CANTIDAD:=(SELECT COUNT(*) FROM area WHERE area_nombre=NAREA);
	IF @CANTIDAD=0 THEN
		UPDATE area SET
		area_estado=ESTADO,
		area_nombre=NAREA
		WHERE area_cod=ID;
		SELECT 1;	
	ELSE
		SELECT 2;	
	END IF;
END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_AUTORIDAD`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_AUTORIDAD`(IN `ID` INT, IN `AUTO1` VARCHAR(100), IN `CARGO1` VARCHAR(100), IN `GEN1` VARCHAR(20), IN `AUTO2` VARCHAR(100), IN `CARGO2` VARCHAR(100), IN `GEN2` VARCHAR(20), IN `AUTO3` VARCHAR(100), IN `CARGO3` VARCHAR(100), IN `GEN3` VARCHAR(20), IN `ESTADO` VARCHAR(20))
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM autoridades WHERE Autoridad_1=AUTO1 AND Autoridad_2=AUTO2 AND Autoridad_3=AUTO3 AND estado='ACTIVO');
IF @CANTIDAD=0 THEN
	UPDATE autoridades SET
	Autoridad_1=AUTO1,
	Cargo_auto1=CARGO1,
  genero1=GEN1,
	Autoridad_2=AUTO2,
	Cargo_auto2=CARGO2,
  genero2=GEN2,
	Autoridad_3=AUTO3,
	Cargo_auto3=CARGO3,
  genero3=GEN3,
	updated_at=NOW(),
	estado=ESTADO
	WHERE Cod_autoridad=ID;
	SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_BACHILLER`(IN `NDOCUMENTO` CHAR(20), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `CODIGO` CHAR(15), IN `SEXO` VARCHAR(20), IN `MOVIL` CHAR(9), IN `DIRECCION` VARCHAR(255), IN `EMAPER` VARCHAR(255), IN `EMAINSTI` VARCHAR(255), IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `OBERSER` VARCHAR(255), IN `IDEXPE` CHAR(12), IN `CED` INT, IN `IDESCUE` INT, IN `BACH` VARCHAR(255), IN `MODA` VARCHAR(255), IN `IDAUTO` INT, IN `FECHA` DATETIME, IN `ACUER` VARCHAR(255), IN `RESOL` VARCHAR(255), IN `EXPE` VARCHAR(255), IN `LIB` VARCHAR(255), IN `FOLI` VARCHAR(255), IN `REGIS` VARCHAR(255), IN `RUTA` VARCHAR(255), IN `IDMODA` INT, IN `MODO_ESTU` VARCHAR(100), IN `TRABA_INV` VARCHAR(255), IN `TURNITIN` VARCHAR(20), IN `PORCENTAJE` CHAR(3), IN `CENTRO_INVE` VARCHAR(255), IN `REGLA_META` TEXT, IN `PRO_BACH` VARCHAR(255), IN `PRO_INST` VARCHAR(255), IN `PRO_TITU` VARCHAR(255), IN `FECHA_MATRI_MOD` DATE, IN `FECHA_INIC_MOD` DATE, IN `FECHA_FIN_MOD` DATE, IN `MODO_SUSTE` VARCHAR(20), IN `IDDIPLO` INT, IN `FECHACU` DATE, IN `FECHAFIRMA` DATE, IN `RESOLDIPLO` VARCHAR(30), IN `FECHARESO` DATE, IN `NUMDIPLO` INT, IN `REGINUM` INT, IN `REGISLIB` INT, IN `REGISFOL` CHAR(8), IN `TIPODIPLO` CHAR(1), IN `FECHA_INI_TRA` DATE, IN `NROCREDI` INT, IN `NROOFICIO` VARCHAR(255), IN `FECHASECRE` DATE, IN `CICLO_TE` CHAR(4), IN `USU` INT, IN `DETETNICA` CHAR(1), IN `CODETNIA` INT, IN `DETLENGUA` CHAR(1), IN `CODLENGUA` INT)
BEGIN
  DECLARE AÑO INT;
  DECLARE MES INT;
  DECLARE DIA INT;

  DECLARE AÑODIPLO INT;
  DECLARE MESDIPLO INT;
  DECLARE DIADIPLO INT;

  DECLARE NDOCUMENTOACTUAL INT;
  DECLARE verificar INT;

  SET @AÑO := (TIMESTAMPDIFF(YEAR, FECHAMATRI, FECHAEGRE));
  SET @MES := (TIMESTAMPDIFF(MONTH, FECHAMATRI, FECHAEGRE) % 12);
  SET @DIA := (FLOOR(TIMESTAMPDIFF(DAY, FECHAMATRI, FECHAEGRE) % 30.4375));

  SET @AÑODIPLO := (TIMESTAMPDIFF(YEAR, FECHA_INI_TRA, NOW()));
  SET @MESDIPLO := (TIMESTAMPDIFF(MONTH, FECHA_INI_TRA, NOW()) % 12);
  SET @DIADIPLO := (FLOOR(TIMESTAMPDIFF(DAY, FECHA_INI_TRA, NOW()) % 30.4375));

  SET @NDOCUMENTOACTUAL := (SELECT Dni FROM estudiante WHERE Dni = NDOCUMENTO);

  -- Verificar duplicados antes de proceder con la actualización
  -- Primer conteo para verificar si existen otros diplomas duplicados
SET @verificar := (
  SELECT COUNT(*) 
  FROM diploma d
  INNER JOIN modalidad m ON d.id_modalidad = m.Id_modalidad
  INNER JOIN expediente e ON m.Id_expediente = e.Id_expediente
  INNER JOIN escuela_profesional ep ON e.Id_escuela = ep.Id_escuela
  WHERE ep.Grado_academico = 'BACHILLER'
    AND (
        d.Resolucion_numero = RESOLDIPLO
        OR d.Diploma_numero = NUMDIPLO
        OR (d.Registro_numero = REGINUM AND Id_Diploma != IDDIPLO)
    )
);

-- Validación de condiciones de coincidencia para evitar operaciones con duplicados
IF @verificar > 0 THEN
  SET @verificar := (
    SELECT COUNT(*) 
    FROM diploma d
    INNER JOIN modalidad m ON d.id_modalidad = m.Id_modalidad
    INNER JOIN expediente e ON m.Id_expediente = e.Id_expediente
    INNER JOIN escuela_profesional ep ON e.Id_escuela = ep.Id_escuela
    WHERE ep.Grado_academico = 'BACHILLER'
      AND d.Resolucion_numero = RESOLDIPLO
      AND d.Diploma_numero = NUMDIPLO
      AND d.Registro_numero = REGINUM
      AND Id_Diploma = IDDIPLO
  );
   IF @verificar = 0 THEN
      SELECT 2;
    END IF;
  END IF;


  IF @NDOCUMENTOACTUAL = NDOCUMENTO THEN
    UPDATE estudiante
    SET	
      Dni = NDOCUMENTO,
      Codigo = CODIGO,
      Nombres = NOMBRE,
      Apellido_paterno = APEPAT,
      Apellido_materno = APEMAT,
      Sexo = SEXO,
      Celular = MOVIL,
      Direccion = DIRECCION,
      Fecha_matricula = FECHAMATRI,
      Fecha_egreso = FECHAEGRE,
      correo_personal = EMAPER,
      correo_institucional = EMAINSTI,
      Observaciones = OBERSER,
      Años_transcurridos = @AÑO,
      Meses_transcurridos = @MES,
      Dias_transcurridos = @DIA,
      id_usuario = USU,
      updated_at = CURDATE()
    WHERE Dni = NDOCUMENTO;

  UPDATE expediente 
    SET
      Id_escuela = IDESCUE,
      Grado_bachiller_de = BACH,
      Modalidad = MODA,
      Acto_academico = '',
      Acuerdo = ACUER,
      Resolucion_rectoral_N = RESOL,
      Expedicion = EXPE,
      Libro = LIB,
      Folio = FOLI,
      Registro = REGIS,
      Archivo = RUTA,
      Id_usuario = USU,
	 id_autoridad=IDAUTO,
      estado = 'PROCESO',
      id_usuario = USU,
      DET_ETNICA=DETETNICA,
      COD_ETNIA=CODETNIA,
      	DET_LENGUA=DETLENGUA,
        COD_LENGUA=CODLENGUA,
       created_at = FECHA,
      updated_at = FECHA
    WHERE Id_expediente = IDEXPE;

		IF  MODA = 'BACHILLER AUTOMATICO' THEN


    UPDATE modalidad 
    SET
      Modo_obtencion = MODA,
      Abreviatura_modo_estudio = 'P',
      Modo_estudio = MODO_ESTU,
      Trabajo_investigacion = TRABA_INV,
      Turnitin = TURNITIN,
      Porcentaje = PORCENTAJE,
      Centro_investigacion = CENTRO_INVE,
      Reglamento_metadado = REGLA_META,
      Proce_bachiller = PRO_BACH,
      Proce_insti_origen = PRO_INST,
      Proce_titulo_peda = PRO_TITU,
      Fecha_matricula_modalidad = FECHA_MATRI_MOD,
      Fecha_inicio_modalidad = FECHA_INIC_MOD,
      Fecha_fin_modalidad = FECHA_FIN_MOD,
      Modo_sustentacion = MODO_SUSTE,
            ciclo_tesis=CICLO_TE,

      Id_usuario = USU,
      updated_at = CURDATE(),
			lleno=0
    WHERE Id_modalidad = IDMODA;

	ELSE
UPDATE modalidad 
    SET
      Modo_obtencion = MODA,
      Abreviatura_modo_estudio = 'P',
      Modo_estudio = MODO_ESTU,
      Trabajo_investigacion = TRABA_INV,
      Turnitin = TURNITIN,
      Porcentaje = PORCENTAJE,
      Centro_investigacion = CENTRO_INVE,
      Reglamento_metadado = REGLA_META,
      Proce_bachiller = PRO_BACH,
      Proce_insti_origen = PRO_INST,
      Proce_titulo_peda = PRO_TITU,
      Fecha_matricula_modalidad = FECHA_MATRI_MOD,
      Fecha_inicio_modalidad = FECHA_INIC_MOD,
      Fecha_fin_modalidad = FECHA_FIN_MOD,
      Modo_sustentacion = MODO_SUSTE,
      ciclo_tesis=CICLO_TE,

      Id_usuario = USU,
      updated_at = CURDATE(),
			lleno=1
    WHERE Id_modalidad = IDMODA;

END IF;

    UPDATE diploma 
    SET
		  fecha_consejo_uni=FECHACU,
			fecha_firma=FECHAFIRMA,
      Resolucion_numero = RESOLDIPLO,
			fecha_resolucion=FECHARESO,
      Diploma_numero = NUMDIPLO,
      Registro_numero = REGINUM,
      Registro_libro = REGISLIB,
      Registro_folio = REGISFOL,
      Diploma_tipo_emitido = TIPODIPLO,
      Fecha_inicio_tramite = FECHA_INI_TRA,
      Fecha_finalizacion_tramite = CURDATE(),
      años_trans = @AÑODIPLO,
      mes_trans = @MESDIPLO,
      dia_trand = @DIADIPLO,
      Nro_creditos = NROCREDI,
      Nro_oficio = NROOFICIO,
			fecha_secreatria_general=FECHASECRE,
      id_usuario = USU,
      updated_at = CURDATE()
    WHERE Id_Diploma = IDDIPLO;

    SELECT 1;
  ELSE
    SELECT 2;
  END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_CARRERA`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_CARRERA`(IN `ID` INT, IN `ESCUE` CHAR(11), IN `NOMBRES` VARCHAR(100), IN `GRADOACA` VARCHAR(100), IN `ABRE` CHAR(2), IN `DENOMI` VARCHAR(100), IN `PROGRAMA` VARCHAR(100), IN `CRED` INT, IN `FACUL` INT, IN `ESTADO` VARCHAR(20))
BEGIN
DECLARE DENO VARCHAR(20);
DECLARE CANTIDAD INT;
SET @DENO:=(SELECT escuela_profesional.`Denominación_grado` FROM escuela_profesional WHERE Id_escuela=ID);
IF @DENO = DENOMI THEN
	UPDATE escuela_profesional SET
	Cod_Escuela=ESCUE,
	Nombre=NOMBRES,
	Grado_academico=GRADOACA,
	Abreviatura_grado=ABRE,
	Denominación_grado=DENOMI,
	Programa_estudio=PROGRAMA,
	Numero_creditos=CRED,
	Id_facultad=FACUL,
	updated_at=NOW(),
	estado=ESTADO
	WHERE Id_escuela=ID;
	SELECT 1;
ELSE
SET @CANTIDAD:=(SELECT COUNT(*) FROM escuela_profesional WHERE Nombre=NOMBRES AND Grado_academico=GRADOACA AND `Denominación_grado`=DENOMI);
IF @CANTIDAD=0 THEN
	UPDATE escuela_profesional SET
		Cod_Escuela=ESCUE,
	Nombre=NOMBRES,
	Grado_academico=GRADOACA,
	Abreviatura_grado=ABRE,
	Denominación_grado=DENOMI,
	Programa_estudio=PROGRAMA,
	Numero_creditos=CRED,
	Id_facultad=FACUL,
	updated_at=NOW(),
	estado=ESTADO
	WHERE Id_escuela=ID;
	SELECT 1;
ELSE
SELECT 2;

END IF;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_CEDE`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_CEDE`(IN `ID` INT, IN `CED` VARCHAR(255), IN `DESCRIP` VARCHAR(255), IN `ESTA` VARCHAR(100))
BEGIN
DECLARE CEDACTUAL CHAR(12);
DECLARE CANTIDAD INT;
SET @CEDACTUAL:=(SELECT cede_nombre FROM cede WHERE Id_cede=ID);
IF @CEDACTUAL = CED THEN
	UPDATE cede SET
	cede_nombre=CED,
	descripcion=DESCRIP,
	estado=ESTA,
	updated_at=NOW()
	WHERE Id_cede=ID;
	SELECT 1;
ELSE
SET @CANTIDAD:=(SELECT COUNT(*) FROM cede WHERE cede_nombre=CED);
IF @CANTIDAD=0 THEN
UPDATE cede SET
	cede_nombre=CED,
	descripcion=DESCRIP,
	estado=ESTA,
	updated_at=NOW()
	WHERE Id_cede=ID;
	SELECT 1;
ELSE
SELECT 2;

END IF;

END IF;



END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_COLACION`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_COLACION`(IN `ID` INT, IN `COLA` VARCHAR(255), IN `FECHACOLA` DATE, IN `FECHACUSCO` DATE, IN `FECHAANDAH` DATE, IN `FECHACONSEJO` DATE, IN `FECHAFIRMA` DATE, IN `FECHARESOL` DATE, IN `OFICIIO` VARCHAR(255))
BEGIN
DECLARE AÑO INT;
DECLARE FECHA_ACTUAL DATE;
DECLARE CANTIDAD INT;
SET @AÑO:=(SELECT YEAR(NOW()));
SET @FECHA_ACTUAL:=(SELECT colacion.fecha_colación FROM colacion WHERE colacion.id_colacion=ID);
IF @FECHA_ACTUAL = FECHACOLA THEN
	UPDATE colacion SET
	año=@AÑO,
	nombre_colacion=COLA,
	fecha_colación=FECHACOLA,
    fecha_cusco=FECHACUSCO,
    fecha_andahuaylas=FECHAANDAH,
	fecha_consejo_uni=FECHACONSEJO,
	fecha_firma_consejo=FECHAFIRMA,
	fecha_resolucion=FECHARESOL,
	numero_oficio=OFICIIO,
	updated_at=NOW()
	WHERE id_colacion=ID;
	SELECT 1;
ELSE
SET @CANTIDAD:=(SELECT COUNT(*) FROM colacion WHERE colacion.`fecha_colación`=FECHACOLA);
IF @CANTIDAD=0 THEN
	UPDATE colacion SET
	año=@AÑO,
	nombre_colacion=COLA,
	fecha_colación=FECHACOLA,
     fecha_cusco=FECHACUSCO,
    fecha_andahuaylas=FECHAANDAH,
	fecha_consejo_uni=FECHACONSEJO,
	fecha_firma_consejo=FECHAFIRMA,
	fecha_resolucion=FECHARESOL,
	numero_oficio=OFICIIO,
	updated_at=NOW()
	WHERE id_colacion=ID;
	SELECT 1;
ELSE
SELECT 2;

END IF;

END IF;



END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_COLACION_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_COLACION_POS`(IN `ID` INT, IN `COLA` VARCHAR(255), IN `FECHACOLA` DATE, IN `FECHACONSEJO` DATE, IN `FECHAFIRMA` DATE, IN `FECHARESOL` DATE, IN `OFICIIO` VARCHAR(255))
BEGIN
DECLARE AÑO INT;
DECLARE FECHA_ACTUAL DATE;
DECLARE CANTIDAD INT;
SET @AÑO:=(SELECT YEAR(NOW()));
SET @FECHA_ACTUAL:=(SELECT colacion_posgrado.fecha_colación FROM colacion_posgrado WHERE colacion_posgrado.id_colacion=ID);
IF @FECHA_ACTUAL = FECHACOLA THEN
	UPDATE colacion_posgrado SET
	año=@AÑO,
	nombre_colacion=COLA,
	fecha_colación=FECHACOLA,
	fecha_consejo_uni=FECHACONSEJO,
	fecha_firma_consejo=FECHAFIRMA,
	fecha_resolucion=FECHARESOL,
	numero_oficio=OFICIIO,
	updated_at=NOW()
	WHERE id_colacion=ID;
	SELECT 1;
ELSE
SET @CANTIDAD:=(SELECT COUNT(*) FROM colacion_posgrado WHERE colacion_posgrado.`fecha_colación`=FECHACOLA);
IF @CANTIDAD=0 THEN
	UPDATE colacion_posgrado SET
	año=@AÑO,
	nombre_colacion=COLA,
	fecha_colación=FECHACOLA,
	fecha_consejo_uni=FECHACONSEJO,
	fecha_firma_consejo=FECHAFIRMA,
	fecha_resolucion=FECHARESOL,
	numero_oficio=OFICIIO,
	updated_at=NOW()
	WHERE id_colacion=ID;
	SELECT 1;
ELSE
SELECT 2;

END IF;

END IF;



END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_EMPLEADO`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_EMPLEADO`(IN `ID` INT, IN `NDOCUMENTO` CHAR(12), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `FECHA` DATE, IN `MOVIL` CHAR(9), IN `MODALIDAD` VARCHAR(255), IN `DIRECCION` VARCHAR(255), IN `EMAIL` VARCHAR(255), IN `ESTADO` VARCHAR(20))
BEGIN
DECLARE NDOCUMENTOACTUAL CHAR(12);
DECLARE CANTIDAD INT;
SET @NDOCUMENTOACTUAL:=(SELECT emple_nrodocumento FROM empleado WHERE empleado_id=ID);
IF @NDOCUMENTOACTUAL = NDOCUMENTO THEN
	UPDATE empleado SET
	emple_nrodocumento=NDOCUMENTO,
	emple_nombre=NOMBRE,
	emple_apepat=APEPAT,
	emple_apemat=APEMAT,
	emple_fechanacimiento=FECHA,
	emple_movil=MOVIL,
	empl_modalidad=MODALIDAD,
	emple_direccion=DIRECCION,
	emple_email=EMAIL,
	 emple_estatus=ESTADO
	WHERE empleado_id=ID;
	SELECT 1;
ELSE
SET @CANTIDAD:=(SELECT COUNT(*) FROM empleado WHERE emple_nrodocumento=NDOCUMENTO);
IF @CANTIDAD=0 THEN
UPDATE empleado SET
	emple_nrodocumento=NDOCUMENTO,
	emple_nombre=NOMBRE,
	emple_apepat=APEPAT,
	emple_apemat=APEMAT,
	emple_fechanacimiento=FECHA,
	emple_movil=MOVIL,
	empl_modalidad=MODALIDAD,
	emple_direccion=DIRECCION,
	emple_email=EMAIL,
	 emple_estatus=ESTADO
	WHERE empleado_id=ID;
	SELECT 1;
ELSE
SELECT 2;

END IF;

END IF;



END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_EMPLEADO_FOTO`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_EMPLEADO_FOTO`(IN `ID` INT, IN `RUTA` VARCHAR(255))
UPDATE empleado SET
empl_fotoperfil=RUTA
WHERE empleado_id=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_EMPRESA`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_EMPRESA`(IN `ID` INT, IN `NOMBRE` VARCHAR(250), IN `EMAIL` VARCHAR(250), IN `COD` VARCHAR(10), IN `TELEFONO` VARCHAR(20), IN `DIRECCION` VARCHAR(250))
UPDATE empresa SET
	emp_razon=NOMBRE,
	emp_email=EMAIL,
	emp_cod=COD,
	emp_telefono=TELEFONO,
	emp_direccion=DIRECCION
	WHERE empresa_id=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_EMPRESA_FOTO`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_EMPRESA_FOTO`(IN `ID` INT, IN `RUTA` VARCHAR(255))
UPDATE empresa SET
emp_logo=RUTA
WHERE empresa_id=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_ESTUDIANTE`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_ESTUDIANTE`(IN `NDOCUMENTO` CHAR(8), IN `CODIGO` CHAR(15), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `SEXO` VARCHAR(20), IN `MOVIL` CHAR(9), IN `DIRECCION` VARCHAR(255), IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `IDUSER` INT)
BEGIN
DECLARE NDOCUMENTOACTUAL CHAR(12);
DECLARE CANTIDAD INT;
DECLARE AÑO INT;
DECLARE MES INT;
DECLARE DIA INT;
SET @AÑO:=(TIMESTAMPDIFF( YEAR, FECHAMATRI, FECHAEGRE));
SET @MES:=(TIMESTAMPDIFF( MONTH, FECHAMATRI, FECHAEGRE) % 12);
SET @DIA:=(FLOOR( TIMESTAMPDIFF( DAY, FECHAMATRI, FECHAEGRE) % 30.4375 ));
SET @NDOCUMENTOACTUAL:=(SELECT Dni FROM estudiante WHERE Dni=NDOCUMENTO);
IF @NDOCUMENTOACTUAL = NDOCUMENTO THEN
	UPDATE estudiante SET
	Dni=NDOCUMENTO,
	Codigo=CODIGO,
	Nombres=NOMBRE,
	Apellido_paterno=APEPAT,
	Apellido_materno=APEMAT,
	Sexo=SEXO,
	Celular=MOVIL,
	Direccion=DIRECCION,
	Fecha_matricula=FECHAMATRI,
	Fecha_egreso=FECHAEGRE,
	Años_transcurridos=@AÑO,
	Meses_transcurridos=@MES,
	Dias_transcurridos=@DIA,
	id_usuario=IDUSER,
	 updated_at=CURDATE()
	WHERE Dni=NDOCUMENTO;
	SELECT 1;
ELSE
SET @CANTIDAD:=(SELECT COUNT(*) FROM estudiante WHERE Dni=NDOCUMENTO);
IF @CANTIDAD=0 THEN
UPDATE estudiante SET
	Dni=NDOCUMENTO,
	Codigo=CODIGO,
	Nombres=NOMBRE,
	Apellido_paterno=APEPAT,
	Apellido_materno=APEMAT,
	Sexo=SEXO,
	Celular=MOVIL,
	Direccion=DIRECCION,
	Fecha_matricula=FECHAMATRI,
	Fecha_egreso=FECHAEGRE,
	Años_transcurridos=@AÑO,
	Meses_transcurridos=@MES,
	Dias_transcurridos=@DIA,
	id_usuario=IDUSER,
	 updated_at=CURDATE()
	WHERE Dni=NDOCUMENTO;
	SELECT 1;
ELSE
SELECT 2;

END IF;

END IF;



END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_ESTUDIANTE_CON_FOTO`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_ESTUDIANTE_CON_FOTO`(IN `_dni` VARCHAR(20), IN `_codigo` VARCHAR(20), IN `_nombres` VARCHAR(100), IN `_apepa` VARCHAR(50), IN `_apema` VARCHAR(50), IN `_sexo` CHAR(1), IN `_celular` VARCHAR(15), IN `_direc` TEXT, IN `_fecha_matr` DATE, IN `_fecha_egre` DATE, IN `_id_usuario` INT, IN `_foto` VARCHAR(255))
BEGIN
    DECLARE _AÑO INT;
    DECLARE _MES INT;
    DECLARE _DIA INT;
    
    -- 1. Calcular tiempos transcurridos (Igual que el SP original)
    SET _AÑO := (TIMESTAMPDIFF( YEAR, _fecha_matr, _fecha_egre));
    SET _MES := (TIMESTAMPDIFF( MONTH, _fecha_matr, _fecha_egre) % 12);
    SET _DIA := (FLOOR( TIMESTAMPDIFF( DAY, _fecha_matr, _fecha_egre) % 30.4375 ));
    
    -- 2. Verificar si existe el estudiante
    IF EXISTS (SELECT 1 FROM estudiante WHERE Dni = _dni) THEN
        UPDATE estudiante 
        SET 
            Codigo = _codigo,
            Nombres = _nombres,
            Apellido_paterno = _apepa,
            Apellido_materno = _apema,
            Sexo = _sexo,
            Celular = _celular,
            Direccion = _direc,
            Fecha_matricula = _fecha_matr,
            Fecha_egreso = _fecha_egre,
            Años_transcurridos = _AÑO,
            Meses_transcurridos = _MES,
            Dias_transcurridos = _DIA,
            foto_pasaporte = _foto,
            id_usuario = _id_usuario, -- Usando el nombre de columna correcto
            updated_at = NOW()        -- Usando el nombre de columna correcto
        WHERE Dni = _dni;
        
        SELECT 1;
    ELSE
        SELECT 0;
    END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_ESTUDIANTE_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_ESTUDIANTE_POS`(IN `NDOCUMENTO` CHAR(20), IN `CODIGO` CHAR(15), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `SEXO` VARCHAR(20), IN `MOVIL` CHAR(9), IN `DIRECCION` TEXT, IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `IDUSER` INT, IN `FOTO` VARCHAR(255))
BEGIN
    DECLARE NDOCUMENTOACTUAL CHAR(20);
    DECLARE AÑO INT;
    DECLARE MES INT;
    DECLARE DIA INT;
    
    SET @AÑO := (TIMESTAMPDIFF( YEAR, FECHAMATRI, FECHAEGRE));
    SET @MES := (TIMESTAMPDIFF( MONTH, FECHAMATRI, FECHAEGRE) % 12);
    SET @DIA := (FLOOR( TIMESTAMPDIFF( DAY, FECHAMATRI, FECHAEGRE) % 30.4375 ));
    
    SET @NDOCUMENTOACTUAL := (SELECT Dni FROM estudiante_posgrado WHERE Dni = NDOCUMENTO);
    
    IF @NDOCUMENTOACTUAL IS NOT NULL THEN
        UPDATE estudiante_posgrado SET
            Codigo = CODIGO,
            Nombres = NOMBRE,
            Apellido_paterno = APEPAT,
            Apellido_materno = APEMAT,
            Sexo = SEXO,
            Celular = MOVIL,
            Direccion = DIRECCION,
            Fecha_matricula = FECHAMATRI,
            Fecha_egreso = FECHAEGRE,
            Años_transcurridos = @AÑO,
            Meses_transcurridos = @MES,
            Dias_transcurridos = @DIA,
            id_usuario = IDUSER,
            foto_pasaporte = (CASE WHEN FOTO = '' THEN foto_pasaporte ELSE FOTO END),
            updated_at = NOW()
        WHERE Dni = NDOCUMENTO;
        SELECT 1;
    ELSE
        SELECT 2; -- No existe
    END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_EXPEDIENTE_BA`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_EXPEDIENTE_BA`(IN `ID` CHAR(12), IN `CED` INT, IN `DNI` CHAR(8), IN `IDESCUE` INT, IN `DENO` VARCHAR(255), IN `ACUER` VARCHAR(255), IN `RESOL` VARCHAR(255), IN `FECHA` DATE, IN `EXPE` VARCHAR(255), IN `LIB` VARCHAR(255), IN `FOLI` VARCHAR(255), IN `REGIS` VARCHAR(255), IN `RUTA` VARCHAR(255), IN `AUTORIDAD` INT, IN `IDUSER` INT)
UPDATE expediente SET
	Id_cede=CED,
	Dni=DNI,
	Id_escuela=IDESCUE,
	Grado_bachiller_de=DENO,
	Acuerdo=ACUER,
	Resolucion_rectoral_N=RESOL,
	Fecha=FECHA,
	Expedicion=EXPE,
	Libro=LIB,
	Folio=FOLI,
	Registro=REGIS,
	Archivo=RUTA,
	Id_autoridad=AUTORIDAD,
	Id_usuario=IDUSER,
	updated_at=NOW()
	WHERE Id_expediente=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_EXPEDIENTE_TI`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_EXPEDIENTE_TI`(IN `ID` CHAR(12), IN `CED` INT, IN `DNI` CHAR(8), IN `IDESCUE` INT, IN `TITU` VARCHAR(255), IN `MODA` VARCHAR(255), IN `ACTOACA` VARCHAR(255), IN `ACUER` VARCHAR(255), IN `RESOL` VARCHAR(255), IN `FECHA` DATE, IN `EXPE` VARCHAR(255), IN `LIB` VARCHAR(255), IN `FOLI` VARCHAR(255), IN `REGIS` VARCHAR(255), IN `RUTA` VARCHAR(255), IN `AUTORIDAD` INT, IN `IDUSER` INT)
UPDATE expediente SET
	Id_cede=CED,
	Dni=DNI,
	Id_escuela=IDESCUE,
	Titulo_de =TITU,
	modalidad=MODA,
	Acto_academico=ACTOACA,
	Acuerdo=ACUER,
	Resolucion_rectoral_N=RESOL,
	Fecha=FECHA,
	Expedicion=EXPE,
	Libro=LIB,
	Folio=FOLI,
	Registro=REGIS,
	Archivo=RUTA,
	Id_autoridad=AUTORIDAD,
	Id_usuario=IDUSER,
	updated_at=NOW()
	WHERE Id_expediente=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_FACULTAD`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_FACULTAD`(IN `ID` INT, IN `FACULTAD` VARCHAR(50), IN `AUTO` INT, IN `ESTA` VARCHAR(20))
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM facultad WHERE Nombre=FACULTAD AND Cod_autoridad=AUTO);
IF @CANTIDAD=0 THEN
	UPDATE facultad SET
	Nombre=FACULTAD,
	Cod_autoridad=AUTO,
	estado=ESTA,
	updated_at=NOW()
	WHERE Cod_facultad=ID;
	SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_INFORME`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_INFORME`(IN `ID` INT, IN `NUM` INT)
UPDATE informe
SET informe.number_informe=NUM
WHERE informe.id_informe=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_INFORME_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_INFORME_POS`(IN `ID` INT, IN `NUM` INT)
UPDATE informe_posgrado
SET informe_posgrado.number_informe=NUM
WHERE informe_posgrado.id_informe=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_MODALIDAD_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_MODALIDAD_BACHILLER`(IN `ID_MODA` INT, IN `EXPE_ACT` CHAR(12), IN `EXPE` VARCHAR(12), IN `MODO_OB` VARCHAR(150), IN `MODO_ESTU` VARCHAR(100), IN `PRO_BACH` VARCHAR(255), IN `PRO_INST` VARCHAR(255), IN `PRO_TITU` VARCHAR(255), IN `USU` INT)
BEGIN
DECLARE CANTIDAD INT;
IF EXPE_ACT = EXPE THEN
	UPDATE modalidad SET
	Modo_obtencion=MODO_OB,
	Modo_estudio=MODO_ESTU,
	Proce_bachiller=PRO_BACH,
	Proce_insti_origen=PRO_INST,
	Proce_titulo_peda=PRO_TITU,
	Id_usuario=USU,
	Id_expediente=EXPE,
	updated_at=NOW()
	WHERE Id_modalidad=ID_MODA;
	
	SELECT 1;
ELSE
IF EXPE_ACT <> EXPE THEN
	UPDATE modalidad SET
	Modo_obtencion=MODO_OB,
	Modo_estudio=MODO_ESTU,
	Proce_bachiller=PRO_BACH,
	Proce_insti_origen=PRO_INST,
	Proce_titulo_peda=PRO_TITU,
	Id_usuario=USU,
	Id_expediente=EXPE,
	updated_at=NOW()
	WHERE Id_modalidad=ID_MODA;
UPDATE expediente
SET expediente.estado='PENDIENTE'
WHERE expediente.Id_expediente=EXPE_ACT;
UPDATE expediente
SET expediente.estado='EN PROCESO'
WHERE expediente.Id_expediente=EXPE;
	SELECT 1;
ELSE
SELECT 2;

END IF;

END IF;



END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_MODALIDAD_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_MODALIDAD_POSGRADO`(IN `ID_MODA` INT, IN `MODO_OB` VARCHAR(150), IN `MODO_ESTU` VARCHAR(100), IN `TRABA_INV` VARCHAR(255), IN `TURNITIN` VARCHAR(20), IN `PORCENTAJE` CHAR(3), IN `CENTRO_INVE` VARCHAR(255), IN `REGLA_META` TEXT, IN `PROPAIS` VARCHAR(255), IN `PROUNI` VARCHAR(255), IN `PROGRADO` VARCHAR(255), IN `FECHA_MATRI_MOD` DATE, IN `FECHA_INIC_MOD` DATE, IN `FECHA_FIN_MOD` DATE, IN `MODO_SUSTE` VARCHAR(20), IN `USU` INT)
BEGIN

	UPDATE modalidad_posgrado SET
	Modo_obtencion=MODO_OB,
	Modo_estudio=MODO_ESTU,
	Trabajo_investigacion=TRABA_INV,
	Turnitin=TURNITIN,
	Porcentaje=PORCENTAJE,
	Centro_investigacion=CENTRO_INVE,
	Reglamento_metadado=REGLA_META,
	Proce_pais_ext=`PROPAIS`,
	Proce_univ_ext=`PROUNI`,
	Proce_grado_ext=`PROGRADO`,
	Fecha_matricula_modalidad=FECHA_MATRI_MOD,
	Fecha_inicio_modalidad=FECHA_INIC_MOD,
	Fecha_fin_modalidad=FECHA_FIN_MOD,
	Modo_sustentacion=MODO_SUSTE,
	Id_usuario=USU,
	updated_at=NOW(),
	lleno=1
	WHERE Id_modalidad=ID_MODA;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_MODALIDAD_TITULO`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_MODALIDAD_TITULO`(IN `ID_MODA` INT, IN `MODO_OB` VARCHAR(150), IN `MODO_ESTU` VARCHAR(100), IN `TRABA_INV` VARCHAR(255), IN `TURNITIN` VARCHAR(20), IN `PORCENTAJE` CHAR(3), IN `CENTRO_INVE` VARCHAR(255), IN `REGLA_META` TEXT, IN `PRO_BACH` VARCHAR(255), IN `PRO_INST` VARCHAR(255), IN `PRO_TITU` VARCHAR(255), IN `FECHA_MATRI_MOD` DATE, IN `FECHA_INIC_MOD` DATE, IN `FECHA_FIN_MOD` DATE, IN `MODO_SUSTE` VARCHAR(20), IN `USU` INT)
BEGIN

	UPDATE modalidad SET
	Modo_obtencion=MODO_OB,
	Modo_estudio=MODO_ESTU,
	Trabajo_investigacion=TRABA_INV,
	Turnitin=TURNITIN,
	Porcentaje=PORCENTAJE,
	Centro_investigacion=CENTRO_INVE,
	Reglamento_metadado=REGLA_META,
	Proce_bachiller=PRO_BACH,
	Proce_insti_origen=PRO_INST,
	Proce_titulo_peda=PRO_TITU,
	Fecha_matricula_modalidad=FECHA_MATRI_MOD,
	Fecha_inicio_modalidad=FECHA_INIC_MOD,
	Fecha_fin_modalidad=FECHA_FIN_MOD,
	Modo_sustentacion=MODO_SUSTE,
	Id_usuario=USU,
	updated_at=NOW(),
	lleno=1
	WHERE Id_modalidad=ID_MODA;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_POSGRADO`(IN `NDOCUMENTO` CHAR(20), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `CODIGO` CHAR(15), IN `SEXO` VARCHAR(20), IN `MOVIL` CHAR(9), IN `DIRECCION` VARCHAR(255), IN `EMAPER` VARCHAR(255), IN `EMAINSTI` VARCHAR(255), IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `OBERSER` VARCHAR(255), IN `IDEXPE` CHAR(12), IN `IDPROGRA` INT, IN `MAES` VARCHAR(255), IN `MODA` VARCHAR(255), IN `IDAUTO` INT, IN `FECHA` DATE, IN `ACTOACA` VARCHAR(255), IN `ACUER` VARCHAR(255), IN `RESOL` VARCHAR(255), IN `EXPE` VARCHAR(255), IN `LIB` VARCHAR(255), IN `FOLI` VARCHAR(255), IN `REGIS` VARCHAR(255), IN `RUTA` VARCHAR(255), IN `IDMODA` INT, IN `MODO_ESTU` VARCHAR(100), IN `TRABA_INV` VARCHAR(255), IN `TURNITIN` VARCHAR(20), IN `PORCENTAJE` CHAR(3), IN `CENTRO_INVE` VARCHAR(255), IN `REGLA_META` TEXT, IN `PRO_PAIS` VARCHAR(255), IN `PRO_UNI` VARCHAR(255), IN `PRO_GRADO` VARCHAR(255), IN `FECHA_MATRI_MOD` DATE, IN `FECHA_INIC_MOD` DATE, IN `FECHA_FIN_MOD` DATE, IN `MODO_SUSTE` VARCHAR(20), IN `IDDIPLO` INT, IN `FECHACU` DATE, IN `FECHAFIRMA` DATE, IN `RESOLDIPLO` VARCHAR(30), IN `FECHARESO` DATE, IN `NUMDIPLO` INT, IN `REGINUM` INT, IN `REGISLIB` INT, IN `REGISFOL` VARCHAR(100), IN `TIPODIPLO` CHAR(1), IN `FECHA_INI_TRA` DATE, IN `NROCREDI` INT, IN `NROOFICIO` VARCHAR(255), IN `FECHASECRE` DATE, IN `USU` INT, IN `DET_ETNICA_v` CHAR(1), IN `COD_ETNIA_v` INT, IN `DET_LENGUA_v` CHAR(1), IN `COD_LENGUA_v` INT)
BEGIN
  DECLARE AÑO INT;
  DECLARE MES INT;
  DECLARE DIA INT;

  DECLARE AÑODIPLO INT;
  DECLARE MESDIPLO INT;
  DECLARE DIADIPLO INT;

  DECLARE NDOCUMENTOACTUAL INT;
  DECLARE verificar INT;

  SET @AÑO := (TIMESTAMPDIFF(YEAR, FECHAMATRI, FECHAEGRE));
  SET @MES := (TIMESTAMPDIFF(MONTH, FECHAMATRI, FECHAEGRE) % 12);
  SET @DIA := (FLOOR(TIMESTAMPDIFF(DAY, FECHAMATRI, FECHAEGRE) % 30.4375));

  SET @AÑODIPLO := (TIMESTAMPDIFF(YEAR, FECHA_INI_TRA, NOW()));
  SET @MESDIPLO := (TIMESTAMPDIFF(MONTH, FECHA_INI_TRA, NOW()) % 12);
  SET @DIADIPLO := (FLOOR(TIMESTAMPDIFF(DAY, FECHA_INI_TRA, NOW()) % 30.4375));

  SET @NDOCUMENTOACTUAL := (SELECT Dni FROM estudiante_posgrado WHERE Dni = NDOCUMENTO);

  -- Verificar duplicados antes de proceder con la actualización
  SET @verificar := (SELECT COUNT(*) FROM diploma_posgrado
                     WHERE (Resolucion_numero = RESOLDIPLO OR Diploma_numero = NUMDIPLO OR Registro_numero = REGINUM AND Id_Diploma != IDDIPLO));

  IF @verificar > 0 THEN
    -- Verificar si los valores actuales coinciden con los nuevos valores
    SET @verificar := (SELECT COUNT(*) FROM diploma_posgrado 
                       WHERE (Resolucion_numero = RESOLDIPLO AND Diploma_numero = NUMDIPLO AND Registro_numero = REGINUM AND Id_Diploma = IDDIPLO));

    IF @verificar = 0 THEN
      SELECT 2;
    END IF;
  END IF;

  IF @NDOCUMENTOACTUAL = NDOCUMENTO THEN
    UPDATE estudiante_posgrado
    SET	
      Dni = NDOCUMENTO,
      Codigo = CODIGO,
      Nombres = NOMBRE,
      Apellido_paterno = APEPAT,
      Apellido_materno = APEMAT,
      Sexo = SEXO,
      Celular = MOVIL,
      Direccion = DIRECCION,
      Fecha_matricula = FECHAMATRI,
      Fecha_egreso = FECHAEGRE,
      correo_personal = EMAPER,
      correo_institucional = EMAINSTI,
      Observaciones = OBERSER,
      Años_transcurridos = @AÑO,
      Meses_transcurridos = @MES,
      Dias_transcurridos = @DIA,
      id_usuario = USU,
      updated_at = CURDATE()
    WHERE Dni = NDOCUMENTO;

    UPDATE expediente_posgrado 
    SET
      Id_programa = IDPROGRA,
      Grado_maestro_de = MAES,
      Modalidad = MODA,
      Acto_academico = ACTOACA,
      Acuerdo = ACUER,
      Resolucion_rectoral_N = RESOL,
      Expedicion = EXPE,
      Libro = LIB,
      Folio = FOLI,
      Registro = REGIS,
      Archivo = RUTA,
      Id_usuario = USU,
      estado = 'EN PROCESO',
      id_usuario = USU,
			id_autoridad=IDAUTO,
      created_at = FECHA,
      updated_at = CURDATE(),
      DET_ETNICA=DET_ETNICA_v,
      COD_ETNIA=COD_ETNIA_v,
      DET_LENGUA=DET_LENGUA_v,
      COD_LENGUA=COD_LENGUA_v
    WHERE Id_expediente = IDEXPE;

    UPDATE modalidad_posgrado
    SET
      Modo_obtencion = MODA,
      Abreviatura_modo_estudio = 'P',
      Modo_estudio = MODO_ESTU,
      Trabajo_investigacion = TRABA_INV,
      Turnitin = TURNITIN,
      Porcentaje = PORCENTAJE,
      Centro_investigacion = CENTRO_INVE,
      Reglamento_metadado = REGLA_META,
      Proce_pais_ext = PRO_PAIS,
      Proce_univ_ext = PRO_UNI,
      Proce_grado_ext = PRO_GRADO,
      Fecha_matricula_modalidad = FECHA_MATRI_MOD,
      Fecha_inicio_modalidad = FECHA_INIC_MOD,
      Fecha_fin_modalidad = FECHA_FIN_MOD,
      Modo_sustentacion = MODO_SUSTE,
      Id_usuario = USU,
      updated_at = CURDATE()
    WHERE Id_modalidad = IDMODA;

    UPDATE diploma_posgrado
    SET
		  fecha_consejo_uni=FECHACU,
			fecha_firma=FECHAFIRMA,
      Resolucion_numero = RESOLDIPLO,
			fecha_resolucion=FECHARESO,
      Diploma_numero = NUMDIPLO,
      Registro_numero = REGINUM,
      Registro_libro = REGISLIB,
      Registro_folio = REGISFOL,
      Diploma_tipo_emitido = TIPODIPLO,
      Fecha_inicio_tramite = FECHA_INI_TRA,
      Fecha_finalizacion_tramite = CURDATE(),
      años_trans = @AÑODIPLO,
      mes_trans = @MESDIPLO,
      dia_trand = @DIADIPLO,
      Nro_creditos = NROCREDI,
      Nro_oficio = NROOFICIO,
			fecha_secreatria_general=FECHASECRE,
      id_usuario = USU,
      updated_at = CURDATE()
    WHERE Id_Diploma = IDDIPLO;

    SELECT 1;
  ELSE
    SELECT 2;
  END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_PROGRAMA`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_PROGRAMA`(IN `ID` INT, IN `NOMBRES` VARCHAR(100), IN `GRADOACA` VARCHAR(100), IN `ABRE` CHAR(2), IN `DENOMI` VARCHAR(100), IN `PROGRAMA` VARCHAR(100), IN `CRED` INT, IN `DIRE` INT, IN `ESTADO` VARCHAR(20))
BEGIN
DECLARE DENO VARCHAR(20);
DECLARE CANTIDAD INT;
SET @DENO:=(SELECT programa_posgrado.`Denominación_grado` FROM programa_posgrado WHERE Id_programa=ID);
IF @DENO = DENOMI THEN
	UPDATE programa_posgrado SET
	Nombre=NOMBRES,
	Grado_academico=GRADOACA,
	Abreviatura_grado=ABRE,
	Denominación_grado=DENOMI,
	Programa_estudio=PROGRAMA,
	Numero_creditos=CRED,
	id_autoridad=DIRE,
	updated_at=NOW(),
	estado=ESTADO
	WHERE Id_programa=ID;
	SELECT 1;
ELSE
SET @CANTIDAD:=(SELECT COUNT(*) FROM programa_posgrado WHERE Nombre=NOMBRES AND `Denominación_grado`=DENOMI);
IF @CANTIDAD=0 THEN
	UPDATE programa_posgrado SET
	Nombre=NOMBRES,
	Grado_academico=GRADOACA,
	Abreviatura_grado=ABRE,
	Denominación_grado=DENOMI,
	Programa_estudio=PROGRAMA,
	Numero_creditos=CRED,
	id_autoridad=DIRE,
	updated_at=NOW(),
	estado=ESTADO
	WHERE Id_programa=ID;
	SELECT 1;
ELSE
SELECT 2;

END IF;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_TITULADO`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_TITULADO`(IN `NDOCUMENTO` CHAR(20), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `CODIGO` CHAR(15), IN `SEXO` VARCHAR(20), IN `MOVIL` CHAR(9), IN `DIRECCION` VARCHAR(255), IN `EMAPER` VARCHAR(255), IN `EMAINSTI` VARCHAR(255), IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `OBERSER` VARCHAR(255), IN `IDEXPE` CHAR(12), IN `CED` INT, IN `IDESCUE` INT, IN `TITU` VARCHAR(255), IN `MODA` VARCHAR(255), IN `ID_AUTO` INT, IN `FECHA` DATETIME, IN `ACTOACA` VARCHAR(255), IN `ACUER` VARCHAR(255), IN `RESOL` VARCHAR(255), IN `EXPE` VARCHAR(255), IN `LIB` VARCHAR(255), IN `FOLI` VARCHAR(255), IN `REGIS` VARCHAR(255), IN `RUTA` VARCHAR(255), IN `IDMODA` INT, IN `MODO_ESTU` VARCHAR(100), IN `TRABA_INV` VARCHAR(255), IN `TURNITIN` VARCHAR(20), IN `PORCENTAJE` CHAR(3), IN `CENTRO_INVE` VARCHAR(255), IN `REGLA_META` TEXT, IN `PRO_BACH` VARCHAR(255), IN `PRO_INST` VARCHAR(255), IN `PRO_TITU` VARCHAR(255), IN `FECHA_MATRI_MOD` DATE, IN `FECHA_INIC_MOD` DATE, IN `FECHA_FIN_MOD` DATE, IN `MODO_SUSTE` VARCHAR(20), IN `IDDIPLO` INT, IN `FECHACU` DATE, IN `FECHAFIRMA` DATE, IN `RESOLDIPLO` VARCHAR(30), IN `FECHARESO` DATE, IN `NUMDIPLO` INT, IN `REGINUM` INT, IN `REGISLIB` INT, IN `REGISFOL` CHAR(8), IN `TIPODIPLO` CHAR(1), IN `FECHA_INI_TRA` DATE, IN `NROCREDI` INT, IN `NROOFICIO` VARCHAR(255), IN `FECHASECRE` DATE, IN `USU` INT, IN `DETETNICA` CHAR(1), IN `CODETNIA` INT, IN `DETLENGUA` CHAR(1), IN `COD_LENGUA` INT)
BEGIN
  DECLARE AÑO INT;
  DECLARE MES INT;
  DECLARE DIA INT;

  DECLARE AÑODIPLO INT;
  DECLARE MESDIPLO INT;
  DECLARE DIADIPLO INT;

  DECLARE NDOCUMENTOACTUAL INT;
  DECLARE verificar INT;

  SET @AÑO := (TIMESTAMPDIFF(YEAR, FECHAMATRI, FECHAEGRE));
  SET @MES := (TIMESTAMPDIFF(MONTH, FECHAMATRI, FECHAEGRE) % 12);
  SET @DIA := (FLOOR(TIMESTAMPDIFF(DAY, FECHAMATRI, FECHAEGRE) % 30.4375));

  SET @AÑODIPLO := (TIMESTAMPDIFF(YEAR, FECHA_INI_TRA, NOW()));
  SET @MESDIPLO := (TIMESTAMPDIFF(MONTH, FECHA_INI_TRA, NOW()) % 12);
  SET @DIADIPLO := (FLOOR(TIMESTAMPDIFF(DAY, FECHA_INI_TRA, NOW()) % 30.4375));

  SET @NDOCUMENTOACTUAL := (SELECT Dni FROM estudiante WHERE Dni = NDOCUMENTO);

  -- Verificar duplicados antes de proceder con la actualización
SET @verificar := (
  SELECT COUNT(*) 
  FROM diploma d
  INNER JOIN modalidad m ON d.id_modalidad = m.Id_modalidad
  INNER JOIN expediente e ON m.Id_expediente = e.Id_expediente
  INNER JOIN escuela_profesional ep ON e.Id_escuela = ep.Id_escuela
  WHERE ep.Grado_academico = 'TITULO'
    AND (
        d.Resolucion_numero = RESOLDIPLO
        OR d.Diploma_numero = NUMDIPLO
        OR (d.Registro_numero = REGINUM AND Id_Diploma != IDDIPLO)
    )
);

-- Validación de condiciones de coincidencia para evitar operaciones con duplicados
IF @verificar > 0 THEN
  SET @verificar := (
    SELECT COUNT(*) 
    FROM diploma d
    INNER JOIN modalidad m ON d.id_modalidad = m.Id_modalidad
    INNER JOIN expediente e ON m.Id_expediente = e.Id_expediente
    INNER JOIN escuela_profesional ep ON e.Id_escuela = ep.Id_escuela
    WHERE ep.Grado_academico = 'TITULO'
      AND d.Resolucion_numero = RESOLDIPLO
      AND d.Diploma_numero = NUMDIPLO
      AND d.Registro_numero = REGINUM
      AND Id_Diploma = IDDIPLO
  );
   IF @verificar = 0 THEN
      SELECT 2;
    END IF;
  END IF;


  IF @NDOCUMENTOACTUAL = NDOCUMENTO THEN
    UPDATE estudiante
    SET	
      Dni = NDOCUMENTO,
      Codigo = CODIGO,
      Nombres = NOMBRE,
      Apellido_paterno = APEPAT,
      Apellido_materno = APEMAT,
      Sexo = SEXO,
      Celular = MOVIL,
      Direccion = DIRECCION,
      Fecha_matricula = FECHAMATRI,
      Fecha_egreso = FECHAEGRE,
      correo_personal = EMAPER,
      correo_institucional = EMAINSTI,
      Observaciones = OBERSER,
      Años_transcurridos = @AÑO,
      Meses_transcurridos = @MES,
      Dias_transcurridos = @DIA,
      id_usuario = USU,
      updated_at = CURDATE()
    WHERE Dni = NDOCUMENTO;

    UPDATE expediente 
    SET
      Id_escuela = IDESCUE,
      Titulo_de = TITU,
      Modalidad = MODA,
      Acto_academico = ACTOACA,
      Acuerdo = ACUER,
      Resolucion_rectoral_N = RESOL,
      Expedicion = EXPE,
      Libro = LIB,
      Folio = FOLI,
      Registro = REGIS,
      Archivo = RUTA,
      Id_usuario = USU,
      estado = 'PROCESO',
      id_usuario = USU,
	  id_autoridad=ID_AUTO,
      DET_ETNICA=DETETNICA,
      COD_ETNIA=CODETNIA,
      DET_LENGUA=DETLENGUA,
      COD_LENGUA=COD_LENGUA,
      created_at = FECHA,
      updated_at = FECHA
    WHERE Id_expediente = IDEXPE;

    UPDATE modalidad 
    SET
      Modo_obtencion = MODA,
      Abreviatura_modo_estudio = 'P',
      Modo_estudio = MODO_ESTU,
      Trabajo_investigacion = TRABA_INV,
      Turnitin = TURNITIN,
      Porcentaje = PORCENTAJE,
      Centro_investigacion = CENTRO_INVE,
      Reglamento_metadado = REGLA_META,
      Proce_bachiller = PRO_BACH,
      Proce_insti_origen = PRO_INST,
      Proce_titulo_peda = PRO_TITU,
      Fecha_matricula_modalidad = FECHA_MATRI_MOD,
      Fecha_inicio_modalidad = FECHA_INIC_MOD,
      Fecha_fin_modalidad = FECHA_FIN_MOD,
      Modo_sustentacion = MODO_SUSTE,
      Id_usuario = USU,
      updated_at = CURDATE()
    WHERE Id_modalidad = IDMODA;

    UPDATE diploma 
    SET
		  fecha_consejo_uni=FECHACU,
			fecha_firma=FECHAFIRMA,
      Resolucion_numero = RESOLDIPLO,
			fecha_resolucion=FECHARESO,
      Diploma_numero = NUMDIPLO,
      Registro_numero = REGINUM,
      Registro_libro = REGISLIB,
      Registro_folio = REGISFOL,
      Diploma_tipo_emitido = TIPODIPLO,
      Fecha_inicio_tramite = FECHA_INI_TRA,
      Fecha_finalizacion_tramite = CURDATE(),
      años_trans = @AÑODIPLO,
      mes_trans = @MESDIPLO,
      dia_trand = @DIADIPLO,
      Nro_creditos = NROCREDI,
      Nro_oficio = NROOFICIO,
			fecha_secreatria_general=FECHASECRE,
      id_usuario = USU,
      updated_at = CURDATE()
    WHERE Id_Diploma = IDDIPLO;

    SELECT 1;
  ELSE
    SELECT 2;
  END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_USUARIO`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_USUARIO`(IN `ID` VARCHAR(255), IN `IDEMPLEADO` INT, IN `IDAREA` INT, IN `ROL` VARCHAR(25), IN `SED` INT)
UPDATE usuario SET
usuario.empleado_id = IDEMPLEADO,
usuario.area_id=IDAREA,
usuario.usu_rol=ROL,
usuario.updated_at=NOW(),
usuario.id_sede=SED
WHERE usuario.usu_id=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_USUARIO_CONTRA`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_USUARIO_CONTRA`(IN `ID` INT, IN `CONTRA` VARCHAR(250))
UPDATE usuario SET
usuario.usu_contra=CONTRA
WHERE usuario.usu_id=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_MODIFICAR_USUARIO_ESTATUS`;
DELIMITER $$
CREATE PROCEDURE `SP_MODIFICAR_USUARIO_ESTATUS`(IN `ID` INT, IN `ESTATUS` VARCHAR(20))
UPDATE usuario SET
usuario.usu_estatus=ESTATUS
WHERE usuario.usu_id=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_PASAR_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_PASAR_BACHILLER`(IN `IDEXPE` CHAR(12), IN `IDAUTO` INT, IN `IDESCU` INT, IN `GRADO` VARCHAR(255), IN `MODA` VARCHAR(30))
BEGIN
    -- Actualización en la tabla expediente
    UPDATE expediente
    SET
        id_autoridad = IDAUTO,
        Id_escuela = IDESCU,
        Titulo_de = NULL,  -- Usar NULL si quieres dejar el campo vacío
        Grado_bachiller_de = GRADO,
        Modalidad = MODA
    WHERE Id_expediente = IDEXPE;

    -- Actualización en la tabla modalidad
    UPDATE modalidad
    SET
        Modo_obtencion = MODA
    WHERE Id_expediente = IDEXPE;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_PASAR_TITULADO`;
DELIMITER $$
CREATE PROCEDURE `SP_PASAR_TITULADO`(IN `IDEXPE` CHAR(12), IN `IDAUTO` INT, IN `IDESCU` INT, IN `GRADO` VARCHAR(255), IN `MODA` VARCHAR(30))
BEGIN
    -- Actualización en la tabla expediente
    UPDATE expediente
    SET
        id_autoridad = IDAUTO,
        Id_escuela = IDESCU,
        Titulo_de = GRADO,
        Grado_bachiller_de = NULL,
        Modalidad = MODA
    WHERE Id_expediente = IDEXPE;

    -- Actualización en la tabla modalidad
    UPDATE modalidad
    SET
        Modo_obtencion = MODA
    WHERE Id_expediente = IDEXPE;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_PUEDE_ACTUALIZAR_ESTUDIANTE`;
DELIMITER $$
CREATE PROCEDURE `SP_PUEDE_ACTUALIZAR_ESTUDIANTE`(IN `dni_param` VARCHAR(20))
BEGIN
    -- Retorna 1 si puede actualizar, 0 si ya tiene diploma
    SELECT 
        CASE 
            WHEN EXISTS (
                SELECT 1
                FROM expediente exp
                INNER JOIN modalidad m 
                    ON exp.Id_expediente = m.Id_expediente
                INNER JOIN diploma d 
                    ON m.Id_modalidad = d.id_modalidad
                WHERE exp.Dni = dni_param
                  AND d.estado = 'CON DIPLOMA'
            ) THEN 0
            ELSE 1
        END AS puede_actualizar;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_PUEDE_EDITAR_VAR_ETNICA`;
DELIMITER $$
CREATE PROCEDURE `SP_PUEDE_EDITAR_VAR_ETNICA`(IN `dni_param` VARCHAR(20))
BEGIN
    -- Retorna 1 si puede editar, 0 si está bloqueado
    SELECT 
        CASE 
            WHEN estado_var_etnica = 0 THEN 1
            ELSE 0
        END as puede_editar
    FROM estudiante
    WHERE Dni = dni_param;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_AREA`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_AREA`(IN `NAREA` VARCHAR(255))
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM area where area_nombre=NAREA);
IF @CANTIDAD = 0 THEN
INSERT INTO area(area_nombre,area_fecha_registro)VALUE(NAREA,NOW());
SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_AUTORIDAD`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_AUTORIDAD`(IN `AUTO1` VARCHAR(100), IN `CARGO1` VARCHAR(100), IN `GENE1` VARCHAR(20), IN `AUTO2` VARCHAR(100), IN `CARGO2` VARCHAR(100), IN `GENE2` VARCHAR(20), IN `AUTO3` VARCHAR(100), IN `CARGO3` VARCHAR(100), IN `GENE3` VARCHAR(20))
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM autoridades WHERE Autoridad_1=AUTO1 AND Autoridad_2=AUTO2 AND Autoridad_3=AUTO3);
IF @CANTIDAD=0 THEN
INSERT INTO autoridades(Autoridad_1,Cargo_auto1,genero1,Autoridad_2,Cargo_auto2,genero2,Autoridad_3,Cargo_auto3,genero3,created_at,updated_at,Id_empresa,estado)VALUES(AUTO1,CARGO1,GENE1,AUTO2,CARGO2,GENE2,AUTO3,CARGO3,GENE3,NOW(),'',2,'ACTIVO');
SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_BACHILLER`(IN `TIPODOC` VARCHAR(20), IN `NDOCUMENTO` CHAR(20), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `CODIGO` CHAR(15), IN `SEXO` VARCHAR(20), IN `MOVIL` CHAR(9), IN `DIRECCION` VARCHAR(255), IN `EMAPER` VARCHAR(255), IN `EMAINSTI` VARCHAR(255), IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `OBERSER` VARCHAR(255), IN `CED` INT, IN `IDESCUE` INT, IN `BACH` VARCHAR(255), IN `MODA` VARCHAR(255), IN `IDAUTO` INT, IN `FECHA` DATETIME, IN `ACUER` VARCHAR(255), IN `RESOL` VARCHAR(255), IN `EXPE` VARCHAR(255), IN `LIB` VARCHAR(255), IN `FOLI` VARCHAR(255), IN `REGIS` VARCHAR(255), IN `RUTA` VARCHAR(255), IN `MODO_ESTU` VARCHAR(100), IN `TRABA_INV` VARCHAR(255), IN `TURNITIN` VARCHAR(20), IN `PORCENTAJE` CHAR(3), IN `CENTRO_INVE` VARCHAR(255), IN `REGLA_META` TEXT, IN `PRO_BACH` VARCHAR(255), IN `PRO_INST` VARCHAR(255), IN `PRO_TITU` VARCHAR(255), IN `FECHA_MATRI_MOD` DATE, IN `FECHA_INIC_MOD` DATE, IN `FECHA_FIN_MOD` DATE, IN `MODO_SUSTE` VARCHAR(20), IN `USU` INT, IN `DETETNICA` CHAR(1), IN `CODETNIA` INT, IN `DETLENGUA` CHAR(1), IN `CODLENGUA` INT)
BEGIN
DECLARE AÑO INT;
DECLARE MES INT;
DECLARE DIA INT;
DECLARE cantidad INT;
DECLARE cod char(12);
DECLARE verificar INT;
DECLARE conteo INT;
DECLARE ulti int;
DECLARE ULID INT;


SET @AÑO:=(TIMESTAMPDIFF( YEAR, FECHAMATRI, FECHAEGRE));
SET @MES:=(TIMESTAMPDIFF( MONTH, FECHAMATRI, FECHAEGRE) % 12);
SET @DIA:=(FLOOR( TIMESTAMPDIFF( DAY, FECHAMATRI, FECHAEGRE) % 30.4375 ));
SET @cantidad :=(SELECT IFNULL(MAX(doc_ncorrelativo),0) FROM expediente );
IF @cantidad >= 1 AND @cantidad <= 8 THEN
SET @cod :=(SELECT CONCAT('E000000',(@cantidad+1)));
ELSEIF @cantidad >= 9 AND @cantidad <= 98 THEN
SET @cod :=(SELECT CONCAT('E00000',(@cantidad+1)));
ELSEIF @cantidad >= 99 AND @cantidad <= 998 THEN
SET @cod :=(SELECT CONCAT('E0000',(@cantidad+1)));
ELSEIF @cantidad >= 999 AND @cantidad <= 9998 THEN
SET @cod :=(SELECT CONCAT('E000',(@cantidad+1)));
ELSEIF @cantidad >= 9999 AND @cantidad <= 99998 THEN
SET @cod :=(SELECT CONCAT('E00',(@cantidad+1)));
ELSEIF @cantidad >= 99999 AND @cantidad <= 999998 THEN
SET @cod :=(SELECT CONCAT('E0',(@cantidad+1)));
ELSEIF @cantidad >= 999999 THEN
SET @cod :=(SELECT CONCAT('E',(@cantidad+1)));
ELSE
SET @cod :=(SELECT CONCAT('E0000001'));
END IF;
SET @verificar:=(SELECT COUNT(*) FROM expediente where Dni=NDOCUMENTO and Id_escuela=IDESCUE);
IF @verificar = 0 THEN
SET @conteo:=(SELECT COUNT(*) FROM estudiante where Dni=NDOCUMENTO);
	IF @conteo > 0 THEN
	UPDATE estudiante SET
	Codigo=CODIGO,
	Nombres=NOMBRE,
	Apellido_paterno=APEPAT,
	Apellido_materno=APEMAT,
	Sexo=SEXO,
	Celular=MOVIL,
	Direccion=DIRECCION,
	Fecha_matricula=FECHAMATRI,
	Fecha_egreso=FECHAEGRE,
	correo_personal=EMAPER,
	correo_institucional=EMAINSTI,
	Observaciones = OBERSER,
	Años_transcurridos=@AÑO,
	Meses_transcurridos=@MES,
	Dias_transcurridos=@DIA,
	id_usuario=USU,
	 updated_at=NOW()
	WHERE Dni=NDOCUMENTO;
  
   
  IF CED=1 THEN 
	INSERT INTO expediente(Id_expediente,Id_cede,Dni,Id_escuela,Titulo_de,Grado_bachiller_de,Modalidad,Acto_academico,Acuerdo,Resolucion_rectoral_N,Expedicion,Libro,Folio,Registro,Archivo,Id_usuario,estado,created_at,updated_at,id_autoridad,doc_ncorrelativo,aumento,DET_ETNICA,COD_ETNIA,DET_LENGUA,COD_LENGUA) VALUES(@cod,CED,NDOCUMENTO,IDESCUE,'',BACH,MODA,'',ACUER,RESOL,EXPE,LIB,FOLI,REGIS,RUTA,USU,'PENDIENTE',FECHA,'',IDAUTO,(@cantidad+1),0,DETETNICA,CODETNIA,DETLENGUA,CODLENGUA);
  ELSE
  		INSERT INTO expediente(Id_expediente,Id_cede,Dni,Id_escuela,Titulo_de,Grado_bachiller_de,Modalidad,Acto_academico,Acuerdo,Resolucion_rectoral_N,Expedicion,Libro,Folio,Registro,Archivo,Id_usuario,estado,created_at,updated_at,id_autoridad,doc_ncorrelativo,aumento,DET_ETNICA,COD_ETNIA,DET_LENGUA,COD_LENGUA) VALUES(@cod,CED,NDOCUMENTO,IDESCUE,'',BACH,MODA,'',ACUER,RESOL,EXPE,LIB,FOLI,REGIS,RUTA,USU,'PENDIENTE',FECHA,'',IDAUTO,(@cantidad+1),0,DETETNICA,CODETNIA,DETLENGUA,CODLENGUA);
END IF;
  


	IF  MODA = 'BACHILLER AUTOMATICO' THEN

	INSERT INTO modalidad(Modo_obtencion,Abreviatura_modo_estudio,Modo_estudio,Trabajo_investigacion,Turnitin,Porcentaje,Centro_investigacion,Reglamento_metadado,Proce_bachiller,Proce_insti_origen,Proce_titulo_peda,Fecha_matricula_modalidad,Fecha_inicio_modalidad,Fecha_fin_modalidad,Modo_sustentacion,Id_usuario,Id_expediente,created_at,updated_at,lleno)VALUES(MODA,'P',MODO_ESTU,TRABA_INV,TURNITIN,PORCENTAJE,CENTRO_INVE,REGLA_META,PRO_BACH,PRO_INST,PRO_TITU,FECHA_MATRI_MOD,FECHA_INIC_MOD,FECHA_FIN_MOD,MODO_SUSTE,USU,@cod,NOW(),'',1);
	
	ELSE
	INSERT INTO modalidad(Modo_obtencion,Abreviatura_modo_estudio,Modo_estudio,Trabajo_investigacion,Turnitin,Porcentaje,Centro_investigacion,Reglamento_metadado,Proce_bachiller,Proce_insti_origen,Proce_titulo_peda,Fecha_matricula_modalidad,Fecha_inicio_modalidad,Fecha_fin_modalidad,Modo_sustentacion,Id_usuario,Id_expediente,created_at,updated_at,lleno)VALUES(MODA,'P',MODO_ESTU,TRABA_INV,TURNITIN,PORCENTAJE,CENTRO_INVE,REGLA_META,PRO_BACH,PRO_INST,PRO_TITU,FECHA_MATRI_MOD,FECHA_INIC_MOD,FECHA_FIN_MOD,MODO_SUSTE,USU,@cod,NOW(),'',0);

	END IF;
	SET @ulti:=(SELECT MAX(Id_modalidad) AS id FROM modalidad);
SET @ULID:=(SELECT MAX(colacion.id_colacion) FROM colacion);

	INSERT INTO diploma(fecha_consejo_uni,fecha_firma,Resolucion_numero,fecha_resolucion,Diploma_numero,Registro_numero,Registro_libro,Registro_folio,Diploma_tipo_emitido,Fecha_inicio_tramite,Fecha_finalizacion_tramite,años_trans,mes_trans,dia_trand,Nro_creditos,Nro_oficio,fecha_secreatria_general,id_usuario,id_modalidad,id_colacion,created_at,updated_at,estado,estado_diploma_escaneo) VALUES('','','','','','','','','','','','','','','','','',USU,@ulti,@ULID,NOW(),NOW(),'SIN DIPLOMA','NO');
	SELECT 1;



	ELSE
	INSERT INTO estudiante(tipo_documento,Dni,Codigo,Nombres,Apellido_paterno,Apellido_materno,Sexo,Celular,Direccion,Fecha_matricula,Fecha_egreso,correo_personal,correo_institucional,Observaciones,Años_transcurridos,Meses_transcurridos,Dias_transcurridos,id_usuario,created_at,updated_at)VALUES(TIPODOC,NDOCUMENTO,CODIGO,NOMBRE,APEPAT,APEMAT,SEXO,MOVIL,DIRECCION,FECHAMATRI,FECHAEGRE,EMAPER,EMAINSTI,OBERSER,@AÑO,@MES,@DIA,USU,CURDATE(),'');
  IF CED=1 THEN 
	INSERT INTO expediente(Id_expediente,Id_cede,Dni,Id_escuela,Titulo_de,Grado_bachiller_de,Modalidad,Acto_academico,Acuerdo,Resolucion_rectoral_N,Expedicion,Libro,Folio,Registro,Archivo,Id_usuario,estado,created_at,updated_at,id_autoridad,doc_ncorrelativo,aumento,DET_ETNICA,COD_ETNIA,DET_LENGUA,COD_LENGUA) VALUES(@cod,CED,NDOCUMENTO,IDESCUE,'',BACH,MODA,'',ACUER,RESOL,EXPE,LIB,FOLI,REGIS,RUTA,USU,'PENDIENTE',FECHA,'',IDAUTO,(@cantidad+1),0,DETETNICA,CODETNIA,DETLENGUA,CODLENGUA);
  ELSE
  		INSERT INTO expediente(Id_expediente,Id_cede,Dni,Id_escuela,Titulo_de,Grado_bachiller_de,Modalidad,Acto_academico,Acuerdo,Resolucion_rectoral_N,Expedicion,Libro,Folio,Registro,Archivo,Id_usuario,estado,created_at,updated_at,id_autoridad,doc_ncorrelativo,aumento,DET_ETNICA,COD_ETNIA,DET_LENGUA,COD_LENGUA) VALUES(@cod,CED,NDOCUMENTO,IDESCUE,'',BACH,MODA,'',ACUER,RESOL,EXPE,LIB,FOLI,REGIS,RUTA,USU,'PENDIENTE',FECHA,'',IDAUTO,(@cantidad+1),0,DETETNICA,CODETNIA,DETLENGUA,CODLENGUA);
END IF;
  

IF  MODA = 'CURSO (TRABAJO DE INVESTIGACIÓN)' THEN

	INSERT INTO modalidad(Modo_obtencion,Abreviatura_modo_estudio,Modo_estudio,Trabajo_investigacion,Turnitin,Porcentaje,Centro_investigacion,Reglamento_metadado,Proce_bachiller,Proce_insti_origen,Proce_titulo_peda,Fecha_matricula_modalidad,Fecha_inicio_modalidad,Fecha_fin_modalidad,Modo_sustentacion,Id_usuario,Id_expediente,created_at,updated_at,lleno)VALUES(MODA,'P',MODO_ESTU,TRABA_INV,TURNITIN,PORCENTAJE,CENTRO_INVE,REGLA_META,PRO_BACH,PRO_INST,PRO_TITU,FECHA_MATRI_MOD,FECHA_INIC_MOD,FECHA_FIN_MOD,MODO_SUSTE,USU,@cod,NOW(),'',1);
	
	ELSE
	INSERT INTO modalidad(Modo_obtencion,Abreviatura_modo_estudio,Modo_estudio,Trabajo_investigacion,Turnitin,Porcentaje,Centro_investigacion,Reglamento_metadado,Proce_bachiller,Proce_insti_origen,Proce_titulo_peda,Fecha_matricula_modalidad,Fecha_inicio_modalidad,Fecha_fin_modalidad,Modo_sustentacion,Id_usuario,Id_expediente,created_at,updated_at,lleno)VALUES(MODA,'P',MODO_ESTU,TRABA_INV,TURNITIN,PORCENTAJE,CENTRO_INVE,REGLA_META,PRO_BACH,PRO_INST,PRO_TITU,FECHA_MATRI_MOD,FECHA_INIC_MOD,FECHA_FIN_MOD,MODO_SUSTE,USU,@cod,NOW(),'',0);

	END IF;	
SET @ulti:=(SELECT MAX(Id_modalidad) AS id FROM modalidad);
SET @ULID:=(SELECT MAX(colacion.id_colacion) FROM colacion);

	INSERT INTO diploma(fecha_consejo_uni,fecha_firma,Resolucion_numero,fecha_resolucion,Diploma_numero,Registro_numero,Registro_libro,Registro_folio,Diploma_tipo_emitido,Fecha_inicio_tramite,Fecha_finalizacion_tramite,años_trans,mes_trans,dia_trand,Nro_creditos,Nro_oficio,fecha_secreatria_general,id_usuario,id_modalidad,id_colacion,created_at,updated_at,estado,estado_diploma_escaneo) VALUES('','','','','','','','','','','','','','','','','',USU,@ulti,@ULID,NOW(),NOW(),'SIN DIPLOMA','NO');
	SELECT 1;
	END IF;
	SELECT 1;
ELSE
	SELECT 2;
END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_CARRERAS`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_CARRERAS`(IN `ESCUE` CHAR(11), IN `NOMBREES` VARCHAR(100), IN `GRADOACA` VARCHAR(100), IN `ABRE` CHAR(2), IN `DENOMI` VARCHAR(100), IN `PROGRAMA` VARCHAR(100), IN `CRED` INT, IN `FACUL` INT)
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM escuela_profesional WHERE Nombre=NOMBREES AND Grado_academico=GRADOACA AND `Denominación_grado`=DENOMI);
IF @CANTIDAD=0 THEN
INSERT INTO escuela_profesional(Cod_Escuela,Nombre,Grado_academico,Abreviatura_grado,Denominación_grado,Programa_estudio,Numero_creditos,Id_facultad,created_at,updated_at,estado)VALUES(ESCUE,NOMBREES,GRADOACA,ABRE,DENOMI,PROGRAMA,CRED,FACUL,NOW(),'','ACTIVO');
SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_CEDES`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_CEDES`(IN `CED` VARCHAR(255), IN `DESCRIP` VARCHAR(255))
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM cede where cede_nombre=CED);
IF @CANTIDAD = 0 THEN
INSERT INTO cede(cede_nombre,descripcion,estado,created_at,updated_at)VALUE(CED,DESCRIP,'ACTIVO',NOW(),'');
SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_COLACION`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_COLACION`(IN `COLA` VARCHAR(255), IN `FECHACOLA` DATE, IN `FECHAANDA` DATE, IN `FECHACUSCO` DATE, IN `FECHACONSEJO` DATE, IN `FECHAFIRMA` DATE, IN `FECHARESOL` DATE, IN `OFICIIO` VARCHAR(255))
BEGIN
DECLARE CANTIDAD INT;
DECLARE AÑO INT;
DECLARE ULID INT;
SET @AÑO:=(SELECT YEAR(NOW()));
SET @CANTIDAD:=(SELECT COUNT(*) FROM colacion WHERE colacion.nombre_colacion=COLA and colacion.`fecha_colación`=FECHACOLA);
IF @CANTIDAD=0 THEN
UPDATE colacion
SET estado='PASADO';
INSERT INTO colacion(año,nombre_colacion,fecha_colación,fecha_cusco,fecha_andahuaylas,fecha_consejo_uni,fecha_firma_consejo,fecha_resolucion,numero_oficio,estado,created_at,updated_at)VALUES(@AÑO,COLA,FECHACOLA,FECHAANDA,FECHACUSCO,FECHACONSEJO,FECHAFIRMA,FECHARESOL,OFICIIO,'VIGENTE',NOW(),'');

SET @ULID:=(SELECT MAX(colacion.id_colacion) FROM colacion);
UPDATE diploma
set diploma.id_colacion=@ULID
where diploma.estado='SIN DIPLOMA';
SELECT 1;
ELSE
SELECT 2;

END IF;




END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_COLACION_POS`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_COLACION_POS`(IN `COLA` VARCHAR(255), IN `FECHACOLA` DATE, IN `FECHACONSEJO` DATE, IN `FECHAFIRMA` DATE, IN `FECHARESOL` DATE, IN `OFICIIO` VARCHAR(255))
BEGIN
DECLARE CANTIDAD INT;
DECLARE AÑO INT;
DECLARE ULID INT;
SET @AÑO:=(SELECT YEAR(NOW()));
SET @CANTIDAD:=(SELECT COUNT(*) FROM colacion_posgrado WHERE colacion_posgrado.nombre_colacion=COLA and colacion_posgrado.`fecha_colación`=FECHACOLA);
IF @CANTIDAD=0 THEN
UPDATE colacion_posgrado
SET estado='PASADO';
INSERT INTO colacion_posgrado(año,nombre_colacion,fecha_colación,fecha_consejo_uni,fecha_firma_consejo,fecha_resolucion,numero_oficio,estado,created_at,updated_at)VALUES(@AÑO,COLA,FECHACOLA,FECHACONSEJO,FECHAFIRMA,FECHARESOL,OFICIIO,'VIGENTE',NOW(),'');

SET @ULID:=(SELECT MAX(colacion_posgrado.id_colacion) FROM colacion_posgrado);
UPDATE diploma_posgrado
set diploma_posgrado.id_colacion=@ULID
where diploma_posgrado.estado='SIN DIPLOMA';
SELECT 1;
ELSE
SELECT 2;

END IF;




END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_EMPLEADO`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_EMPLEADO`(IN `NDOCUMENTO` CHAR(12), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `FECHA` DATE, IN `MOVIL` CHAR(9), `MODALIDAD` VARCHAR(255), IN `DIRECCION` VARCHAR(255), IN `EMAIL` VARCHAR(255))
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM empleado WHERE emple_nrodocumento=NDOCUMENTO);
IF @CANTIDAD=0 THEN
INSERT INTO empleado(emple_nrodocumento,emple_nombre,emple_apepat,emple_apemat,emple_fechanacimiento,emple_movil,empl_modalidad,emple_direccion,emple_email,emple_feccreacion,emple_estatus,empl_fotoperfil)VALUES(NDOCUMENTO,NOMBRE,APEPAT,APEMAT,FECHA,MOVIL,MODALIDAD,DIRECCION,EMAIL,CURDATE(),'ACTIVO','controller/empleado/FOTOS/usuario.png');
SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_ESTUDIANTES`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_ESTUDIANTES`(IN `NDOCUMENTO` CHAR(8), IN `CODIGO` CHAR(15), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `SEXO` VARCHAR(20), IN `MOVIL` CHAR(9), IN `DIRECCION` VARCHAR(255), IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `IDUSER` INT)
BEGIN
DECLARE CANTIDAD INT;
DECLARE AÑO INT;
DECLARE MES INT;
DECLARE DIA INT;
SET @AÑO:=(TIMESTAMPDIFF( YEAR, FECHAMATRI, FECHAEGRE));
SET @MES:=(TIMESTAMPDIFF( MONTH, FECHAMATRI, FECHAEGRE) % 12);
SET @DIA:=(FLOOR( TIMESTAMPDIFF( DAY, FECHAMATRI, FECHAEGRE) % 30.4375 ));

SET @CANTIDAD:=(SELECT COUNT(*) FROM estudiante WHERE Dni=NDOCUMENTO);
IF @CANTIDAD=0 THEN
INSERT INTO estudiante(Dni,Codigo,Nombres,Apellido_paterno,Apellido_materno,Sexo,Celular,Direccion,Fecha_matricula,Fecha_egreso,Años_transcurridos,Meses_transcurridos,Dias_transcurridos,id_usuario,created_at,updated_at)VALUES(NDOCUMENTO,CODIGO,NOMBRE,APEPAT,APEMAT,SEXO,MOVIL,DIRECCION,FECHAMATRI,FECHAEGRE,@AÑO,@MES,@DIA,IDUSER,CURDATE(),'');
SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_EXPEDIENTE_BA`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_EXPEDIENTE_BA`(IN `CED` INT, IN `DNI` CHAR(8), IN `IDESCUE` INT, IN `DENO` VARCHAR(255), IN `ACUER` VARCHAR(255), IN `RESOL` VARCHAR(255), IN `FECHA` DATE, IN `EXPE` VARCHAR(255), IN `LIB` VARCHAR(255), IN `FOLI` VARCHAR(255), IN `REGIS` VARCHAR(255), IN `RUTA` VARCHAR(255), IN `AUTORIDAD` INT, IN `IDUSER` INT)
BEGIN
DECLARE cantidad INT;
DECLARE cod char(12);
SET @cantidad :=(SELECT IFNULL(MAX(doc_ncorrelativo),0) FROM expediente );
IF @cantidad >= 1 AND @cantidad <= 8 THEN
SET @cod :=(SELECT CONCAT('E000000',(@cantidad+1)));
ELSEIF @cantidad >= 9 AND @cantidad <= 98 THEN
SET @cod :=(SELECT CONCAT('E00000',(@cantidad+1)));
ELSEIF @cantidad >= 99 AND @cantidad <= 998 THEN
SET @cod :=(SELECT CONCAT('E0000',(@cantidad+1)));
ELSEIF @cantidad >= 999 AND @cantidad <= 9998 THEN
SET @cod :=(SELECT CONCAT('E000',(@cantidad+1)));
ELSEIF @cantidad >= 9999 AND @cantidad <= 99998 THEN
SET @cod :=(SELECT CONCAT('E00',(@cantidad+1)));
ELSEIF @cantidad >= 99999 AND @cantidad <= 999998 THEN
SET @cod :=(SELECT CONCAT('E0',(@cantidad+1)));
ELSEIF @cantidad >= 999999 THEN
SET @cod :=(SELECT CONCAT('E',(@cantidad+1)));
ELSE
SET @cod :=(SELECT CONCAT('E0000001'));
END IF;
INSERT INTO expediente(Id_expediente,Id_cede,Dni,Id_escuela,Titulo_de,Grado_bachiller_de,Modalidad,Acto_academico,Acuerdo,Resolucion_rectoral_N,Fecha,Expedicion,Libro,Folio,Registro,Archivo,Id_autoridad,Id_usuario,estado,created_at,updated_at,doc_ncorrelativo) VALUES(@cod,CED,DNI,IDESCUE,'',DENO,'','',ACUER,RESOL,FECHA,EXPE,LIB,FOLI,REGIS,RUTA,AUTORIDAD,IDUSER,'PENDIENTE',NOW(),'',(@cantidad+1));
SELECT @cod;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_EXPEDIENTE_TI`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_EXPEDIENTE_TI`(IN `CED` INT, IN `DNI` CHAR(8), IN `IDESCUE` INT, IN `TITU` VARCHAR(255), IN `MODA` VARCHAR(255), IN `ACTOACA` VARCHAR(255), IN `ACUER` VARCHAR(255), IN `RESOL` VARCHAR(255), IN `FECHA` DATE, IN `EXPE` VARCHAR(255), IN `LIB` VARCHAR(255), IN `FOLI` VARCHAR(255), IN `REGIS` VARCHAR(255), IN `RUTA` VARCHAR(255), IN `AUTORIDAD` INT, IN `IDUSER` INT)
BEGIN
DECLARE cantidad INT;
DECLARE cod char(12);
SET @cantidad :=(SELECT IFNULL(MAX(doc_ncorrelativo),0) FROM expediente );
IF @cantidad >= 1 AND @cantidad <= 8 THEN
SET @cod :=(SELECT CONCAT('E000000',(@cantidad+1)));
ELSEIF @cantidad >= 9 AND @cantidad <= 98 THEN
SET @cod :=(SELECT CONCAT('E00000',(@cantidad+1)));
ELSEIF @cantidad >= 99 AND @cantidad <= 998 THEN
SET @cod :=(SELECT CONCAT('E0000',(@cantidad+1)));
ELSEIF @cantidad >= 999 AND @cantidad <= 9998 THEN
SET @cod :=(SELECT CONCAT('E000',(@cantidad+1)));
ELSEIF @cantidad >= 9999 AND @cantidad <= 99998 THEN
SET @cod :=(SELECT CONCAT('E00',(@cantidad+1)));
ELSEIF @cantidad >= 99999 AND @cantidad <= 999998 THEN
SET @cod :=(SELECT CONCAT('E0',(@cantidad+1)));
ELSEIF @cantidad >= 999999 THEN
SET @cod :=(SELECT CONCAT('E',(@cantidad+1)));
ELSE
SET @cod :=(SELECT CONCAT('E0000001'));
END IF;
INSERT INTO expediente(Id_expediente,Id_cede,Dni,Id_escuela,Titulo_de,Grado_bachiller_de,Modalidad,Acto_academico,Acuerdo,Resolucion_rectoral_N,Fecha,Expedicion,Libro,Folio,Registro,Archivo,Id_autoridad,Id_usuario,estado,created_at,updated_at,doc_ncorrelativo) VALUES(@cod,CED,DNI,IDESCUE,TITU,'',MODA,ACTOACA,ACUER,RESOL,FECHA,EXPE,LIB,FOLI,REGIS,RUTA,AUTORIDAD,IDUSER,'PENDIENTE',NOW(),'',(@cantidad+1));
SELECT @cod;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_FACULTAD`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_FACULTAD`(IN `FACULTAD` VARCHAR(50), IN `AUTO` INT)
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM facultad WHERE Nombre=FACULTAD AND Cod_autoridad=AUTO);
IF @CANTIDAD=0 THEN
INSERT INTO facultad(Nombre,Cod_autoridad,estado,created_at,updated_at)VALUES(FACULTAD,AUTO,'ACTIVO',NOW(),'');
SELECT 1;
ELSE
SELECT 2;


END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_INFORME`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_INFORME`(IN `NUMERO` INT, IN `GRADO` VARCHAR(255), IN `PROGRAMA` INT, IN `FECHADES` DATETIME, IN `FECHAHASTA` DATETIME, IN `RUTA` VARCHAR(255))
BEGIN
    DECLARE ULID INT;
    DECLARE CANTIDAD INT;

    -- Verificar la cantidad de informes existentes para el número y año actual
    SELECT COUNT(*) INTO CANTIDAD 
    FROM informe 
    WHERE informe.id_informe=100000;

    IF CANTIDAD = 0 THEN
        -- Insertar un nuevo registro en la tabla informe
        INSERT INTO informe (number_informe, grado_academico, id_carrera, año, fecha_desde, fecha_hasta, archivo, created)
        VALUES (NUMERO, GRADO, PROGRAMA, YEAR(CURDATE()), FECHADES, FECHAHASTA, RUTA, CURDATE());

        -- Obtener el último ID insertado en la tabla informe
        SELECT LAST_INSERT_ID() INTO ULID;

        -- Actualizar los registros en expediente que cumplan con la condición
        UPDATE expediente
        INNER JOIN escuela_profesional ON expediente.Id_escuela = escuela_profesional.Id_escuela
        SET expediente.id_informe = ULID
        WHERE Grado_academico = GRADO 
          AND escuela_profesional.Id_escuela = PROGRAMA 
          AND expediente.created_at BETWEEN FECHADES AND FECHAHASTA;

        -- Retornar 1 para indicar éxito
        SELECT 1;
    ELSE
        -- Retornar 2 para indicar que ya existe un informe para el año actual
        SELECT 2;
    END IF;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_MODALIDAD_BACHILLER`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_MODALIDAD_BACHILLER`(IN `EXPE` CHAR(12), IN `MODO_OB` VARCHAR(150), IN `MODO_ESTU` VARCHAR(100), IN `PRO_BACH` VARCHAR(255), IN `PRO_INST` VARCHAR(255), IN `PRO_TITU` VARCHAR(255), IN `USU` INT)
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM modalidad WHERE Id_expediente=EXPE);
IF @CANTIDAD=0 THEN
INSERT INTO modalidad(Modo_obtencion,Abreviatura_modo_estudio,Modo_estudio,Trabajo_investigacion,Turnitin,Porcentaje,Centro_investigacion,Reglamento_metadado,Proce_bachiller,Proce_insti_origen,Proce_titulo_peda,Fecha_matricula_modalidad,Fecha_inicio_modalidad,Fecha_fin_modalidad,Modo_sustentacion,Id_usuario,Id_expediente,created_at,updated_at)VALUES(MODO_OB,'P',MODO_ESTU,'','','','','',PRO_BACH,PRO_INST,PRO_TITU,'','','','',USU,EXPE,NOW(),'');
UPDATE expediente
SET expediente.estado='EN PROCESO',
expediente.updated_at=NOW()
WHERE Id_expediente=EXPE;
SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_MODALIDAD_TITULO`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_MODALIDAD_TITULO`(IN `EXPE` CHAR(12), IN `MODO_OB` VARCHAR(150), IN `MODO_ESTU` VARCHAR(100), IN `TRABA_INV` VARCHAR(255), IN `TURNITIN` VARCHAR(20), IN `PORCENTAJE` CHAR(3), IN `CENTRO_INVE` VARCHAR(255), IN `REGLA_META` TEXT, IN `PRO_BACH` VARCHAR(255), IN `PRO_INST` VARCHAR(255), IN `PRO_TITU` VARCHAR(255), IN `FECHA_MATRI_MOD` DATE, IN `FECHA_INIC_MOD` DATE, IN `FECHA_FIN_MOD` DATE, IN `MODO_SUSTE` VARCHAR(20), IN `USU` INT)
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM modalidad WHERE Id_expediente=EXPE);
IF @CANTIDAD=0 THEN
INSERT INTO modalidad(Modo_obtencion,Abreviatura_modo_estudio,Modo_estudio,Trabajo_investigacion,Turnitin,Porcentaje,Centro_investigacion,Reglamento_metadado,Proce_bachiller,Proce_insti_origen,Proce_titulo_peda,Fecha_matricula_modalidad,Fecha_inicio_modalidad,Fecha_fin_modalidad,Modo_sustentacion,Id_usuario,Id_expediente,created_at,updated_at)VALUES(MODO_OB,'P',MODO_ESTU,TRABA_INV,TURNITIN,PORCENTAJE,CENTRO_INVE,REGLA_META,PRO_BACH,PRO_INST,PRO_TITU,FECHA_MATRI_MOD,FECHA_INIC_MOD,FECHA_FIN_MOD,MODO_SUSTE,USU,EXPE,NOW(),'');
UPDATE expediente
SET expediente.estado='EN PROCESO',
expediente.updated_at=NOW()
WHERE Id_expediente=EXPE;
SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_POSGRADO`(IN `TIPODOCUMEN` VARCHAR(20), IN `NDOCUMENTO` CHAR(20), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `CODIGO` CHAR(15), IN `SEXO` VARCHAR(20), IN `MOVIL` CHAR(9), IN `DIRECCION` VARCHAR(255), IN `EMAPER` VARCHAR(255), IN `EMAINSTI` VARCHAR(255), IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `OBERSER` VARCHAR(255), IN `CED` INT, IN `PROGRA` INT, IN `DENO` VARCHAR(255), IN `MODA` VARCHAR(255), IN `IDAUTO` INT, IN `FECHA` DATETIME, IN `ACTOACA` VARCHAR(255), IN `ACUER` VARCHAR(255), IN `RESOL` VARCHAR(255), IN `EXPE` VARCHAR(255), IN `LIB` VARCHAR(255), IN `FOLI` VARCHAR(255), IN `REGIS` VARCHAR(255), IN `RUTA` VARCHAR(255), IN `MODO_ESTU` VARCHAR(100), IN `TRABA_INV` TEXT, IN `TURNITIN` VARCHAR(75), IN `PORCENTAJE` CHAR(20), IN `CENTRO_INVE` VARCHAR(255), IN `REGLA_META` TEXT, IN `PRO_PAIS` VARCHAR(255), IN `PRO_UNI` VARCHAR(255), IN `PRO_GRAD` VARCHAR(255), IN `FECHA_MATRI_MOD` DATE, IN `FECHA_INIC_MOD` DATE, IN `FECHA_FIN_MOD` DATE, IN `MODO_SUSTE` VARCHAR(20), IN `USU` INT, IN `DET_ETNICA_v` CHAR(1), IN `COD_ETNIA_v` INT, IN `DET_LENGUA_v` CHAR(1), IN `COD_LENGUA_v` INT)
BEGIN
	DECLARE AÑO INT;
	DECLARE MES INT;
	DECLARE DIA INT;
	DECLARE cantidad INT;
	DECLARE cod char(12);
	DECLARE verificar INT;
	DECLARE conteo INT;
	DECLARE ulti int;
	DECLARE ULID INT;
	SET @ULID:=(SELECT MAX(colacion_posgrado.id_colacion) FROM colacion_posgrado);
	SET @AÑO:=(TIMESTAMPDIFF( YEAR, FECHAMATRI, FECHAEGRE));
	SET @MES:=(TIMESTAMPDIFF( MONTH, FECHAMATRI, FECHAEGRE) % 12);
	SET @DIA:=(FLOOR( TIMESTAMPDIFF( DAY, FECHAMATRI, FECHAEGRE) % 30.4375 ));
	SET @cantidad :=(SELECT IFNULL(MAX(doc_ncorrelativo),0) FROM expediente_posgrado );
	IF @cantidad >= 1 AND @cantidad <= 8 THEN
	SET @cod :=(SELECT CONCAT('E000000',(@cantidad+1)));
	ELSEIF @cantidad >= 9 AND @cantidad <= 98 THEN
	SET @cod :=(SELECT CONCAT('E00000',(@cantidad+1)));
	ELSEIF @cantidad >= 99 AND @cantidad <= 998 THEN
	SET @cod :=(SELECT CONCAT('E0000',(@cantidad+1)));
	ELSEIF @cantidad >= 999 AND @cantidad <= 9998 THEN
	SET @cod :=(SELECT CONCAT('E000',(@cantidad+1)));
	ELSEIF @cantidad >= 9999 AND @cantidad <= 99998 THEN
	SET @cod :=(SELECT CONCAT('E00',(@cantidad+1)));
	ELSEIF @cantidad >= 99999 AND @cantidad <= 999998 THEN
	SET @cod :=(SELECT CONCAT('E0',(@cantidad+1)));
	ELSEIF @cantidad >= 999999 THEN
	SET @cod :=(SELECT CONCAT('E',(@cantidad+1)));
	ELSE
	SET @cod :=(SELECT CONCAT('E0000001'));
	END IF;
	SET @verificar:=(SELECT COUNT(*) FROM expediente_posgrado where expediente_posgrado.Dni=NDOCUMENTO and expediente_posgrado.Id_programa=PROGRA);
	IF @verificar = 0 THEN
	SET @conteo:=(SELECT COUNT(*) FROM estudiante_posgrado where estudiante_posgrado.Dni=NDOCUMENTO);
		IF @conteo > 0 THEN
		UPDATE estudiante_posgrado SET
		Codigo=CODIGO,
		Nombres=NOMBRE,
		Apellido_paterno=APEPAT,
		Apellido_materno=APEMAT,
		Sexo=SEXO,
		Celular=MOVIL,
		Direccion=DIRECCION,
		Fecha_matricula=FECHAMATRI,
		Fecha_egreso=FECHAEGRE,
		correo_personal=EMAPER,
		correo_institucional=EMAINSTI,
		Observaciones = OBERSER,
		Años_transcurridos=@AÑO,
		Meses_transcurridos=@MES,
		Dias_transcurridos=@DIA,
		id_usuario=USU,
		 updated_at=CURDATE()
		WHERE Dni=NDOCUMENTO; 
        
		INSERT INTO expediente_posgrado(Id_expediente,Id_cede,Dni,Id_programa,Grado_maestro_de,Modalidad,Acto_academico,Acuerdo,Resolucion_rectoral_N,Expedicion,Libro,Folio,Registro,Archivo,Id_usuario,estado,created_at,updated_at,id_autoridad,doc_ncorrelativo,DET_ETNICA,COD_ETNIA,DET_LENGUA,COD_LENGUA) VALUES(@cod,CED,NDOCUMENTO,PROGRA,DENO,MODA,ACTOACA,ACUER,RESOL,EXPE,LIB,FOLI,REGIS,RUTA,USU,'PENDIENTE',NOW(),'',IDAUTO,(@cantidad+1),DET_ETNICA_v,COD_ETNIA_v,DET_LENGUA_v,COD_LENGUA_v);

		INSERT INTO modalidad_posgrado(Modo_obtencion,Abreviatura_modo_estudio,Modo_estudio,Trabajo_investigacion,Turnitin,Porcentaje,Centro_investigacion,Reglamento_metadado,Proce_pais_ext,Proce_univ_ext,Proce_grado_ext,Fecha_matricula_modalidad,Fecha_inicio_modalidad,Fecha_fin_modalidad,Modo_sustentacion,Id_usuario,Id_expediente,created_at,updated_at)VALUES(MODA,'P',MODO_ESTU,TRABA_INV,TURNITIN,PORCENTAJE,CENTRO_INVE,REGLA_META,PRO_PAIS,PRO_UNI,PRO_GRAD,FECHA_MATRI_MOD,FECHA_INIC_MOD,FECHA_FIN_MOD,MODO_SUSTE,USU,@cod,NOW(),'');
		SET @ulti:=(SELECT MAX(modalidad_posgrado.Id_modalidad) AS id FROM modalidad_posgrado);

		INSERT INTO diploma_posgrado(fecha_consejo_uni,fecha_firma,Resolucion_numero,fecha_resolucion,Diploma_numero,Registro_numero,Registro_libro,Registro_folio,Diploma_tipo_emitido,Fecha_inicio_tramite,Fecha_finalizacion_tramite,años_trans,mes_trans,dia_trand,Nro_creditos,Nro_oficio,fecha_secreatria_general,id_usuario,id_modalidad,id_colacion,created_at,updated_at,estado,estado_diploma_escaneo) VALUES('','','','','','','','','','','O','','','','','','',USU,@ulti,@ULID,'',NOW(),'SIN DIPLOMA','NO');
		SELECT 1;
		
		ELSE
		
		INSERT INTO estudiante_posgrado(tipo_documento,Dni,Codigo,Nombres,Apellido_paterno,Apellido_materno,Sexo,Celular,Direccion,Fecha_matricula,Fecha_egreso,correo_personal,correo_institucional,Observaciones,Años_transcurridos,Meses_transcurridos,Dias_transcurridos,id_usuario,created_at,updated_at)VALUES(TIPODOCUMEN,NDOCUMENTO,CODIGO,NOMBRE,APEPAT,APEMAT,SEXO,MOVIL,DIRECCION,FECHAMATRI,FECHAEGRE,EMAPER,EMAINSTI,OBERSER,@AÑO,@MES,@DIA,USU,CURDATE(),'');
		
		INSERT INTO expediente_posgrado(Id_expediente,Id_cede,Dni,Id_programa,Grado_maestro_de,Modalidad,Acto_academico,Acuerdo,Resolucion_rectoral_N,Expedicion,Libro,Folio,Registro,Archivo,Id_usuario,estado,created_at,updated_at,id_autoridad,doc_ncorrelativo,DET_ETNICA,COD_ETNIA,DET_LENGUA,COD_LENGUA) VALUES(@cod,CED,NDOCUMENTO,PROGRA,DENO,MODA,ACTOACA,ACUER,RESOL,EXPE,LIB,FOLI,REGIS,RUTA,USU,'PENDIENTE',NOW(),'',IDAUTO,(@cantidad+1),DET_ETNICA_v,COD_ETNIA_v,DET_LENGUA_v,COD_LENGUA_v);


		INSERT INTO modalidad_posgrado(Modo_obtencion,Abreviatura_modo_estudio,Modo_estudio,Trabajo_investigacion,Turnitin,Porcentaje,Centro_investigacion,Reglamento_metadado,Proce_pais_ext,Proce_univ_ext,Proce_grado_ext,Fecha_matricula_modalidad,Fecha_inicio_modalidad,Fecha_fin_modalidad,Modo_sustentacion,Id_usuario,Id_expediente,created_at,updated_at)VALUES(MODA,'P',MODO_ESTU,TRABA_INV,TURNITIN,PORCENTAJE,CENTRO_INVE,REGLA_META,PRO_PAIS,PRO_UNI,PRO_GRAD,FECHA_MATRI_MOD,FECHA_INIC_MOD,FECHA_FIN_MOD,MODO_SUSTE,USU,@cod,NOW(),'');
		SET @ulti:=(SELECT MAX(modalidad_posgrado.Id_modalidad) AS id FROM modalidad_posgrado);

		INSERT INTO diploma_posgrado(fecha_consejo_uni,fecha_firma,Resolucion_numero,fecha_resolucion,Diploma_numero,Registro_numero,Registro_libro,Registro_folio,Diploma_tipo_emitido,Fecha_inicio_tramite,Fecha_finalizacion_tramite,años_trans,mes_trans,dia_trand,Nro_creditos,Nro_oficio,fecha_secreatria_general,id_usuario,id_modalidad,id_colacion,created_at,updated_at,estado,estado_diploma_escaneo) VALUES('','','','','','','','','','','O','','','','','','',USU,@ulti,@ULID,'',NOW(),'SIN DIPLOMA','NO');
		SELECT 1;
		END IF;
		SELECT 1;
	ELSE
		SELECT 2;
	END IF;
	END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_PROGRAMA`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_PROGRAMA`(IN `NOMBRES` VARCHAR(100), IN `GRADOACA` VARCHAR(100), IN `ABRE` CHAR(2), IN `DENOMI` VARCHAR(100), IN `PROGRAMA` VARCHAR(100), IN `CRED` INT, IN `DIRE` INT)
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM programa_posgrado WHERE Nombre=NOMBRES AND Grado_academico=GRADOACA AND `Denominación_grado`=DENOMI);
IF @CANTIDAD=0 THEN
INSERT INTO programa_posgrado(Nombre,Grado_academico,Abreviatura_grado,Denominación_grado,Programa_estudio,Numero_creditos,Estado,id_autoridad,created_at,updated_at)VALUES(NOMBRES,GRADOACA,ABRE,DENOMI,PROGRAMA,CRED,'ACTIVO',DIRE,NOW(),'');
SELECT 1;
ELSE
SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_TITULADO`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_TITULADO`(IN `TIPODOC` VARCHAR(20), IN `NDOCUMENTO` CHAR(20), IN `NOMBRE` VARCHAR(150), IN `APEPAT` VARCHAR(100), IN `APEMAT` VARCHAR(100), IN `CODIGO` CHAR(15), IN `SEXO` VARCHAR(20), IN `MOVIL` CHAR(9), IN `DIRECCION` VARCHAR(255), IN `EMAPER` VARCHAR(255), IN `EMAINSTI` VARCHAR(255), IN `FECHAMATRI` DATE, IN `FECHAEGRE` DATE, IN `OBERSER` VARCHAR(255), IN `CED` INT, IN `IDESCUE` INT, IN `TITU` VARCHAR(255), IN `MODA` VARCHAR(255), IN `IDAUTO` INT, IN `FECHA` DATETIME, IN `ACTOACA` VARCHAR(255), IN `ACUER` VARCHAR(255), IN `RESOL` VARCHAR(255), IN `EXPE` VARCHAR(255), IN `LIB` VARCHAR(255), IN `FOLI` VARCHAR(255), IN `REGIS` VARCHAR(255), IN `RUTA` VARCHAR(255), IN `MODO_ESTU` VARCHAR(100), IN `TRABA_INV` TEXT, IN `TURNITIN` VARCHAR(45), IN `PORCENTAJE` CHAR(20), IN `CENTRO_INVE` VARCHAR(255), IN `REGLA_META` TEXT, IN `PRO_BACH` VARCHAR(255), IN `PRO_INST` VARCHAR(255), IN `PRO_TITU` VARCHAR(255), IN `FECHA_MATRI_MOD` DATE, IN `FECHA_INIC_MOD` DATE, IN `FECHA_FIN_MOD` DATE, IN `MODO_SUSTE` VARCHAR(20), IN `USU` INT, IN `DETETNICA` CHAR(1), IN `CODETNICA` INT, IN `DETLENGUA` CHAR(1), IN `CODLENGUA` INT)
BEGIN
DECLARE AÑO INT;
DECLARE MES INT;
DECLARE DIA INT;
DECLARE cantidad INT;
DECLARE cod CHAR(12);
DECLARE verificar INT;
DECLARE conteo INT;
DECLARE ulti INT;
DECLARE ULID INT;

-- CALCULO DE TIEMPO
SET AÑO := TIMESTAMPDIFF(YEAR, FECHAMATRI, FECHAEGRE);
SET MES := TIMESTAMPDIFF(MONTH, FECHAMATRI, FECHAEGRE) % 12;
SET DIA := FLOOR(TIMESTAMPDIFF(DAY, FECHAMATRI, FECHAEGRE) % 30.4375);

-- OBTENER CORRELATIVO
SET cantidad := (SELECT IFNULL(MAX(doc_ncorrelativo),0) FROM expediente);

IF cantidad >= 1 AND cantidad <= 8 THEN
    SET cod := CONCAT('E000000',(cantidad+1));
ELSEIF cantidad >= 9 AND cantidad <= 98 THEN
    SET cod := CONCAT('E00000',(cantidad+1));
ELSEIF cantidad >= 99 AND cantidad <= 998 THEN
    SET cod := CONCAT('E0000',(cantidad+1));
ELSEIF cantidad >= 999 AND cantidad <= 9998 THEN
    SET cod := CONCAT('E000',(cantidad+1));
ELSEIF cantidad >= 9999 AND cantidad <= 99998 THEN
    SET cod := CONCAT('E00',(cantidad+1));
ELSEIF cantidad >= 99999 AND cantidad <= 999998 THEN
    SET cod := CONCAT('E0',(cantidad+1));
ELSEIF cantidad >= 999999 THEN
    SET cod := CONCAT('E',(cantidad+1));
ELSE
    SET cod := 'E0000001';
END IF;

-- VERIFICAR EXPEDIENTE
SET verificar := (SELECT COUNT(*) FROM expediente WHERE Dni=NDOCUMENTO AND Id_escuela=IDESCUE);

IF verificar = 0 THEN

    SET conteo := (SELECT COUNT(*) FROM estudiante WHERE Dni=NDOCUMENTO);

    IF conteo > 0 THEN

        UPDATE estudiante SET
            Codigo=CODIGO,
            Nombres=NOMBRE,
            Apellido_paterno=APEPAT,
            Apellido_materno=APEMAT,
            Sexo=SEXO,
            Celular=MOVIL,
            Direccion=DIRECCION,
            Fecha_matricula=FECHAMATRI,
            Fecha_egreso=FECHAEGRE,
            correo_personal=EMAPER,
            correo_institucional=EMAINSTI,
            Observaciones=OBERSER,
            Años_transcurridos=AÑO,
            Meses_transcurridos=MES,
            Dias_transcurridos=DIA,
            id_usuario=USU,
            updated_at=CURDATE()
        WHERE Dni=NDOCUMENTO;

    ELSE

        INSERT INTO estudiante(
            tipo_documento,Dni,Codigo,Nombres,Apellido_paterno,
            Apellido_materno,Sexo,Celular,Direccion,
            Fecha_matricula,Fecha_egreso,correo_personal,
            correo_institucional,Observaciones,
            Años_transcurridos,Meses_transcurridos,Dias_transcurridos,
            id_usuario,created_at,updated_at
        ) VALUES(
            TIPODOC,NDOCUMENTO,CODIGO,NOMBRE,APEPAT,
            APEMAT,SEXO,MOVIL,DIRECCION,
            FECHAMATRI,FECHAEGRE,EMAPER,
            EMAINSTI,OBERSER,
            AÑO,MES,DIA,
            USU,CURDATE(),''
        );

    END IF;

    -- INSERT EXPEDIENTE
    INSERT INTO expediente(
        Id_expediente,Id_cede,Dni,Id_escuela,Titulo_de,
        Grado_bachiller_de,Modalidad,Acto_academico,Acuerdo,
        Resolucion_rectoral_N,Expedicion,Libro,Folio,Registro,
        Archivo,Id_usuario,estado,created_at,updated_at,
        id_autoridad,doc_ncorrelativo,aumento,
        DET_ETNICA,COD_ETNIA,DET_LENGUA,COD_LENGUA
    ) VALUES(
        cod,CED,NDOCUMENTO,IDESCUE,TITU,
        '',MODA,ACTOACA,ACUER,
        RESOL,EXPE,LIB,FOLI,REGIS,
        RUTA,USU,'PENDIENTE',FECHA,'',
        IDAUTO,(cantidad+1),0,
        DETETNICA,CODETNICA,DETLENGUA,CODLENGUA
    );

    -- INSERT MODALIDAD (AQUÍ SE GUARDARÁ CORRECTAMENTE TU METADATA Y TRABAJO)
    INSERT INTO modalidad(
        Modo_obtencion,
        Abreviatura_modo_estudio,
        Modo_estudio,
        Trabajo_investigacion,
        Turnitin,
        Porcentaje,
        Centro_investigacion,
        Reglamento_metadado,
        Proce_bachiller,
        Proce_insti_origen,
        Proce_titulo_peda,
        Fecha_matricula_modalidad,
        Fecha_inicio_modalidad,
        Fecha_fin_modalidad,
        Modo_sustentacion,
        Id_usuario,
        Id_expediente,
        created_at,
        updated_at
    ) VALUES(
        MODA,
        'P',
        MODO_ESTU,
        TRABA_INV,
        TURNITIN,
        PORCENTAJE,
        CENTRO_INVE,
        REGLA_META,
        PRO_BACH,
        PRO_INST,
        PRO_TITU,
        FECHA_MATRI_MOD,
        FECHA_INIC_MOD,
        FECHA_FIN_MOD,
        MODO_SUSTE,
        USU,
        cod,
        NOW(),
        ''
    );

    SET ulti := (SELECT MAX(Id_modalidad) FROM modalidad);
    SET ULID := (SELECT MAX(id_colacion) FROM colacion);

    INSERT INTO diploma(
        id_usuario,id_modalidad,id_colacion,
        created_at,updated_at,
        estado,estado_diploma_escaneo
    ) VALUES(
        USU,ulti,ULID,
        NOW(),NOW(),
        'SIN DIPLOMA','NO'
    );

    SELECT 1;

ELSE

    SELECT 2;

END IF;

END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_REGISTRAR_USUARIO`;
DELIMITER $$
CREATE PROCEDURE `SP_REGISTRAR_USUARIO`(IN `USU` VARCHAR(255), IN `CONTRA` VARCHAR(255), IN `IDEMPLEADO` INT, IN `IDAREA` INT, IN `ROL` VARCHAR(25), IN `SED` INT)
BEGIN
DECLARE CANTIDAD INT;
SET @CANTIDAD:=(SELECT COUNT(*) FROM usuario WHERE usu_usuario=USU);
IF @CANTIDAD=0 THEN
INSERT INTO usuario(usu_usuario,usu_contra,empleado_id,area_id,usu_rol,usu_feccreacion,usu_estatus,empresa_id,created_at,id_sede)VALUES(USU,CONTRA,IDEMPLEADO,IDAREA,ROL,CURDATE(),'ACTIVO',2,NOW(),SED);
SELECT 1;
ELSE
SELECT 2;
END IF;


END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_SUBIR_DIPLOMA_ESCANEADO`;
DELIMITER $$
CREATE PROCEDURE `SP_SUBIR_DIPLOMA_ESCANEADO`(IN `ID` INT, IN `ARCHIVO` VARCHAR(255))
UPDATE diploma
SET
diploma.diploma_escaneado=ARCHIVO,
diploma.estado_diploma_escaneo='SI',
diploma.updated_at=NOW()
WHERE diploma.Id_Diploma=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_SUBIR_DIPLOMA_ESCANEADO_POSGRADO`;
DELIMITER $$
CREATE PROCEDURE `SP_SUBIR_DIPLOMA_ESCANEADO_POSGRADO`(IN `ID` INT, IN `ARCHIVO` VARCHAR(255))
UPDATE diploma_posgrado
SET
diploma_posgrado.diploma_escaneado=ARCHIVO,
diploma_posgrado.estado_diploma_escaneo='SI',
diploma_posgrado.updated_at=NOW()
WHERE diploma_posgrado.Id_Diploma=ID$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_VALIDAR_REGISTRO_GENERAL`;
DELIMITER $$
CREATE PROCEDURE `SP_VALIDAR_REGISTRO_GENERAL`(IN `ID` CHAR(12))
BEGIN
    UPDATE expediente
    SET fecha_validacion = DATE_SUB(NOW(), INTERVAL 5 HOUR), 
        aumento = 1
    WHERE Id_expediente = ID;
END$$
DELIMITER ;

SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';
DROP PROCEDURE IF EXISTS `SP_VERIFICAR_USUARIO`;
DELIMITER $$
CREATE PROCEDURE `SP_VERIFICAR_USUARIO`(IN `USU` VARCHAR(250))
SELECT
        usuario.usu_id, 
        usuario.usu_usuario, 
        usuario.usu_contra, 
        usuario.usu_feccreacion, 
        usuario.empleado_id, 
        usuario.usu_estatus, 
        usuario.area_id, 
        usuario.usu_rol, 
        usuario.empresa_id,
        usuario.id_sede, 
        area.area_nombre, 
        area.area_cod, 
        empleado.emple_nombre, 
        empleado.emple_apepat, 
        empleado.emple_apemat, 
        CONCAT_WS(' ', empleado.emple_nombre, empleado.emple_apepat, empleado.emple_apemat) AS USUARIO, 
        empleado.empl_fotoperfil, 
        empresa.emp_logo,
        empresa.emp_razon,
				usuario.id_sede
    FROM
        usuario
        INNER JOIN area ON usuario.area_id = area.area_cod
        INNER JOIN empleado ON usuario.empleado_id = empleado.empleado_id
        INNER JOIN empresa ON usuario.empresa_id = empresa.empresa_id
    WHERE usuario.usu_usuario = BINARY USU$$
DELIMITER ;

