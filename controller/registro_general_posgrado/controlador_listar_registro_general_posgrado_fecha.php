<?php
    require_once __DIR__ . '/../verificar_sesion.php';
      require '../../model/model_registro_general_posgrado.php';
      $MRGPG = new Modelo_Registro_General_Posgrado();//Instaciamos
    $fechainicio = htmlspecialchars($_POST['fechainicio'],ENT_QUOTES,'UTF-8');
    $fechafin = htmlspecialchars($_POST['fechafin'],ENT_QUOTES,'UTF-8');

    $consulta = $MRGPG->Listar_General_Pos_Fechas($fechainicio,$fechafin);
 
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
