<?php
    // El panel lo llama cada pocos minutos para que la sesión no venza mientras la pestaña está abierta
    require_once __DIR__ . '/../verificar_sesion.php';
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(array("status" => "ok"));
?>
