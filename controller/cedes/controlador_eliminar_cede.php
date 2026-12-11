<?php
    require_once __DIR__ . '/../verificar_sesion.php'; verificar_rol(array("Super Administrador"));
    require '../../model/model_cedes.php';
    $MCE = new Modelo_Cede();//Instaciamos
    $id = strtoupper(htmlspecialchars($_POST['id'],ENT_QUOTES,'UTF-8'));

    $consulta = $MCE->Eliminar_Cede($id);
    echo $consulta;



?>