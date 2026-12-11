<?php
    require_once __DIR__ . '/../verificar_sesion.php'; verificar_rol(array("Super Administrador"));
    require '../../model/model_usuario.php';
    $MU = new Modelo_Usuario();
    $id = strtoupper(htmlspecialchars($_POST['id'],ENT_QUOTES,'UTF-8'));
    $ide = strtoupper(htmlspecialchars($_POST['ide'],ENT_QUOTES,'UTF-8'));
    $ida = strtoupper(htmlspecialchars($_POST['ida'],ENT_QUOTES,'UTF-8'));
    $rol = strtoupper(htmlspecialchars($_POST['rol'],ENT_QUOTES,'UTF-8'));
    $sed = strtoupper(htmlspecialchars($_POST['sed'],ENT_QUOTES,'UTF-8'));

    $consulta = $MU->Modificar_Usuario($id,$ide,$ida,$rol,$sed);
    echo $consulta;



?>