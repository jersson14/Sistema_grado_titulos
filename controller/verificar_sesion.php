<?php
    // Protege los controladores privados: se incluye como primera línea de cada uno.
    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }

    function denegar_acceso($codigo,$mensaje){
        http_response_code($codigo);
        header('Content-Type: application/json; charset=utf-8');
        echo json_encode(array("status" => "error", "message" => $mensaje));
        exit();
    }

    function verificar_rol($roles){
        if (!isset($_SESSION['S_ROL']) || !in_array($_SESSION['S_ROL'],$roles)) {
            denegar_acceso(403,"No tienes permiso para realizar esta acción.");
        }
    }

    // S_APP evita que una sesión de otro sistema del mismo dominio sirva aquí
    if (!(isset($_SESSION['S_APP']) && $_SESSION['S_APP'] === 'grados')) {
        denegar_acceso(401,"Tu sesión terminó. Inicia sesión de nuevo.");
    }

    // Libera el bloqueo de la sesión: $_SESSION se puede seguir leyendo y las peticiones no se esperan entre sí
    session_write_close();
?>
