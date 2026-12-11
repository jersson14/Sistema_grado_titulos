-- Quita las columnas DET_ETNICA, COD_ETNIA, DET_LENGUA y COD_LENGUA repetidas en el INSERT de expediente
-- (estudiante nuevo en la sede 1). Sin esto MySQL responde: Column 'DET_ETNICA' specified twice.
-- Ejecutar solo si el diagnóstico (archivo 01) muestra columnas_repetidas = 1.

SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;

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

