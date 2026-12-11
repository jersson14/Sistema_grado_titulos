<?php
    require_once 'model_conexion.php';

    class Modelo_Dashboard extends conexionBD{

        // Cuenta expedientes, no filas, por si un expediente tuviera más de un diploma
        private $conteo = "COUNT(DISTINCT t.Id_expediente) AS expedientes,
            COUNT(DISTINCT CASE WHEN t.estado = 'CON DIPLOMA' THEN t.Id_expediente END) AS con_diploma";

        // Registros desde el primer día del mes en curso
        private $este_mes = "t.created_at >= DATE_FORMAT(CURDATE(),'%Y-%m-01')";

        // Consulta directa porque es solo lectura y no requiere procedimientos nuevos en la BD
        private function consultar($c,$sql){
            $query = $c->prepare($sql);
            $query->execute();
            return $query->fetchAll(PDO::FETCH_ASSOC);
        }

        private function pregrado($sede = null){
            $filtro = $sede === null ? "" : " WHERE x.Id_cede = ".(int)$sede;
            return "SELECT x.Id_expediente, x.Id_cede, x.Dni, x.created_at, e.Id_escuela, e.Nombre AS programa,
                    e.Grado_academico, e.Id_facultad, d.estado
                FROM expediente x
                INNER JOIN escuela_profesional e ON x.Id_escuela = e.Id_escuela
                LEFT JOIN modalidad m ON m.Id_expediente = x.Id_expediente
                LEFT JOIN diploma d ON d.id_modalidad = m.Id_modalidad".$filtro;
        }

        private function posgrado(){
            return "SELECT x.Id_expediente, x.Id_cede, x.Dni, x.created_at, d.estado
                FROM expediente_posgrado x
                LEFT JOIN modalidad_posgrado m ON m.Id_expediente = x.Id_expediente
                LEFT JOIN diploma_posgrado d ON d.id_modalidad = m.Id_modalidad";
        }

        // Toda la universidad: Super Administrador y Administrador
        public function Resumen(){
            $c = conexionBD::conexionPDO();
            $pregrado = $this->pregrado();
            $posgrado = $this->posgrado();
            $conteo = $this->conteo;

            $niveles = $this->consultar($c,"SELECT t.Grado_academico AS nivel, $conteo FROM ($pregrado) t GROUP BY t.Grado_academico");
            $nivel_pos = $this->consultar($c,"SELECT $conteo FROM ($posgrado) t");

            $personas_pre = $this->consultar($c,"SELECT COUNT(DISTINCT t.Dni) AS n FROM ($pregrado) t WHERE t.estado = 'CON DIPLOMA'");
            $personas_pos = $this->consultar($c,"SELECT COUNT(DISTINCT t.Dni) AS n FROM ($posgrado) t WHERE t.estado = 'CON DIPLOMA'");

            $mes_pre = $this->consultar($c,"SELECT COUNT(DISTINCT t.Id_expediente) AS n FROM ($pregrado) t WHERE ".$this->este_mes);
            $mes_pos = $this->consultar($c,"SELECT COUNT(DISTINCT t.Id_expediente) AS n FROM ($posgrado) t WHERE ".$this->este_mes);

            $sedes = $this->consultar($c,"SELECT IFNULL(s.cede_nombre,'Sin sede') AS nombre,
                    SUM(r.expedientes) AS expedientes, SUM(r.con_diploma) AS con_diploma
                FROM (
                    SELECT t.Id_cede, $conteo FROM ($pregrado) t GROUP BY t.Id_cede
                    UNION ALL
                    SELECT t.Id_cede, $conteo FROM ($posgrado) t GROUP BY t.Id_cede
                ) r
                LEFT JOIN cede s ON r.Id_cede = s.Id_cede
                GROUP BY s.Id_cede, s.cede_nombre
                ORDER BY expedientes DESC");

            $facultades = $this->consultar($c,"SELECT IFNULL(f.Nombre,'Sin facultad') AS nombre, r.expedientes, r.con_diploma
                FROM (SELECT t.Id_facultad, $conteo FROM ($pregrado) t GROUP BY t.Id_facultad) r
                LEFT JOIN facultad f ON r.Id_facultad = f.Cod_facultad
                ORDER BY r.expedientes DESC");

            $catalogos = $this->consultar($c,"SELECT
                (SELECT COUNT(*) FROM facultad WHERE estado = 'ACTIVO') AS facultades,
                (SELECT COUNT(*) FROM escuela_profesional WHERE Estado = 'ACTIVO' AND Grado_academico = 'BACHILLER') AS programas_bachiller,
                (SELECT COUNT(*) FROM escuela_profesional WHERE Estado = 'ACTIVO' AND Grado_academico = 'TITULO') AS programas_titulo,
                (SELECT COUNT(*) FROM programa_posgrado WHERE Estado = 'ACTIVO') AS programas_posgrado,
                (SELECT COUNT(*) FROM autoridades WHERE estado = 'ACTIVO') AS autoridades");

            conexionBD::cerrar_conexion();

            return array(
                "niveles" => $niveles,
                "posgrado" => $nivel_pos[0],
                "personas_pregrado" => $personas_pre[0]["n"],
                "personas_posgrado" => $personas_pos[0]["n"],
                "registros_mes" => (int)$mes_pre[0]["n"] + (int)$mes_pos[0]["n"],
                "sedes" => $sedes,
                "facultades" => $facultades,
                "catalogos" => $catalogos[0]
            );
        }

        // Solo una sede y solo pregrado, igual que las listas de Secretaría
        public function Resumen_Sede($sede){
            $c = conexionBD::conexionPDO();
            $pregrado = $this->pregrado($sede);
            $conteo = $this->conteo;

            $nombre = $this->consultar($c,"SELECT cede_nombre AS nombre FROM cede WHERE Id_cede = ".(int)$sede);
            $niveles = $this->consultar($c,"SELECT t.Grado_academico AS nivel, $conteo FROM ($pregrado) t GROUP BY t.Grado_academico");
            $personas = $this->consultar($c,"SELECT COUNT(DISTINCT t.Dni) AS n FROM ($pregrado) t WHERE t.estado = 'CON DIPLOMA'");
            $mes = $this->consultar($c,"SELECT COUNT(DISTINCT t.Id_expediente) AS n FROM ($pregrado) t WHERE ".$this->este_mes);

            $programas = $this->consultar($c,"SELECT t.programa AS nombre, t.Grado_academico AS nivel, $conteo
                FROM ($pregrado) t
                GROUP BY t.Id_escuela, t.programa, t.Grado_academico
                ORDER BY (COUNT(DISTINCT t.Id_expediente) - COUNT(DISTINCT CASE WHEN t.estado = 'CON DIPLOMA' THEN t.Id_expediente END)) DESC, expedientes DESC");

            conexionBD::cerrar_conexion();

            return array(
                "sede" => $nombre ? $nombre[0]["nombre"] : "",
                "niveles" => $niveles,
                "personas_pregrado" => $personas[0]["n"],
                "registros_mes" => (int)$mes[0]["n"],
                "programas" => $programas
            );
        }
    }
?>
