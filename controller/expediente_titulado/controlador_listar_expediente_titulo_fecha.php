<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    require '../../model/model_expedientes_titulado.php';
    $MET = new Modelo_Expedientes_Titulado();//Instaciamos
    $fechainicio = htmlspecialchars($_POST['fechainicio'],ENT_QUOTES,'UTF-8');
    $fechafin = htmlspecialchars($_POST['fechafin'],ENT_QUOTES,'UTF-8');

    $consulta = $MET->Listar_Expediente_Titu_Fecha_Area($fechainicio,$fechafin);
    if($consulta){
        echo json_encode($consulta);
    }else{
        echo '{
            "sEcho": 1,
            "iTotalRecords": "0",
            "iTotalDisplayRecords": "0",
            "aaData": []
        }';
    }
?>
