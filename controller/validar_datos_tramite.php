<?php
    // Reglas de los datos del trámite: fecha de matrícula, fecha de egreso, fecha de inicio de trámite y créditos.
    // Son las mismas que valida js/datos_tramite.js; aquí se repiten porque el navegador se puede saltar.

    function fecha_tramite_valida($valor){
        $f = DateTime::createFromFormat('!Y-m-d', (string)$valor);
        return $f !== false && $f->format('Y-m-d') === $valor && (int)$f->format('Y') > 1900;
    }

    // Devuelve el mensaje del primer error, o "" si todo está bien. $nivel: 'pregrado' o 'posgrado'
    function validar_datos_tramite($nivel, $matricula, $egreso, $inicio_tramite, $creditos){
        $reglas = array(
            'pregrado' => array('creditos' => 210, 'anios' => 5),
            'posgrado' => array('creditos' => 48, 'anios' => 1)
        );
        $regla = $reglas[$nivel];

        if ($matricula === '' || $egreso === '' || $inicio_tramite === '' || $creditos === '') {
            return 'La fecha de matrícula, la fecha de egreso, la fecha de inicio de trámite y el número de créditos son obligatorios.';
        }
        if (!fecha_tramite_valida($matricula)) return 'La fecha de matrícula no es válida.';
        if (!fecha_tramite_valida($egreso)) return 'La fecha de egreso no es válida.';
        if (!fecha_tramite_valida($inicio_tramite)) return 'La fecha de inicio de trámite no es válida.';
        if (!ctype_digit((string)$creditos)) return 'El número de créditos debe ser un número entero.';
        if ((int)$creditos < $regla['creditos']) {
            return 'El número de créditos no puede ser menor a '.$regla['creditos'].'.';
        }
        if ($matricula > $egreso) {
            return 'La fecha de matrícula no puede ser mayor a la fecha de egreso.';
        }
        $anios = (new DateTime($matricula))->diff(new DateTime($egreso))->y;
        if ($anios < $regla['anios']) {
            return $regla['anios'] == 1
                ? 'Entre la fecha de matrícula y la fecha de egreso debe haber al menos 1 año completo.'
                : 'Entre la fecha de matrícula y la fecha de egreso debe haber al menos '.$regla['anios'].' años completos.';
        }
        if ($inicio_tramite < $egreso) {
            return 'La fecha de inicio de trámite no puede ser antes de la fecha de egreso.';
        }
        if ($inicio_tramite > date('Y-m-d')) {
            return 'La fecha de inicio de trámite no puede ser una fecha futura.';
        }
        return '';
    }
?>
