<?php
    // Desactivado: la sesión ahora la crea controlador_iniciar_sesion.php después de validar la contraseña.
    // Este archivo se conserva para que al subirlo reemplace la versión antigua en el servidor.
    http_response_code(410);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(array("status" => "error"));
?>
