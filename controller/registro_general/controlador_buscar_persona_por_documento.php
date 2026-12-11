<?php
    require_once __DIR__ . '/../verificar_sesion.php';
require '../../model/model_registro_general.php';
$MRG = new Modelo_Registro_General();

$numero_documento = strtoupper(htmlspecialchars($_POST['numero_documento'], ENT_QUOTES, 'UTF-8'));

$consulta = $MRG->Buscar_persona_por_documento($numero_documento);

// Validar si hay resultados y formatear correctamente
if (isset($consulta["data"]) && count($consulta["data"]) > 0) {
    echo json_encode([
        "data" => $consulta["data"]
    ]);
} else {
    echo json_encode([
        "data" => []
    ]);
}



?>