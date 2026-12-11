<?php
    // Los reportes se abren en una pestaña nueva: sin sesión se envía al login en vez de responder JSON.
    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }
    if (!(isset($_SESSION['S_APP']) && $_SESSION['S_APP'] === 'grados')) {
        header('Location: ../../../index.php');
        exit();
    }
    session_write_close();
?>
