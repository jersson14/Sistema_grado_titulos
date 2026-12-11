<?php
    session_start();
    header('Content-Type: application/json; charset=utf-8');

    $rol = isset($_SESSION['S_ROL']) ? $_SESSION['S_ROL'] : "";
    $sede = isset($_SESSION['S_SEDE']) ? (int)$_SESSION['S_SEDE'] : 0;
    $general = in_array($rol,array("Super Administrador","Administrador"));
    $por_sede = $rol == "Secretario (a)" && $sede > 0;

    if (!(isset($_SESSION['S_APP']) && $_SESSION['S_APP'] === 'grados') || (!$general && !$por_sede)) {
        http_response_code(403);
        echo json_encode(array("error" => "Sin permiso para ver el resumen."));
        exit;
    }

    // El buffer evita que el BOM o un mensaje de la conexión rompan el JSON
    ob_start();
    try {
        require '../../model/model_dashboard.php';
        $MD = new Modelo_Dashboard();//Instaciamos
        // La sede sale de la sesión, nunca de la petición
        $consulta = $general ? $MD->Resumen() : $MD->Resumen_Sede($sede);
        ob_end_clean();
        echo json_encode($consulta);
    } catch (Throwable $e) {
        ob_end_clean();
        error_log("Dashboard: ".$e->getMessage());
        http_response_code(500);
        echo json_encode(array("error" => "No se pudo calcular el resumen."));
    }
?>
