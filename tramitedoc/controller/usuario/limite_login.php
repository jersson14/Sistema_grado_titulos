<?php
    // Limita los intentos fallidos por usuario. Se cuenta por usuario y no por IP porque, detrás
    // de la CDN del hosting, todas las visitas pueden llegar con la misma IP.
    define('LOGIN_MAX_INTENTOS', 5);
    define('LOGIN_BLOQUEO_SEGUNDOS', 600);

    function ruta_intentos($usuario){
        $carpeta = sys_get_temp_dir() . DIRECTORY_SEPARATOR . 'login_intentos_' . md5(__DIR__);
        if (!is_dir($carpeta)) {
            @mkdir($carpeta, 0700, true);
        }
        return $carpeta . DIRECTORY_SEPARATOR . hash('sha256', strtolower($usuario));
    }

    function leer_intentos($usuario){
        $datos = @json_decode((string)@file_get_contents(ruta_intentos($usuario)), true);
        if (!is_array($datos) || !isset($datos['fallos'], $datos['ultimo'])) {
            return array('fallos' => 0, 'ultimo' => 0);
        }
        // Pasado el tiempo de bloqueo se empieza de cero
        if (time() - $datos['ultimo'] > LOGIN_BLOQUEO_SEGUNDOS) {
            return array('fallos' => 0, 'ultimo' => 0);
        }
        return $datos;
    }

    function login_bloqueado($usuario){
        $datos = leer_intentos($usuario);
        return $datos['fallos'] >= LOGIN_MAX_INTENTOS;
    }

    function registrar_fallo_login($usuario){
        $datos = leer_intentos($usuario);
        $datos['fallos']++;
        $datos['ultimo'] = time();
        // Si el servidor no permite escribir, el login sigue funcionando sin límite
        @file_put_contents(ruta_intentos($usuario), json_encode($datos), LOCK_EX);
    }

    function limpiar_intentos_login($usuario){
        @unlink(ruta_intentos($usuario));
    }
?>
