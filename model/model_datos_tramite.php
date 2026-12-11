<?php
    require_once 'model_conexion.php';

    // Guarda la fecha de inicio de trámite y los créditos que se piden al registrar el expediente.
    // Los procedimientos de registro crean el diploma vacío; aquí se completa ese diploma, así no
    // hace falta cambiar los procedimientos almacenados.
    class Modelo_Datos_Tramite extends conexionBD{

        private function actualizar($sql, $parametros){
            $c = conexionBD::conexionPDO();
            $query = $c->prepare($sql);
            $query->execute($parametros);
            $filas = $query->rowCount();
            conexionBD::cerrar_conexion();
            return $filas;
        }

        // Bachiller y título: el expediente se identifica por documento y programa (el registro no permite repetirlos)
        public function Guardar_Pregrado($dni, $id_escuela, $fecha_inicio, $creditos){
            return $this->actualizar("UPDATE diploma d
                    INNER JOIN modalidad m ON d.id_modalidad = m.Id_modalidad
                    INNER JOIN expediente x ON m.Id_expediente = x.Id_expediente
                SET d.Fecha_inicio_tramite = ?, d.Nro_creditos = ?
                WHERE x.Dni = ? AND x.Id_escuela = ? AND d.estado = 'SIN DIPLOMA'",
                array($fecha_inicio, (int)$creditos, $dni, (int)$id_escuela));
        }

        public function Guardar_Posgrado($dni, $id_programa, $fecha_inicio, $creditos){
            return $this->actualizar("UPDATE diploma_posgrado d
                    INNER JOIN modalidad_posgrado m ON d.id_modalidad = m.Id_modalidad
                    INNER JOIN expediente_posgrado x ON m.Id_expediente = x.Id_expediente
                SET d.Fecha_inicio_tramite = ?, d.Nro_creditos = ?
                WHERE x.Dni = ? AND x.Id_programa = ? AND d.estado = 'SIN DIPLOMA'",
                array($fecha_inicio, (int)$creditos, $dni, (int)$id_programa));
        }
    }
?>
