<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    verificar_rol(array("Super Administrador","Administrador"));
    require __DIR__ . '/_error_bd.php';
    cargar_modelo_historial();
    header('Content-Type: application/json; charset=utf-8');

    $inicio = max(0,(int)($_POST['start'] ?? 0));
    $cantidad = (int)($_POST['length'] ?? 10);
    $cantidad = ($cantidad < 1 || $cantidad > 500) ? 10 : $cantidad;
    $buscar = trim($_POST['search']['value'] ?? '');
    $anio = preg_match('/^\d{4}$/',$_POST['anio'] ?? '') ? $_POST['anio'] : '';
    $grado = in_array($_POST['grado'] ?? '',array('BACHILLER','TITULO'),true) ? $_POST['grado'] : '';
    $diploma = in_array($_POST['diploma'] ?? '',array('SI','NO'),true) ? $_POST['diploma'] : '';
    $columna = (int)($_POST['order'][0]['column'] ?? 6);
    $direccion = ($_POST['order'][0]['dir'] ?? 'desc') === 'asc' ? 'asc' : 'desc';

    try {
        $MHS = new Modelo_Historial_Sunedu();
        $r = $MHS->Listar($inicio,$cantidad,$buscar,$anio,$grado,$diploma,$columna,$direccion);
        echo json_encode(array(
            "draw" => (int)($_POST['draw'] ?? 1),
            "recordsTotal" => $r['total'],
            "recordsFiltered" => $r['filtrados'],
            "data" => $r['datos'],
        ));
    } catch (Throwable $e) {
        responder_error_bd($e);
    }
?>
