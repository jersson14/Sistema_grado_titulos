<?php
    require_once __DIR__ . '/../verificar_sesion.php';
    require '../../model/model_registro_general_bachiller.php';
    $MRGB = new Modelo_Registro_General_Bachiller();//Instaciamos
    $fechainicio = htmlspecialchars($_POST['fechainicio'],ENT_QUOTES,'UTF-8');
    $fechafin = htmlspecialchars($_POST['fechafin'],ENT_QUOTES,'UTF-8');
    $sede = htmlspecialchars($_POST['sede'],ENT_QUOTES,'UTF-8');

    $consulta = $MRGB->Listar_General_Ba_Fechas_secre($fechainicio,$fechafin,$sede);
 
    if($consulta){
        echo json_encode($consulta);
    }else{
        echo '{
            "sEcho": 1,
            "iTotalRecords": "0",
            "iTotalDisplayRecords": "0",
            "aaData":[]
        }';
    }    
?>
