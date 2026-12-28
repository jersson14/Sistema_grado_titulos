<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    verificar_rol(array("Super Administrador","Administrador"));
    require '../../model/model_historial_sunedu.php';
    header('Content-Type: application/json; charset=utf-8');

    function responder($status,$mensaje){
        echo json_encode(array("status" => $status, "message" => $mensaje));
        exit();
    }

    $id = trim($_POST['id_grado'] ?? '');
    if (!preg_match('/^[A-Za-z0-9_-]{1,20}$/',$id)) {
        responder("error","Registro no válido.");
    }
    if (!isset($_FILES['diploma']) || $_FILES['diploma']['error'] !== UPLOAD_ERR_OK) {
        responder("error","No se recibió el archivo. Revisa que no pase de 10 MB.");
    }
    $archivo = $_FILES['diploma'];
    if ($archivo['size'] > 10 * 1024 * 1024) {
        responder("error","El archivo pasa de 10 MB.");
    }
    // Se revisa el contenido, no solo la extensión
    $tipo = (new finfo(FILEINFO_MIME_TYPE))->file($archivo['tmp_name']);
    if ($tipo !== 'application/pdf') {
        responder("error","El diploma debe ser un archivo PDF.");
    }

    $MHS = new Modelo_Historial_Sunedu();
    $anterior = $MHS->Archivo_Diploma($id);
    if ($anterior === false) {
        responder("error","No se encontró el registro.");
    }

    // Carpeta fuera del alcance directo del navegador: los PDF se sirven con controlador_ver_diploma.php
    $carpeta = __DIR__ . '/documentos';
    if (!is_dir($carpeta)) {
        mkdir($carpeta,0755,true);
    }
    if (!file_exists($carpeta.'/.htaccess')) {
        file_put_contents($carpeta.'/.htaccess',"Require all denied\n");
    }
    $nombre = 'diploma_'.$id.'_'.date('YmdHis').'.pdf';
    if (!move_uploaded_file($archivo['tmp_name'],$carpeta.'/'.$nombre)) {
        responder("error","No se pudo guardar el archivo en el servidor.");
    }
    $MHS->Guardar_Diploma($id,$nombre,(int)$_SESSION['S_ID']);
    if ($anterior && is_file($carpeta.'/'.basename($anterior))) {
        unlink($carpeta.'/'.basename($anterior));
    }
    responder("ok","Diploma guardado.");
?>
