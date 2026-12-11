<?php
    // Público a propósito: lo usa el formulario de registro_estudiante.php. Solo devuelve nombres de escuelas.
    error_reporting(0);
    ini_set('display_errors', 0);
    header('Content-Type: application/json; charset=utf-8');

    $id_facultad = isset($_POST['id']) ? (int)$_POST['id'] : 0;
    if ($id_facultad <= 0) {
        echo json_encode(array());
        exit;
    }

    try {
        require '../../model/model_carreras.php';
        $MCA = new Modelo_Carreras();
        $consulta = $MCA->Cargar_Escuelas_Por_Facultad($id_facultad);
        echo json_encode($consulta === false ? array() : $consulta);
    } catch (Throwable $e) {
        // El detalle va al log del servidor, no al navegador
        error_log("Cargar escuelas: ".$e->getMessage());
        echo json_encode(array());
    }
?>
