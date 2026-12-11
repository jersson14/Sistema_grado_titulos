<?php
    session_name('TRAMITEDOC'); session_start();
    session_destroy();
    header('Location: ../../index.php');

?>