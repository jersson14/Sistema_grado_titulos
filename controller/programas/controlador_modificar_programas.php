<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    require '../../model/model_programas.php';
    $MPR = new Modelo_Programas();//Instaciamos
    $id= strtoupper(htmlspecialchars($_POST['id'],ENT_QUOTES,'UTF-8'));
    $pro = htmlspecialchars($_POST['pro'],ENT_QUOTES,'UTF-8');
    $grado = htmlspecialchars($_POST['grado'],ENT_QUOTES,'UTF-8');
    $abre = htmlspecialchars($_POST['abre'],ENT_QUOTES,'UTF-8');
    $deno = htmlspecialchars($_POST['deno'],ENT_QUOTES,'UTF-8');
    $estu = strtoupper(htmlspecialchars($_POST['estu'],ENT_QUOTES,'UTF-8'));
    $cred = strtoupper(htmlspecialchars($_POST['cred'],ENT_QUOTES,'UTF-8'));
    $dire = strtoupper(htmlspecialchars($_POST['dire'],ENT_QUOTES,'UTF-8'));
    $esta = strtoupper(htmlspecialchars($_POST['esta'],ENT_QUOTES,'UTF-8'));


    $consulta = $MPR->Modificar_Programas($id,$pro,$grado,$abre,$deno,$estu,$cred,$dire,$esta);
    echo $consulta;



?>