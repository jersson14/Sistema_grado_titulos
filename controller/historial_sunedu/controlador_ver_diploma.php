<?php
    // Muestra el PDF del diploma solo a usuarios con sesión
    ob_start(); // retiene el BOM de model_conexion.php para no dañar el PDF
    require_once __DIR__ . '/../verificar_sesion.php';
    verificar_rol(array("Super Administrador","Administrador","Secretario (a)"));
    require '../../model/model_historial_sunedu.php';
    $id = trim($_GET['id'] ?? '');
    $MHS = new Modelo_Historial_Sunedu();
    $archivo = $id !== '' ? $MHS->Archivo_Diploma($id) : false;
    $ruta = $archivo ? __DIR__ . '/documentos/' . basename($archivo) : '';
    if (!$archivo || !is_file($ruta)) {
        http_response_code(404);
        exit('No se encontró el diploma.');
    }
    // El modelo puede dejar salida previa (BOM): se descarta antes de enviar el PDF
    while (ob_get_level() > 0) {
        ob_end_clean();
    }
    header('Content-Type: application/pdf');
    header('Content-Disposition: inline; filename="diploma_'.preg_replace('/[^A-Za-z0-9_-]/','',$id).'.pdf"');
    header('Content-Length: '.filesize($ruta));
    header('X-Content-Type-Options: nosniff');
    readfile($ruta);
?>
