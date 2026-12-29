<?php
session_start();
if (!(isset($_SESSION['S_APP']) && $_SESSION['S_APP'] === 'grados')) {
  header('Location: ../index.php'); exit;
}
?>
<!DOCTYPE html>
<!--
This is a starter template page. Use this page to start your new project from
scratch. This page gets rid of all links and provides the needed markup only.
-->
<html lang="en">

<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>UTEA | PERÚ</title>
  <script>
    // Evita que se vea el dashboard mientras se restaura el módulo de la URL
    if (new URLSearchParams(location.search).get("modulo")) {
      document.documentElement.classList.add("modulo-cargando");
    }
  </script>
  <style>
    .modulo-cargando #contenido_principal {
      visibility: hidden;
    }
  </style>
  <script src="../js/jquery.min.js"></script>
  <script async defer src="https://apis.google.com/js/api.js" onload="gapiLoaded()"></script>
  <script async defer src="https://accounts.google.com/gsi/client" onload="gisLoaded()"></script>
  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Source+Sans+Pro:300,400,400i,700&display=fallback">
  <!-- Font Awesome Icons -->
  <link rel="stylesheet" href="../plantilla/plugins//fontawesome-free/css/all.min.css">
  <!-- Theme style -->
  <link rel="icon" href="https://i0.wp.com/utea.edu.pe/wp-content/uploads/2021/12/logo-utea2022.png?w=485&ssl=1" type="image/jpg">
  <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Source+Sans+Pro:300,400,400i,700&display=fallback">

  <link rel="stylesheet" href="../plantilla/dist//css/adminlte.min.css">
  <link href="../utilitario/DataTables/datatables.min.css" type="text/css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
</head>

<body>


  <div class="wrapper">
    <?php if ($_SESSION['S_ROL'] == "Super Administrador" || $_SESSION['S_ROL'] == "Administrador") { ?>
      <!-- Navbar -->
      <nav class="main-header navbar navbar-expand navbar-white navbar-light">
        <!-- Left navbar links -->
        <ul class="navbar-nav">
          <li class="nav-item">
            <a class="nav-link" data-widget="pushmenu" href="#" role="button"><i class="fas fa-bars"></i></a>
          </li>
        </ul>
        <!-- Right navbar links -->
        <ul class="navbar-nav ml-auto">
          <!-- Notifications Dropdown Menu -->
          <li class="nav-item dropdown" style="text-align:justify;">
            <div class="dropdown-menu dropdown-menu-lg dropdown-menu-right" style="text-align:justify">
              <div id="div_cuerpo" style="text-align:justify; border: 1px solid #333333;width: 100%;font-size: 100%;overflow-x: scroll;">
              </div>
              <div class="dropdown-divider"></div>
            </div>
          </li>
          <li class="nav-item dropdown">
            <a class="nav-link" data-toggle="dropdown" href="#">
              <img src="../<?php echo $_SESSION['S_FOTO']; ?>" class="img-circle elevation-1" width="15" height="18">
              <b>Usuario: <?php echo $_SESSION['S_NOMBRE'] ?></b>
              <i class="fas fa-caret-down"></i>
            </a>
            <div class="dropdown-menu dropdown-menu-lg dropdown-menu-right">
              <div class="dropdown-divider"></div>
              <a href="../controller/usuario/controlador_cerrar_sesion.php" class="dropdown-item">
                <i class="fas fa-power-off mr-2"></i><u><b>Cerrar Sesión</b></u>
              </a>
              <div class="dropdown-divider"></div>
            </div>
          </li>
        </ul>
      </nav>
    <?php
    }
    ?>
    <?php if ($_SESSION['S_ROL'] == "Secretario (a)" || $_SESSION['S_ROL'] == "Repositorio") {
    ?>
      <!-- Navbar -->
      <nav class="main-header navbar navbar-expand navbar-white navbar-light">
        <!-- Left navbar links -->
        <ul class="navbar-nav">
          <li class="nav-item">
            <a class="nav-link" data-widget="pushmenu" href="#" role="button"><i class="fas fa-bars"></i></a>
          </li>
        </ul>
        <!-- Right navbar links -->
        <ul class="navbar-nav ml-auto">
          <!-- Notifications Dropdown Menu -->
          <li class="nav-item dropdown" style="text-align:justify;">
            <div class="dropdown-menu dropdown-menu-lg dropdown-menu-right" style="text-align:justify">
              <div id="div_cuerpo" style="text-align:justify; border: 1px solid #333333;width: 100%;font-size: 100%;overflow-x: scroll;">
              </div>
              <div class="dropdown-divider"></div>
            </div>
          </li>
          <li class="nav-item dropdown">
            <a class="nav-link" data-toggle="dropdown" href="#">
              <img src="../<?php echo $_SESSION['S_FOTO']; ?>" class="img-circle elevation-1" width="15" height="18">
              <b>Usuario: <?php echo $_SESSION['S_NOMBRE'] ?></b>
              <i class="fas fa-caret-down"></i>
            </a>
            <div class="dropdown-menu dropdown-menu-lg dropdown-menu-right">
              <div class="dropdown-divider"></div>
              <a href="../controller/usuario/controlador_cerrar_sesion.php" class="dropdown-item">
                <i class="fas fa-power-off mr-2"></i><u><b>Cerrar Sesión</b></u>
              </a>
              <div class="dropdown-divider"></div>
            </div>
          </li>
        </ul>
      </nav>
    <?php
    }
    ?>
    <!-- /.navbar -->
    <!-- Main Sidebar Container -->
    <aside class="main-sidebar sidebar-dark-primary elevation-4">
      <!-- Brand Logo -->
      <a href="index.php" class="brand-link">
        <img src="https://i0.wp.com/utea.edu.pe/wp-content/uploads/2022/01/logo-utea-2022-2.png?fit=404%2C137&ssl=1" alt="<?php echo $_SESSION['S_RAZON']; ?>" width="100%" height="auto">
      </a>
      <!-- Sidebar -->
      <div class="sidebar">
        <!-- Sidebar user panel (optional) -->
        <div class="user-panel mt-1 pb-3 mb-3 d-flex">
          <div class="image">
            <img src="../<?php echo $_SESSION['S_FOTO']; ?>" class="img-circle elevation-2" style="max-width: 100%;height: auto;">
          </div>
          <div class="info">
            <a style="text-align:center;" href="#" class="d-block"><i class="fa fa-circle text-success fa-0x"></i> ¡Hola!<br> <b style="color:white"><?php echo $_SESSION['S_APELLIDOS']; ?></b></a>
            <a style="text-align:center;margin:5px;color:white;font-size:13px" href="#" class="d-block">&nbsp;&nbsp;<b style="text-align:center"><i class="fa fa-user text-success fa-0x"></i><em> ROL: <?php echo $_SESSION['S_ROL']; ?></em></b></a>
          </div>
        </div>
        <!-- Sidebar Menu -->
        <nav class="mt-1">
          <ul class="nav nav-pills nav-sidebar flex-column" data-widget="treeview" role="menu" data-accordion="false">
            <li class="nav-item">
              <a href="../index.php" class="nav-link">
                <i class="nav-icon fas fa-tachometer-alt"></i>
                <p>
                  Dashboard
                </p>
              </a>
            </li>
            <br>
            <li class="header text-center" style="color:#FFFFFF; background-color:#023D77; border-radius: 10px;">
              <b>GESTIÓN DE EXPEDIENTES</b>
            </li>
            <!-- Add icons to the links using the .nav-icon class
               with font-awesome or any other icon font library -->
            <?php if ($_SESSION['S_ROL'] == "Super Administrador") {
            ?>

              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-address-card"></i>
                  <p>
                    <p>Registro General
                      <i class="right fas fa-angle-left"></i>
                    </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','general/view_registro_general.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Registro de Título
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','general/view_registro_general_bachiller.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Registro de Bachiller
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','general/view_registro_general_posgrado.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Registro de Posgrado
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','colacion/view_colacion.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Colación Pregrado
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','colacion/view_colacion_posgrado.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Colación Posgrado
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-address-card"></i>
                  <p>
                    <p>Área y Empleados
                      <i class="right fas fa-angle-left"></i>
                    </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','empleado/view_empleado.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Empleados
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','area/view_area.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Áreas
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-user-graduate"></i>
                  <p>
                    Autoridades y Estudiantes
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','estudiantes/view_estudiantes.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Estudiantes Pregrado
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','estudiantes_posgrado/view_estudiantes.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Estudiantes Posgrado
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','autoridades/view_autoridades.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Autoridades
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-school"></i>
                  <p>
                    Facultad y Programas
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','carrera/view_carrera.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Programa Pregrado
                      </p>
                    </a>
                  </li>

                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','facultad/view_facultad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Facultad
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','programa/view_programa.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Programa Posgrado
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-search"></i>
                  <p>
                    Ver Expedientes
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','expediente_titulo/view_expediente_titulo.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Expediente de Título
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','expediente/view_expediente_bachiller.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Expediente de Bachiller
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','expediente_posgrado/view_expediente_posgrado.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Expediente de Posgrado
                      </p>
                    </a>
                  </li>
                </ul>
              </li>

              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-search"></i>
                  <p>
                    Ver Modalidades
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','modalidad_titulo/view_modalidad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Modalidad Titulo
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','modalidad_bachiller/view_modalidad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Modalidad Bachiller
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','modalidad_posgrado/view_modalidad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Modalidad Posgrado
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-search"></i>
                  <p>
                    Ver Diplomas
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','diplomas/view_diploma_titulo.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Diploma Titulado
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','diplomas/view_diploma_bachiller.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Diploma Bachiller
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','diplomas/view_diploma_posgrado.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Diploma Posgrado
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" onclick="cargar_contenido('contenido_principal','buzon_digital/view_buzon_digital.php')" class="nav-link">
                  <i class="nav-icon fas fa-archive"></i>
                  <p>
                    Buzón Digital
                  </p>
                </a>
              </li>
              <li class="nav-item">
                <a href="#" onclick="cargar_contenido('contenido_principal','historial_sunedu/view_historial_sunedu.php')" class="nav-link">
                  <i class="nav-icon fas fa-history"></i>
                  <p>
                    Historial SUNEDU
                  </p>
                </a>
              </li>
              <li class="header text-center" style="color:#FFFFFF; background-color:#023D77; border-radius: 10px;">
                <b>REPORTES Y AUDITORIAS</b>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-file-pdf"></i>
                  <p>
                    Reportes e impresión
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a onclick="cargar_contenido('contenido_principal','reportes/pregrado_sunedu.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Pregrado SUNEDU
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a onclick="cargar_contenido('contenido_principal','reportes/posgrado_sunedu.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Posgrado SUNEDU
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a onclick="cargar_contenido('contenido_principal','reportes/fecha_sedes.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Reporte por fechas y Sedes
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a onclick="cargar_contenido('contenido_principal','reportes/fecha_facultad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Reporte por fechas y Facultad
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a onclick="cargar_contenido('contenido_principal','reportes/fecha_escuela.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Reporte por fechas y Programa
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-file"></i>
                  <p>
                    Auditorias
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','auditoria/view_auditoria_informe.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Auditoria informes
                      </p>
                    </a>
                  </li>

                </ul>
              </li>
              <li class="header text-center" style="color:#FFFFFF; background-color:#023D77; border-radius: 10px;">
                <b>GESTIÓN DE CONFIGURACIÓN</b>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link" onclick="cargar_contenido('contenido_principal','usuario/view_usuario.php')">
                  <i class="nav-icon fas fa-user"></i>
                  <p>
                    Gestión de Usuario
                  </p>
                </a>
              </li>
              <li class="nav-item">
                <a href="#" onclick="cargar_contenido('contenido_principal','cede/view_cede.php')" class="nav-link">
                  <i class="nav-icon fas fa-school"></i>
                  <p>
                    Gestión de Sedes
                  </p>
                </a>
              </li>
              <li class="nav-item" hidden>
                <a href="../manual_usuario.pdf" target="_blank" class="nav-link">
                  <i class="nav-icon fas fa-file"></i>
                  <p>
                    Manual de usuario
                  </p>
                </a>
              </li>

            <?php
            }
            ?>
            <?php if ($_SESSION['S_ROL'] == "Administrador") {
            ?>

              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-address-card"></i>
                  <p>
                    <p>Registro General
                      <i class="right fas fa-angle-left"></i>
                    </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','general_admi/view_registro_general.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Registro de Título
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','general_admi/view_registro_general_bachiller.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Registro de Bachiller
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','general_admi/view_registro_general_posgrado.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Registro de Posgrado
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','colacion/view_colacion.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Colación Pregrado
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','colacion/view_colacion_posgrado.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Colación Posgrado
                      </p>
                    </a>
                  </li>
                </ul>
              </li>

              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-user-graduate"></i>
                  <p>
                    Autoridades y Estudiantes
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','estudiantes/view_estudiantes.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Estudiantes Pregrado
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','estudiantes_posgrado/view_estudiantes.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Estudiantes Posgrado
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','autoridades/view_autoridades.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Autoridades
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-search"></i>
                  <p>
                    Ver Expedientes
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','expediente_titulo/view_expediente_titulo.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Expediente de Título
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','expediente/view_expediente_bachiller.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Expediente de Bachiller
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','expediente_posgrado/view_expediente_posgrado.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Expediente de Posgrado
                      </p>
                    </a>
                  </li>
                </ul>
              </li>

              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-search"></i>
                  <p>
                    Ver Modalidades
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','modalidad_titulo/view_modalidad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Modalidad Titulo
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','modalidad_bachiller/view_modalidad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Modalidad Bachiller
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','modalidad_posgrado/view_modalidad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Modalidad Posgrado
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-search"></i>
                  <p>
                    Ver Diplomas
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','diplomas/view_diploma_titulo.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Diploma Titulado
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','diplomas/view_diploma_bachiller.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Diploma Bachiller
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','diplomas/view_diploma_posgrado.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Diploma Posgrado
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" onclick="cargar_contenido('contenido_principal','buzon_digital/view_buzon_digital.php')" class="nav-link">
                  <i class="nav-icon fas fa-archive"></i>
                  <p>
                    Buzón Digital
                  </p>
                </a>
              </li>
              <li class="nav-item">
                <a href="#" onclick="cargar_contenido('contenido_principal','historial_sunedu/view_historial_sunedu.php')" class="nav-link">
                  <i class="nav-icon fas fa-history"></i>
                  <p>
                    Historial SUNEDU
                  </p>
                </a>
              </li>
              <li class="header text-center" style="color:#FFFFFF; background-color:#023D77; border-radius: 10px;">
                <b>REPORTES Y AUDITORIAS</b>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-file-pdf"></i>
                  <p>
                    Reportes e impresión
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a onclick="cargar_contenido('contenido_principal','reportes/pregrado_sunedu.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Pregrado SUNEDU
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a onclick="cargar_contenido('contenido_principal','reportes/posgrado_sunedu.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Posgrado SUNEDU
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a onclick="cargar_contenido('contenido_principal','reportes/fecha_sedes.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Reporte por fechas y Sedes
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a onclick="cargar_contenido('contenido_principal','reportes/fecha_facultad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Reporte por fechas y Facultad
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a onclick="cargar_contenido('contenido_principal','reportes/fecha_escuela.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Reporte por fechas y Programa
                      </p>
                    </a>
                  </li>
                </ul>
              </li>
              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-file"></i>
                  <p>
                    Auditorias
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','auditoria/view_auditoria_informe.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Auditoria informes
                      </p>
                    </a>
                  </li>

                </ul>
              </li>

            <?php
            }
            ?>
            <?php if ($_SESSION['S_ROL'] == "Secretario (a)") { ?>

              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-address-card"></i>
                  <p>
                    <p>Registro General
                      <i class="right fas fa-angle-left"></i>
                    </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','general_secre/view_registro_general.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Registro de Título
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','general_secre/view_registro_general_bachiller.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Registro de Bachiller
                      </p>
                    </a>
                  </li>
                </ul>
              </li>



            <?php
            }
            ?>
            <?php if ($_SESSION['S_ROL'] == "Repositorio") { ?>

              <li class="nav-item">
                <a href="#" class="nav-link">
                  <i class="nav-icon fas fa-search"></i>
                  <p>
                    Ver Modalidades
                    <i class="right fas fa-angle-left"></i>
                  </p>
                </a>
                <ul class="nav nav-treeview">
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','modalidad_titulo_repo/view_modalidad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Modalidad Titulo
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','modalidad_bachiller_repo/view_modalidad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>
                        Modalidad Bachiller
                      </p>
                    </a>
                  </li>
                  <li class="nav-item">
                    <a href="#" onclick="cargar_contenido('contenido_principal','modalidad_posgrado_repo/view_modalidad.php')" class="nav-link">
                      <i class="nav-icon far fa-circle"></i>
                      <p>Modalidad Posgrado
                      </p>
                    </a>
                  </li>
                </ul>
              </li>


            <?php
            }
            ?>
          </ul>
        </nav>
        <!-- /.sidebar-menu -->
      </div>
      <!-- /.sidebar -->
    </aside>
    <input type="text" id="txtprincipalid" value="<?php echo $_SESSION['S_ID']; ?>" hidden>
    <input type="text" id="txtprincipalusu" value="<?php echo $_SESSION['S_USU']; ?>" hidden>
    <input type="text" id="txtidprincipalarea" value="<?php echo $_SESSION['S_IDAREA']; ?>" hidden>
    <input type="text" id="txtprincipalrol" value="<?php echo $_SESSION['S_ROL']; ?>" hidden>
    <input type="text" id="txtprincipalarea" value="<?php echo $_SESSION['S_AREA']; ?>" hidden>
    <input type="text" id="txtfotoempresa" value="<?php echo $_SESSION['S_FOTO_EMPRESA']; ?>" hidden>
    <input type="text" id="txtrazon" value="<?php echo $_SESSION['S_RAZON']; ?>" hidden>
    <input type="text" id="txtsede" value="<?php echo $_SESSION['S_SEDE']; ?>" hidden>


    <div class="content-wrapper" id="contenido_principal">
      <!-- Content Wrapper. Contains page content -->
      <!-- Content Header (Page header) -->
      <div class="content-header">
        <div class="container-fluid">
          <div class="row mb-2">
            <div class="col-sm-6">
              <?php if ($_SESSION['S_ROL'] == "Super Administrador" || $_SESSION['S_ROL'] == "Administrador" || $_SESSION['S_ROL'] == "Secretario (a)") { ?>
                <h1 class="titulo-panel">
                  <?php if ($_SESSION['S_ROL'] == "Secretario (a)") { ?>
                    Panel de la sede <span id="nombre_sede"></span>
                  <?php } else { ?>
                    Panel de grados y títulos
                  <?php } ?>
                </h1>
                <div class="barra-panel">
                  <span id="panel_hora"></span>
                  <button type="button" class="btn-actualizar" onclick="cargar_panel()"><i class="fas fa-sync-alt" aria-hidden="true"></i> Actualizar</button>
                </div>
              <?php } else { ?>
                <h1 class="m-0"><i class="fas fa-school"></i>
                  <b>BIENVENIDOS AL SISTEMA</b>
                </h1>
              <?php } ?>
            </div><!-- /.col -->
            <div class="col-sm-6">
              <ol class="breadcrumb float-sm-right">
                <li class="breadcrumb-item"><a href="#">MENÚ</a></li>
                <li class="breadcrumb-item active">MENÚ PRINCIPAL</li>
              </ol>
            </div><!-- /.col -->
          </div><!-- /.row -->
        </div><!-- /.container-fluid -->
      </div>
      <!-- /.content-header -->
      <?php if ($_SESSION['S_ROL'] == "Super Administrador") { ?>

        <?php include __DIR__ . '/dashboard/panel_dashboard.php'; ?>

        <!-- /.content -->
    </div>
    <!-- /.content-wrapper -->
    <div class="modal fade" id="modal_editar" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
      <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">
          <div class="modal-header" style="background-color:#1FA0E0;">
            <h5 class="modal-title" id="exampleModalLabel" style="color:white; text-align:center"><b>EDITAR DATOS DE LA INSTITUCIÒN</b></h5>
            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
              <span aria-hidden="true">&times;</span>
            </button>
          </div>
          <div class="modal-body">
            <div class="row">
              <div class="col-12 form-group" style="color:red">
                <h6><b>Campos Obligatorios (*)</b></h6>
              </div><br>
              <div class="col-6 form-group">
                <input type="text" id="txt_id_empresa" hidden>
                <label for="">Nombre(*):</label>
                <input type="text" class="form-control" id="txt_nombre" maxlenght="8">
              </div>
              <div class="col-6 form-group">
                <label for="">Email(*):</label>
                <input type="text" class="form-control" id="txt_email">
              </div>
              <div class="col-6 form-group">
                <label for="">Código(*):</label>
                <input type="text" class="form-control" id="txt_codigo">
              </div>
              <div class="col-6 form-group">
                <label for="">Teléfono / Celular(*):</label>
                <input type="text" class="form-control" id="txt_telefono" maxlenght="9" onkeypress="return soloNumeros(event)">
              </div>
              <div class="col-12 form-group">
                <label for="">Dirección(*):</label>
                <input type="text" class="form-control" id="txt_direccion">
              </div>
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-danger" data-dismiss="modal"><i class="fas fa-times ml-1"></i> Cerrar</button>
            <button type="button" class="btn btn-success" onclick="Modificar_Empleado()"><i class="fas fa-check"></i> Modificar</button>
          </div>
        </div>
      </div>
    </div>

    <div class="modal fade" id="modal_editar_foto" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
      <div class="modal-dialog" role="document">
        <div class="modal-content">
          <div class="modal-header" style="background-color:#1FA0E0;">
            <h5 class="modal-title" id="exampleModalLabel" style="color:white; text-align:center"><b>EDITAR FOTO DE LA INSTITUCIÓN: </b><label for="" id="lb_empresa"></label></h5>
            <button type="button" class="close" data-dismiss="modal" aria-label="Close">
              <span aria-hidden="true">&times;</span>
            </button>
          </div>
          <div class="modal-body">
            <div class="row">
              <div class="col-12">
                <input type="text" id="fotoactual" hidden>
                <input type="text" id="txt_idempresa_foto" hidden>
                <label for="checkboxSuccess2" style="align:justify;color:red">
                  OJO: Una vez cambiado el logo, tambien se cambiara el logo en los reportes y ticket.
                </label>
                <label for="">Subir Foto:</label>
                <input class="form-control" type="file" id="txt_foto">
              </div>
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-danger" data-dismiss="modal"><i class="fas fa-times ml-1"></i> Cerrar</button>
            <button type="button" class="btn btn-success" onclick="Modificar_Foto_Empresa()"><i class="fas fa-check"></i> Modificar</button>
          </div>
        </div>
      </div>
    </div>
  <?php
      }
  ?>
  <?php if ($_SESSION['S_ROL'] == "Administrador") { ?>

    <?php include __DIR__ . '/dashboard/panel_dashboard.php'; ?>

    <!-- /.content -->
  </div>
  <!-- /.content-wrapper -->

<?php
  }
?>
<?php if ($_SESSION['S_ROL'] == "Secretario (a)" || $_SESSION['S_ROL'] == "Repositorio") { ?>

  <?php if ($_SESSION['S_ROL'] == "Secretario (a)") { ?>
    <?php include __DIR__ . '/dashboard/panel_dashboard.php'; ?>
  <?php } else { ?>
  <!-- Main content -->
  <div class="content">
    <div class="container-fluid">
      <div class="row">
        <!-- /.col-md-6 -->
        <div class="col-lg-12">
          <div class="card-primary">
            <div class="card-header">
            </div>
            <div class="card-body" style="background-color:white">
              <img src="../img/utea.png" alt="">
              <img src="../img/sede.jpg" alt="">

            </div>
          </div>

        </div>
        <!-- /.col-md-6 -->
      </div>
      <!-- /.row -->
    </div><!-- /.container-fluid -->
  </div>
  <?php } ?>

  </div>
  </div>
  <!-- /.content-wrapper -->
<?php
}
?>
<!-- Control Sidebar -->

<!-- /.control-sidebar -->

<style>
  /* Footer moderno */
  .main-footer {
    background: linear-gradient(135deg, #024383 0%, #012a52 100%) !important;
    color: rgba(255, 255, 255, 0.9) !important;
    border-top: 3px solid #4fc3f7;
    padding: 15px 20px;
    box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.1);
    font-size: 14px;
  }

  .main-footer strong {
    color: white !important;
    font-weight: 600;
  }

  .main-footer a {
    color: #4fc3f7 !important;
    text-decoration: none;
    transition: all 0.3s ease;
    font-weight: 500;
  }

  .main-footer a:hover {
    color: #81d4fa !important;
    text-decoration: underline;
  }

  .main-footer .float-right {
    color: rgba(255, 255, 255, 0.8) !important;
  }

  .main-footer em {
    font-style: normal;
    letter-spacing: 0.5px;
  }

  /* Responsive */
  @media (max-width: 576px) {
    .main-footer {
      text-align: center;
      padding: 12px 15px;
    }

    .main-footer .float-right {
      float: none !important;
      display: block;
      margin-top: 5px;
    }
  }
</style>

<!-- Main Footer -->
<footer class="main-footer">
  <!-- To the right -->
  <div class="float-right d-none d-sm-inline">
    <em>Versión 1.0.0</em>
  </div>

  <!-- Default to the left -->
  <strong>Copyright &copy; 2026 <a href="https://web.facebook.com/jerzhitho.cm/" target="_blank"><em>DESARROLLADO POR JCM</em></a></strong>
</footer>

<!-- ./wrapper -->
<!-- MODAL EDITAR HORARIO -->

<div class="modal fade" id="modal_editar" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header" style="background-color:#1FA0E0;">
        <h5 class="modal-title" id="exampleModalLabel" style="color:white; text-align:center"><b>EDITAR HORARIO DE ATENCIÓN</b></h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
        <div class="row">
          <div class="col-12 form-group" style="color:red">
            <h6><b>Campos Obligatorios (*)</b></h6>
          </div>
          <div class="col-12 form-group">
            <label for="">Hora Inicio(*):</label>
            <input type="text" class="form-control" id="txt_hora_inicio">
            <input type="text" id="txt_idhora" hidden>
          </div>
          <div class="col-12 form-group">
            <label for="">Hora Fin(*):</label>
            <input type="text" class="form-control" id="txt_hora_fin">

          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-danger" data-dismiss="modal"><i class="fas fa-times ml-1"></i> Cerrar</button>
        <button type="button" class="btn btn-success" onclick="Modificar_Horario()"><i class="fas fa-check"></i> Modificar</button>
      </div>
    </div>
  </div>
</div>


<!-- MODAL RECORDATORIO PAGO HOSTING -->
<div class="modal fade" id="modal_recordatorio_hosting" tabindex="-1" role="dialog" aria-labelledby="labelHosting" aria-hidden="true" data-backdrop="static" data-keyboard="false">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <div class="modal-content" style="border-radius: 15px; overflow: hidden; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.2);">
      <div class="modal-header" style="background: linear-gradient(135deg, #FFC107 0%, #FFA000 100%); border-bottom: none; padding: 20px;">
        <h5 class="modal-title" id="labelHosting" style="color:#212529; font-weight: 800; letter-spacing: 1px; width: 100%; text-align: center;">
          <i class="fas fa-hand-holding-usd mr-2"></i> RECORDATORIO DE PAGO
        </h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close" style="color: #212529; opacity: 1;">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body text-center" style="padding: 40px 30px; background-color: #fcfcfc;">
        <div style="background: rgba(255, 193, 7, 0.1); width: 80px; height: 80px; border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 25px;">
           <i class="fas fa-server" style="color:#FFA000; font-size: 35px;"></i>
        </div>
        <h4 style="color: #023D77; font-weight: 700; margin-bottom: 15px;">Estimado Administrador</h4>
        <p style="font-size: 17px; color: #555; line-height: 1.6;">
          Se le comunica que debe realizar el pago puntual del servicio de <strong>HOSTING</strong> para mantener la continuidad del sistema.
        </p>
        <div style="background: #eef2f7; border-radius: 12px; padding: 20px; margin-top: 25px;">
           <p style="margin-bottom: 5px; color: #666; font-size: 14px; text-transform: uppercase; font-weight: 600;">Monto a transferir</p>
           <h2 style="color: #023D77; font-weight: 900; margin-bottom: 0;">S/ 150.00</h2>
        </div>
        <div style="margin-top: 20px; color: #d32f2f; font-weight: 700; font-size: 16px;">
           <i class="fas fa-calendar-alt mr-2"></i> EL PLAZO VENCE EL QUINCE DE CADA MES
        </div>
      </div>
      <div class="modal-footer" style="border-top: none; padding: 0 30px 30px; justify-content: center;">
        <button type="button" class="btn btn-primary btn-lg" data-dismiss="modal" style="background: #023D77; border: none; padding: 12px 40px; border-radius: 10px; font-weight: 600; box-shadow: 0 4px 15px rgba(2, 61, 119, 0.3);">
          ENTENDIDO
        </button>
      </div>
    </div>
  </div>
</div>


<!-- REQUIRED SCRIPTS -->
<script>
  var modulo_mostrado = null;

  function modulo_de_url() {
    return new URLSearchParams(location.search).get("modulo");
  }

  function mostrar_modulo(modulo) {
    modulo_mostrado = modulo;
    $("#contenido_principal").load(modulo + ".php", function() {
      document.documentElement.classList.remove("modulo-cargando");
    });
  }

  function cargar_contenido(id, vista) {
    if (id != "contenido_principal") {
      $("#" + id).load(vista);
      return;
    }
    var modulo = vista.replace(/\.php$/, "");
    if (modulo !== modulo_de_url()) {
      history.pushState(null, "", "?modulo=" + modulo);
    }
    mostrar_modulo(modulo);
  }
  var idioma_espanol = {
    select: {
      rows: "%d fila seleccionada"
    },
    "sProcessing": "Procesando...",
    "sLengthMenu": "Mostrar _MENU_ registros",
    "sZeroRecords": "No se encontraron resultados",
    "sEmptyTable": "Ning&uacute;n dato disponible en esta tabla",
    "sInfo": "Registros del (_START_ al _END_) total de _TOTAL_ registros",
    "sInfoEmpty": "Registros del (0 al 0) total de 0 registros",
    "sInfoFiltered": "(filtrado de un total de _MAX_ registros)",
    "sInfoPostFix": "",
    "sSearch": "Buscar:",
    "sUrl": "",
    "sInfoThousands": ",",
    "sLoadingRecords": "<b>No se encontraron datos</b>",
    "oPaginate": {
      "sFirst": "Primero",
      "sLast": "Último",
      "sNext": "Siguiente",
      "sPrevious": "Atras"
    },
    "oAria": {
      "sSortAscending": ": Activar para ordenar la columna de manera ascendente",
      "sSortDescending": ": Activar para ordenar la columna de manera descendente"
    }
  }

  function sololetras(e) {
    key = e.keyCode || e.which;

    teclado = String.fromCharCode(key).toLowerCase();

    letras = "qwertyuiopasdfghjklñzxcvbnmáéíóúÁÉÍÓÚ.-, ";

    especiales = "8-37-38-46-164";

    teclado_especial = false;

    for (var i in especiales) {
      if (key == especiales[i]) {
        teclado_especial = true;
        break;
      }
    }

    if (letras.indexOf(teclado) == -1 && !teclado_especial) {
      return false;
    }
  }


  function soloNumeros(e) {
    tecla = (document.all) ? e.keyCode : e.which;
    if (tecla == 8) {
      return true;
    }
    // Patron de entrada, en este caso solo acepta numeros
    patron = /[0-9]/;
    tecla_final = String.fromCharCode(tecla);
    return patron.test(tecla_final);
  }



  ///////VALIDAR EMAIL
  function validar_email(email) {
    var regex = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
    return regex.test(email) ? true : false;
  }
</script>
<!-- jQuery -->

<script src="../plantilla/plugins//jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="../plantilla/plugins//bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- AdminLTE App -->
<script src="../plantilla/dist/js/adminlte.min.js"></script>

<script src="../utilitario/DataTables/datatables.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
<script src="../js/datos_tramite.js?rev=<?php echo time(); ?>"></script>
<script src="../js/historial_sunedu_buscar.js?rev=<?php echo time(); ?>"></script>
<script src="../js/enlaces_campos.js?rev=<?php echo time(); ?>"></script>
<script src="../js/console_registro_general_bachiller.js?rev=<?php echo time(); ?>"></script>
<script src="../js/console_registro_general_posgrado.js?rev=<?php echo time(); ?>"></script>
<script src="../js/console_empresa.js?rev=<?php echo time(); ?>"></script>
<script src="../js/console_usuario.js?rev=<?php echo time(); ?>"></script>
<script src="../js/console_dashboard.js?rev=<?php echo time(); ?>"></script>

</body>

</html>
<script>
  $(document).ready(function() {
    // Si se va a abrir un módulo de la URL, el dashboard no se ve y no hace falta consultarlo
    if (modulos_permitidos.indexOf(modulo_de_url()) === -1) {
      listar_empresa();
      cargar_panel();
    }

    // RECORDATORIO PAGO HOSTING
    var rol = "<?php echo $_SESSION['S_ROL']; ?>";
    var fecha = new Date();
    var dia = fecha.getDate();
    // Días 13, 14, 15 y el 4 para pruebas (dia 4 hoy)
    if (rol == "Administrador" && (dia == 13 || dia == 14 || dia == 15 || dia == 4)) {
      $('#modal_recordatorio_hosting').modal({backdrop: 'static', keyboard: false});
      $('#modal_recordatorio_hosting').modal('show');
    }
  });

  // SESIÓN: mantiene viva la sesión con la pestaña abierta y avisa si aun así termina
  var aviso_sesion_mostrado = false;
  $(document).ajaxError(function(evento, xhr) {
    if (xhr.status !== 401 || aviso_sesion_mostrado) {
      return;
    }
    aviso_sesion_mostrado = true;
    Swal.fire({
      icon: "warning",
      title: "Tu sesión terminó",
      text: "Inicia sesión de nuevo para continuar. Lo que no hayas guardado se perderá.",
      confirmButtonText: "Ir al inicio de sesión",
      allowOutsideClick: false
    }).then(function() {
      location.href = "../index.php";
    });
  });
  $.fn.dataTable.ext.errMode = function(settings, codigo, mensaje) {
    // El aviso de sesión ya lo muestra ajaxError
    if (!settings.jqXHR || settings.jqXHR.status !== 401) {
      alert(mensaje);
    }
  };
  setInterval(function() {
    $.post("../controller/usuario/controlador_mantener_sesion.php");
  }, 5 * 60 * 1000);

  // RUTAS POR MÓDULO: index.php?modulo=carpeta/vista
  // Solo se abren los módulos enlazados en la página, que PHP ya filtró según el rol
  var modulos_permitidos = $('a[onclick*="cargar_contenido"]').map(function() {
    var ruta = this.getAttribute("onclick").match(/'([^']+)\.php'\)/);
    return ruta ? ruta[1] : null;
  }).get();

  function restaurar_modulo() {
    var modulo = modulo_de_url();
    if (modulos_permitidos.indexOf(modulo) !== -1) {
      mostrar_modulo(modulo);
    } else {
      history.replaceState(null, "", location.pathname);
      document.documentElement.classList.remove("modulo-cargando");
    }
  }

  // href="#" agregaría una entrada extra al historial
  $(document).on("click", 'a[onclick*="cargar_contenido"]', function(e) {
    e.preventDefault();
  });

  // Espera a "load" porque las vistas usan gapi, que se carga de forma asíncrona
  $(window).on("load", function() {
    if (modulo_de_url() && modulo_mostrado === null) {
      restaurar_modulo();
    }
  });

  // Botones Atrás y Adelante del navegador
  $(window).on("popstate", function() {
    var modulo = modulo_de_url();
    if (modulo === modulo_mostrado) {
      return;
    }
    $(".modal.show").modal("hide");
    if (modulo) {
      restaurar_modulo();
    } else {
      location.reload();
    }
  });

  // Reiniciar los valores en el localStorage


  // Obtener los valores para verificar
  var contadorFolio = parseInt(localStorage.getItem("contadorFolio")) || 0;
  var contadorLibro = parseInt(localStorage.getItem("contadorLibro")) || 0;


  console.log(contadorFolio);
  console.log(contadorLibro);
</script>
<style>
  /* Sidebar con color celeste #024383 */
  .main-sidebar {
    background: linear-gradient(180deg, #024383 0%, #012a52 100%) !important;
    box-shadow: 4px 0 15px rgba(0, 0, 0, 0.1) !important;
  }

  /* Logo area */
  .brand-link {
    background: rgba(255, 255, 255, 0.08) !important;
    border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;
  }

  /* Panel de usuario */
  .user-panel {
    background: rgba(255, 255, 255, 0.05) !important;
    border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;
  }

  /* Headers de sección */
  .nav-header,
  .header {
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.15), transparent) !important;
    color: #4fc3f7 !important;
  }

  /* Links de navegación - Solo menú principal */
  .nav-sidebar>.nav-item>.nav-link {
    color: rgba(255, 255, 255, 0.85) !important;
    position: relative;
  }

  .nav-sidebar>.nav-item>.nav-link:hover {
    background: rgba(255, 255, 255, 0.1) !important;
    color: white !important;
  }

  .nav-sidebar>.nav-item>.nav-link.active {
    background: rgba(79, 195, 247, 0.2) !important;
    border-left: 4px solid #4fc3f7 !important;
  }

  /* Efecto hover con línea izquierda - SOLO menú principal */
  .nav-sidebar>.nav-item>.nav-link::before {
    content: '';
    position: absolute;
    left: 0;
    top: 0;
    height: 100%;
    width: 4px;
    background: #4fc3f7;
    transform: translateX(-100%);
    transition: transform 0.3s ease;
  }

  .nav-sidebar>.nav-item>.nav-link:hover::before {
    transform: translateX(0);
  }

  /* SUBMENÚS - Sin líneas laterales */
  .nav-treeview .nav-link {
    color: rgba(255, 255, 255, 0.85) !important;
    position: relative;
  }

  .nav-treeview .nav-link::before {
    display: none !important;
  }

  .nav-treeview .nav-link:hover {
    background: rgba(255, 255, 255, 0.08) !important;
    color: white !important;
  }

  .nav-treeview .nav-link.active {
    background: rgba(79, 195, 247, 0.15) !important;
    border-left: none !important;
  }

  /* Scrollbar del sidebar */
  .main-sidebar::-webkit-scrollbar {
    width: 6px;
  }

  .main-sidebar::-webkit-scrollbar-track {
    background: rgba(255, 255, 255, 0.05);
  }

  .main-sidebar::-webkit-scrollbar-thumb {
    background: rgba(255, 255, 255, 0.2);
    border-radius: 10px;
  }
</style>