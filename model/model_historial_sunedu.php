<?php
    require_once 'model_conexion.php';

    class Modelo_Historial_Sunedu extends conexionBD{

        // Columnas que la lista puede ordenar (índice de la columna en la tabla de la vista)
        private $orden = array(
            1 => 'dni',
            2 => 'apellido_paterno',
            3 => 'grado',
            4 => 'programa',
            5 => 'modalidad',
            6 => 'diploma_fecha',
            7 => 'diploma_numero',
        );

        // Lista paginada en el servidor: son miles de registros
        public function Listar($inicio,$cantidad,$buscar,$anio,$grado,$diploma,$columna,$direccion){
            $c = conexionBD::conexionPDO();
            $where = array();
            $param = array();
            if ($buscar !== '') {
                $where[] = "(dni LIKE ? OR CONCAT_WS(' ',apellido_paterno,apellido_materno,nombres) LIKE ? OR programa LIKE ? OR diploma_numero LIKE ? OR resolucion_numero LIKE ?)";
                $param[] = $buscar.'%';
                for ($i = 0; $i < 4; $i++) {
                    $param[] = '%'.$buscar.'%';
                }
            }
            if ($anio !== '') {
                $where[] = "anio = ?";
                $param[] = $anio;
            }
            if ($grado !== '') {
                $where[] = "grado = ?";
                $param[] = $grado;
            }
            if ($diploma === 'SI') {
                $where[] = "diploma_archivo IS NOT NULL";
            } elseif ($diploma === 'NO') {
                $where[] = "diploma_archivo IS NULL";
            }
            $condicion = $where ? 'WHERE '.implode(' AND ',$where) : '';
            $ordenar = isset($this->orden[$columna]) ? $this->orden[$columna] : 'diploma_fecha';
            $sentido = $direccion === 'asc' ? 'ASC' : 'DESC';

            $total = (int) $c->query("SELECT COUNT(*) FROM historial_sunedu")->fetchColumn();
            $query = $c->prepare("SELECT COUNT(*) FROM historial_sunedu $condicion");
            $query->execute($param);
            $filtrados = (int) $query->fetchColumn();

            $sql = "SELECT id_grado, dni, apellido_paterno, apellido_materno, nombres, grado, programa,
                           denominacion, modalidad, ciclo, diploma_fecha, diploma_numero, resolucion_numero,
                           (diploma_archivo IS NOT NULL) AS tiene_diploma
                    FROM historial_sunedu $condicion
                    ORDER BY $ordenar $sentido, id_grado
                    LIMIT ".(int)$inicio.", ".(int)$cantidad;
            $query = $c->prepare($sql);
            $query->execute($param);
            $datos = $query->fetchAll(PDO::FETCH_ASSOC);
            conexionBD::cerrar_conexion();
            return array('total' => $total, 'filtrados' => $filtrados, 'datos' => $datos);
        }

        public function Listar_Anios(){
            $c = conexionBD::conexionPDO();
            $datos = $c->query("SELECT anio, COUNT(*) AS cantidad FROM historial_sunedu GROUP BY anio ORDER BY anio DESC")->fetchAll(PDO::FETCH_ASSOC);
            conexionBD::cerrar_conexion();
            return $datos;
        }

        public function Detalle($id_grado){
            $c = conexionBD::conexionPDO();
            $query = $c->prepare("SELECT * FROM historial_sunedu WHERE id_grado = ?");
            $query->execute(array($id_grado));
            $fila = $query->fetch(PDO::FETCH_ASSOC);
            conexionBD::cerrar_conexion();
            if ($fila) {
                $fila['tiene_diploma'] = $fila['diploma_archivo'] !== null;
                unset($fila['diploma_archivo']);
            }
            return $fila;
        }

        // Todos los registros de un DNI, para llenar el formulario de registro
        public function Buscar_Dni($dni){
            $c = conexionBD::conexionPDO();
            $query = $c->prepare("SELECT id_grado, dni, apellido_paterno, apellido_materno, nombres, sexo, grado,
                                         facultad, programa, denominacion, programa_estudio, numero_creditos,
                                         procedencia_bachiller, procedencia_institucion_origen, procedencia_titulo_pedagogico,
                                         modalidad, ciclo, modalidad_estudio, modo_sustentacion,
                                         fecha_matricula, fecha_egreso, fecha_inicio_tramite,
                                         resolucion_numero, resolucion_fecha, diploma_fecha, diploma_numero,
                                         (diploma_archivo IS NOT NULL) AS tiene_diploma
                                  FROM historial_sunedu WHERE dni = ? ORDER BY diploma_fecha");
            $query->execute(array($dni));
            $datos = $query->fetchAll(PDO::FETCH_ASSOC);

            // Escuela de Título del sistema que corresponde al programa de cada registro
            $escuelas = array();
            $lista = $c->query("SELECT e.Id_escuela, e.Nombre, e.Id_facultad FROM escuela_profesional e
                                WHERE e.Grado_academico = 'TITULO' AND e.Estado = 'ACTIVO'")->fetchAll(PDO::FETCH_ASSOC);
            foreach ($lista as $e) {
                $escuelas[$this->clave_programa($e['Nombre'])] = $e;
            }
            foreach ($datos as &$fila) {
                $e = $escuelas[$this->clave_programa((string)$fila['programa'])] ?? null;
                $fila['escuela_titulo_id'] = $e ? $e['Id_escuela'] : null;
                $fila['escuela_titulo_facultad'] = $e ? $e['Id_facultad'] : null;
                $fila['escuela_titulo_nombre'] = $e ? $e['Nombre'] : null;
            }
            unset($fila);
            conexionBD::cerrar_conexion();
            return $datos;
        }

        // Clave para comparar el programa del historial con el nombre de la escuela del sistema:
        // sin tildes ni signos, y sin las palabras que cambian entre uno y otro
        // ("EDUCACIÓN NIVEL SECUNDARIA CON LA ESPECIALIDAD EN: MATEMÁTICA E INFORMÁTICA" = "Educación – Especialidad Matemática e Informática")
        private function clave_programa($texto){
            $t = mb_strtoupper(trim($texto), 'UTF-8');
            $t = strtr($t, array('Á'=>'A','É'=>'E','Í'=>'I','Ó'=>'O','Ú'=>'U','Ü'=>'U','Ñ'=>'N'));
            $t = preg_replace('/\(.*?\)/', ' ', $t);            // "(RECONOCIDO POR LIC.)"
            $t = preg_replace('/[^A-Z ]/', ' ', $t);
            $t = preg_replace('/\b(NIVEL|SECUNDARIA|CON|LA|ESPECIALIDAD|EN|DE|Y|E)\b/', ' ', $t);
            $t = preg_replace('/\s+/', ' ', trim($t));
            if ($t === 'DERECHO CIENCIA POLITICA') {
                $t = 'DERECHO';
            }
            return $t;
        }

        public function Archivo_Diploma($id_grado){
            $c = conexionBD::conexionPDO();
            $query = $c->prepare("SELECT diploma_archivo FROM historial_sunedu WHERE id_grado = ?");
            $query->execute(array($id_grado));
            $archivo = $query->fetchColumn();
            conexionBD::cerrar_conexion();
            return $archivo;
        }

        public function Guardar_Diploma($id_grado,$archivo,$usuario){
            $c = conexionBD::conexionPDO();
            $query = $c->prepare("UPDATE historial_sunedu SET diploma_archivo = ?, diploma_subido_at = NOW(), diploma_usuario = ? WHERE id_grado = ?");
            $query->execute(array($archivo,$usuario,$id_grado));
            $filas = $query->rowCount();
            conexionBD::cerrar_conexion();
            return $filas;
        }

        public function Quitar_Diploma($id_grado){
            $c = conexionBD::conexionPDO();
            $query = $c->prepare("UPDATE historial_sunedu SET diploma_archivo = NULL, diploma_subido_at = NULL, diploma_usuario = NULL WHERE id_grado = ?");
            $query->execute(array($id_grado));
            $filas = $query->rowCount();
            conexionBD::cerrar_conexion();
            return $filas;
        }
    }
?>
