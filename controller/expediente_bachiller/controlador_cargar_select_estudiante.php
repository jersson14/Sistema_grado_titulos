<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    require '../../model/model_expedientes.php';
    $MEB = new Modelo_Expedientes();//Instaciamos
    $consulta = $MEB->Cargar_Estudiantes();
    echo json_encode($consulta);
 
?>
