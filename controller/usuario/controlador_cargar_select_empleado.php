<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    require '../../model/model_usuario.php';
    $MU = new Modelo_Usuario();//Instaciamos
    $consulta = $MU->Cargar_Select_Empleado();
    echo json_encode($consulta);
 
?>
