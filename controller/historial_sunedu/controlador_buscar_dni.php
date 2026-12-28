<?php
    // Lo usan los formularios de registro (botón SUNEDU) para traer los datos del historial
    require_once __DIR__ . '/../verificar_sesion.php';
    verificar_rol(array("Super Administrador","Administrador","Secretario (a)"));
    require __DIR__ . '/_error_bd.php';
    cargar_modelo_historial();
    header('Content-Type: application/json; charset=utf-8');
    $dni = trim($_POST['dni'] ?? '');
    if (!preg_match('/^\d{8}$/',$dni)) {
        echo json_encode(array("status" => "error", "message" => "El historial SUNEDU solo se busca por DNI de 8 dígitos."));
        exit();
    }
    try {
        $MHS = new Modelo_Historial_Sunedu();
        echo json_encode(array("status" => "ok", "data" => $MHS->Buscar_Dni($dni)));
    } catch (Throwable $e) {
        responder_error_bd($e);
    }
?>
