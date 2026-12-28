<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    verificar_rol(array("Super Administrador","Administrador"));
    require '../../model/model_historial_sunedu.php';
    header('Content-Type: application/json; charset=utf-8');
    $id = trim($_POST['id_grado'] ?? '');
    $MHS = new Modelo_Historial_Sunedu();
    $archivo = $id !== '' ? $MHS->Archivo_Diploma($id) : false;
    if (!$archivo) {
        echo json_encode(array("status" => "error", "message" => "Este registro no tiene diploma."));
        exit();
    }
    $MHS->Quitar_Diploma($id);
    $ruta = __DIR__ . '/documentos/' . basename($archivo);
    if (is_file($ruta)) {
        unlink($ruta);
    }
    echo json_encode(array("status" => "ok", "message" => "Diploma eliminado."));
?>
