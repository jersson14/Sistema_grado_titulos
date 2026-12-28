<?php
    // Diagnóstico del historial SUNEDU: en vez de un error 500 sin explicación, responde un JSON con el motivo.

    // Errores fatales de PHP (archivo que falta, función inexistente, versión de PHP...)
    register_shutdown_function(function () {
        $e = error_get_last();
        if ($e && in_array($e['type'], array(E_ERROR, E_PARSE, E_CORE_ERROR, E_COMPILE_ERROR), true)) {
            while (ob_get_level() > 0) {
                ob_end_clean();
            }
            if (!headers_sent()) {
                http_response_code(200);
                header('Content-Type: application/json; charset=utf-8');
            }
            $mensaje = preg_replace('/ in .*$/s', '', $e['message']);
            echo json_encode(array("status" => "error",
                "message" => "Error del servidor: " . $mensaje . " (" . basename($e['file']) . ", línea " . $e['line'] . ")"));
        }
    });
    ob_start();

    // Carga el modelo avisando si el archivo no se subió
    function cargar_modelo_historial(){
        $modelo = __DIR__ . '/../../model/model_historial_sunedu.php';
        if (!is_file($modelo)) {
            echo json_encode(array("status" => "error", "message" => "Falta subir el archivo model/model_historial_sunedu.php al servidor."));
            exit();
        }
        require_once $modelo;
    }

    // Errores de base de datos
    function responder_error_bd($e){
        $codigo = $e instanceof PDOException ? (string)$e->getCode() : '';
        $texto = $e->getMessage();
        if ($codigo === '42S02' || stripos($texto, "doesn't exist") !== false) {
            $mensaje = "Falta la tabla historial_sunedu en la base de datos. Ejecuta los scripts 2026-12-24_historial_sunedu_01 a 19 en phpMyAdmin.";
        } elseif ($codigo === '42S22' || stripos($texto, 'Unknown column') !== false) {
            $mensaje = "La tabla historial_sunedu está incompleta. Vuelve a ejecutar el script 2026-12-24_historial_sunedu_01_tabla.sql y luego los de datos.";
        } else {
            $mensaje = "Error en el historial SUNEDU: " . preg_replace('/ in .*$/s', '', $texto) . ($codigo !== '' ? " (código $codigo)" : "");
        }
        error_log('historial_sunedu: ' . $texto);
        echo json_encode(array("status" => "error", "message" => $mensaje));
        exit();
    }
?>
