<?php
    require_once __DIR__ . '/../verificar_sesion.php';
      require '../../model/model_registro_general_posgrado.php';

      $MRGPG = new Modelo_Registro_General_Posgrado();//Instaciamos
      // Siguiente resolución, diploma, registro, libro y folio (Traer_numero_informe es el número de informe)
      $consulta = $MRGPG->Traernumero();
    echo json_encode($consulta);
   
?>