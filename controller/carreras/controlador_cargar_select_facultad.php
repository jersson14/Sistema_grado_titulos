<?php
    // Público a propósito: lo usa el formulario de registro_estudiante.php. Solo devuelve nombres de facultades.
    require '../../model/model_carreras.php';
    $MCA = new Modelo_Carreras();//Instaciamos
    $consulta = $MCA->Cargar_Facultades();
    echo json_encode($consulta);
 
?>
