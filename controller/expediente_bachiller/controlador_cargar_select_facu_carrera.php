<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    require '../../model/model_expedientes.php';
    $MEB = new Modelo_Expedientes();//Instaciamos
    $id = htmlspecialchars($_POST['id'],ENT_QUOTES,'UTF-8');
    $consulta = $MEB->Cargar_Escuelas($id);
    echo json_encode($consulta);
 
?>
