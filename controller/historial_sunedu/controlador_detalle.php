<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    verificar_rol(array("Super Administrador","Administrador"));
    require __DIR__ . '/_error_bd.php';
    cargar_modelo_historial();
    header('Content-Type: application/json; charset=utf-8');
    $id = trim($_POST['id_grado'] ?? '');
    try {
        $MHS = new Modelo_Historial_Sunedu();
        $fila = $id !== '' ? $MHS->Detalle($id) : false;
        echo json_encode($fila ? array("status" => "ok", "data" => $fila) : array("status" => "error", "message" => "No se encontró el registro."));
    } catch (Throwable $e) {
        responder_error_bd($e);
    }
?>
