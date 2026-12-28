<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    verificar_rol(array("Super Administrador","Administrador"));
    require __DIR__ . '/_error_bd.php';
    cargar_modelo_historial();
    header('Content-Type: application/json; charset=utf-8');
    try {
        $MHS = new Modelo_Historial_Sunedu();
        echo json_encode($MHS->Listar_Anios());
    } catch (Throwable $e) {
        responder_error_bd($e);
    }
?>
