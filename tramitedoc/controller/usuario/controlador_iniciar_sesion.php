<?php
    // El buffer evita que el BOM de la conexión impida enviar las cabeceras de sesión
    ob_start();
    session_name('TRAMITEDOC'); session_start();

    function responder($codigo,$status){
        ob_end_clean();
        http_response_code($codigo);
        header('Content-Type: application/json; charset=utf-8');
        echo json_encode(array("status" => $status));
        exit();
    }

    require 'limite_login.php';
    $usu = htmlspecialchars(isset($_POST['u']) ? $_POST['u'] : '',ENT_QUOTES,'UTF-8');
    $con = htmlspecialchars(isset($_POST['c']) ? $_POST['c'] : '',ENT_QUOTES,'UTF-8');
    if (login_bloqueado($usu)) {
        responder(429,"bloqueado");
    }

    try {
        require '../../model/model_usuario.php';
        $MU = new Modelo_Usuario();
        $consulta = $MU->Verificar_Usuario($usu,$con);
    } catch (Throwable $e) {
        error_log("Login: ".$e->getMessage());
        responder(500,"error");
    }

    if (count($consulta) == 0) {
        registrar_fallo_login($usu);
        responder(200,"incorrecto");
    }
    limpiar_intentos_login($usu);
    $fila = $consulta[0];
    if ($fila[7] == "INACTIVO") {
        responder(200,"inactivo");
    }

    // Evita la fijación de sesión al pasar de anónimo a autenticado
    session_regenerate_id(true);

    // Los datos salen de la base de datos, nunca de la petición
    $_SESSION['S_APP'] = 'tramitedoc';
    $_SESSION['S_ID'] = htmlspecialchars($fila[0],ENT_QUOTES,'UTF-8');
    $_SESSION['S_USU'] = htmlspecialchars($fila[1],ENT_QUOTES,'UTF-8');
    $_SESSION['S_IDAREA'] = htmlspecialchars($fila[8],ENT_QUOTES,'UTF-8');
    $_SESSION['S_ROL'] = htmlspecialchars($fila[9],ENT_QUOTES,'UTF-8');
    $_SESSION['S_AREA'] = htmlspecialchars($fila[11],ENT_QUOTES,'UTF-8');
    $_SESSION['S_APELLIDOS'] = htmlspecialchars($fila[13],ENT_QUOTES,'UTF-8');
    $_SESSION['S_NOMBRE'] = htmlspecialchars($fila[16],ENT_QUOTES,'UTF-8');
    $_SESSION['S_FOTO'] = htmlspecialchars($fila[17],ENT_QUOTES,'UTF-8');
    $_SESSION['S_FOTO_EMPRESA'] = htmlspecialchars($fila[18],ENT_QUOTES,'UTF-8');
    $_SESSION['S_RAZON'] = htmlspecialchars($fila[19],ENT_QUOTES,'UTF-8');

    responder(200,"ok");
?>
