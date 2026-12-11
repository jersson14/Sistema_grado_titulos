<?php $panel_sede = $_SESSION['S_ROL'] == "Secretario (a)"; ?>
<div class="content" id="panel_resumen" aria-busy="true">
  <div class="container-fluid">

    <div class="alerta-panel" id="panel_error" role="alert" hidden>
      <span>No se pudieron cargar las cifras. Revisa tu conexión e inténtalo de nuevo.</span>
      <button type="button" class="btn btn-sm btn-outline-danger" onclick="cargar_panel()">Reintentar</button>
    </div>

    <div class="row">
      <div class="col-lg-8">
        <section class="panel-datos">
          <div class="panel-resumen-general">
            <h2 id="titulo_avance">Avance de diplomas</h2>
            <div class="barra barra-general" id="barra_general"><span></span></div>
            <ul class="leyenda-barra">
              <li><i class="punto-con" aria-hidden="true"></i>Con diploma: <b id="leyenda_con">—</b></li>
              <li><i class="punto-sin" aria-hidden="true"></i>Sin diploma: <b id="leyenda_sin">—</b></li>
              <li class="leyenda-avance">Avance: <b id="leyenda_avance">—</b></li>
            </ul>
          </div>
          <div class="tabla-panel">
            <table>
              <thead>
                <tr>
                  <th scope="col">Nivel</th>
                  <th scope="col" class="num">Expedientes</th>
                  <th scope="col" class="num">Con diploma</th>
                  <th scope="col" class="num">Sin diploma</th>
                  <th scope="col" class="num col-avance">Avance</th>
                </tr>
              </thead>
              <tbody>
                <tr id="nivel_BACHILLER">
                  <th scope="row">
                    <div class="fila-nombre">
                      <span>Bachiller</span>
                      <span class="fila-enlaces">
                        <?php if ($panel_sede) { ?>
                          <a href="#" onclick="cargar_contenido('contenido_principal','general_secre/view_registro_general_bachiller.php')">Ver registros</a>
                        <?php } else { ?>
                          <a href="#" onclick="cargar_contenido('contenido_principal','expediente/view_expediente_bachiller.php')">Expedientes</a>
                          <a href="#" onclick="cargar_contenido('contenido_principal','diplomas/view_diploma_bachiller.php')">Diplomas</a>
                        <?php } ?>
                      </span>
                    </div>
                    <div class="barra"><span></span></div>
                  </th>
                  <td class="num celda-exp">—</td>
                  <td class="num celda-con">—</td>
                  <td class="num celda-sin">—</td>
                  <td class="num celda-por col-avance">—</td>
                </tr>
                <tr id="nivel_TITULO">
                  <th scope="row">
                    <div class="fila-nombre">
                      <span>Título</span>
                      <span class="fila-enlaces">
                        <?php if ($panel_sede) { ?>
                          <a href="#" onclick="cargar_contenido('contenido_principal','general_secre/view_registro_general.php')">Ver registros</a>
                        <?php } else { ?>
                          <a href="#" onclick="cargar_contenido('contenido_principal','expediente_titulo/view_expediente_titulo.php')">Expedientes</a>
                          <a href="#" onclick="cargar_contenido('contenido_principal','diplomas/view_diploma_titulo.php')">Diplomas</a>
                        <?php } ?>
                      </span>
                    </div>
                    <div class="barra"><span></span></div>
                  </th>
                  <td class="num celda-exp">—</td>
                  <td class="num celda-con">—</td>
                  <td class="num celda-sin">—</td>
                  <td class="num celda-por col-avance">—</td>
                </tr>
                <?php if (!$panel_sede) { ?>
                <tr id="nivel_POSGRADO">
                  <th scope="row">
                    <div class="fila-nombre">
                      <span>Posgrado</span>
                      <span class="fila-enlaces">
                        <a href="#" onclick="cargar_contenido('contenido_principal','expediente_posgrado/view_expediente_posgrado.php')">Expedientes</a>
                        <a href="#" onclick="cargar_contenido('contenido_principal','diplomas/view_diploma_posgrado.php')">Diplomas</a>
                      </span>
                    </div>
                    <div class="barra"><span></span></div>
                  </th>
                  <td class="num celda-exp">—</td>
                  <td class="num celda-con">—</td>
                  <td class="num celda-sin">—</td>
                  <td class="num celda-por col-avance">—</td>
                </tr>
                <?php } ?>
              </tbody>
              <tfoot>
                <tr id="nivel_TOTAL">
                  <th scope="row">Total</th>
                  <td class="num celda-exp">—</td>
                  <td class="num celda-con">—</td>
                  <td class="num celda-sin">—</td>
                  <td class="num celda-por col-avance">—</td>
                </tr>
              </tfoot>
            </table>
          </div>
        </section>
      </div>

      <div class="col-lg-4">
        <section class="panel-datos panel-lateral">
          <div class="panel-cabecera">
            <h2><?php echo $panel_sede ? "Graduados de la sede" : "Graduados con diploma"; ?></h2>
          </div>
          <dl class="lista-graduados">
            <div>
              <dt>
                Pregrado
                <?php if (!$panel_sede) { ?>
                  <a href="#" onclick="cargar_contenido('contenido_principal','estudiantes/view_estudiantes.php')">Ver estudiantes</a>
                <?php } ?>
              </dt>
              <dd id="personas_pregrado">—</dd>
            </div>
            <?php if (!$panel_sede) { ?>
            <div>
              <dt>Posgrado <a href="#" onclick="cargar_contenido('contenido_principal','estudiantes_posgrado/view_estudiantes.php')">Ver estudiantes</a></dt>
              <dd id="personas_posgrado">—</dd>
            </div>
            <?php } ?>
            <div>
              <dt>Registrados este mes <small><?php echo $panel_sede ? "Expedientes de la sede" : "Expedientes nuevos"; ?></small></dt>
              <dd id="registros_mes">—</dd>
            </div>
          </dl>
          <p class="panel-nota">Cada DNI cuenta una vez, aunque tenga bachiller y título.</p>
        </section>
      </div>
    </div>

    <?php if ($panel_sede) { ?>
    <div class="row">
      <div class="col-12">
        <section class="panel-datos">
          <div class="panel-cabecera">
            <h2>Por programa <small>primero los que tienen más expedientes sin diploma</small></h2>
          </div>
          <div class="tabla-panel">
            <table>
              <thead>
                <tr>
                  <th scope="col">Programa</th>
                  <th scope="col" class="col-nivel">Nivel</th>
                  <th scope="col" class="num">Expedientes</th>
                  <th scope="col" class="num">Con diploma</th>
                  <th scope="col" class="num">Sin diploma</th>
                </tr>
              </thead>
              <tbody id="tabla_programas"></tbody>
            </table>
          </div>
        </section>
      </div>
    </div>
    <?php } else { ?>
    <div class="row">
      <div class="col-lg-6">
        <section class="panel-datos">
          <div class="panel-cabecera"><h2>Por sede</h2></div>
          <div class="tabla-panel">
            <table>
              <thead>
                <tr>
                  <th scope="col">Sede</th>
                  <th scope="col" class="num">Expedientes</th>
                  <th scope="col" class="num">Con diploma</th>
                  <th scope="col" class="num">Sin diploma</th>
                </tr>
              </thead>
              <tbody id="tabla_sedes"></tbody>
              <tfoot id="total_sedes"></tfoot>
            </table>
          </div>
        </section>
      </div>
      <div class="col-lg-6">
        <section class="panel-datos">
          <div class="panel-cabecera"><h2>Por facultad <small>solo pregrado</small></h2></div>
          <div class="tabla-panel">
            <table>
              <thead>
                <tr>
                  <th scope="col">Facultad</th>
                  <th scope="col" class="num">Expedientes</th>
                  <th scope="col" class="num">Con diploma</th>
                  <th scope="col" class="num">Sin diploma</th>
                </tr>
              </thead>
              <tbody id="tabla_facultades"></tbody>
              <tfoot id="total_facultades"></tfoot>
            </table>
          </div>
        </section>
      </div>
    </div>

    <nav class="panel-catalogos" aria-label="Catálogos">
      <a href="#" onclick="cargar_contenido('contenido_principal','facultad/view_facultad.php')">
        <b id="total_facultades_activas">—</b><span>Facultades activas</span>
      </a>
      <a href="#" onclick="cargar_contenido('contenido_principal','carrera/view_carrera.php')">
        <b id="total_programas_pre">—</b><span>Programas de pregrado<small id="detalle_programas_pre"></small></span>
      </a>
      <a href="#" onclick="cargar_contenido('contenido_principal','programa/view_programa.php')">
        <b id="total_programas_pos">—</b><span>Programas de posgrado</span>
      </a>
      <a href="#" onclick="cargar_contenido('contenido_principal','autoridades/view_autoridades.php')">
        <b id="total_autoridades">—</b><span>Autoridades activas</span>
      </a>
    </nav>
    <?php } ?>

    <?php if ($_SESSION['S_ROL'] == "Super Administrador") { ?>
    <section class="panel-datos panel-institucion" id="panel_institucion">
      <div class="panel-cabecera">
        <h2>Datos de la institución</h2>
        <div class="institucion-acciones">
          <button type="button" class="btn btn-sm btn-primary editar" title="Editar datos de la institución" disabled><i class="fa fa-edit" aria-hidden="true"></i> Editar datos</button>
          <button type="button" class="btn btn-sm btn-outline-secondary foto" title="Cambiar el logo de la institución" disabled><i class="fa fa-image" aria-hidden="true"></i> Cambiar logo</button>
        </div>
      </div>
      <div class="institucion-cuerpo">
        <div class="institucion-logo"><img id="empresa_logo" alt="Logo de la institución" hidden></div>
        <dl class="institucion-datos">
          <div class="institucion-nombre">
            <dt>Institución</dt>
            <dd id="empresa_nombre">—</dd>
          </div>
          <div>
            <dt>Correo</dt>
            <dd id="empresa_email">—</dd>
          </div>
          <div>
            <dt>Teléfono</dt>
            <dd id="empresa_telefono">—</dd>
          </div>
          <div>
            <dt>Código</dt>
            <dd id="empresa_codigo">—</dd>
          </div>
          <div class="institucion-nombre">
            <dt>Dirección</dt>
            <dd id="empresa_direccion">—</dd>
          </div>
        </dl>
      </div>
    </section>
    <?php } ?>

  </div>
</div>

<style>
  .titulo-panel {
    font-size: 1.5rem;
    font-weight: 700;
    margin: 0;
  }

  .barra-panel {
    align-items: center;
    color: #566171;
    display: flex;
    flex-wrap: wrap;
    font-size: .8125rem;
    gap: 4px 10px;
    margin-top: 4px;
    min-height: 26px;
  }

  .barra-panel .btn-actualizar {
    background: #fff;
    border: 1px solid #d5dbe2;
    border-radius: 4px;
    color: #023D77;
    cursor: pointer;
    font-size: .8125rem;
    padding: 2px 9px;
    transition: background-color .15s ease-out;
  }

  .barra-panel .btn-actualizar:hover {
    background: #eef3f8;
  }

  .barra-panel .btn-actualizar:disabled {
    color: #566171;
    cursor: progress;
  }

  .barra-panel .btn-actualizar:focus-visible {
    outline: 2px solid #023D77;
    outline-offset: 2px;
  }

  #panel_resumen {
    --tinta: #1f2a37;
    --apagado: #566171;
    --linea: #e3e7ec;
    --marca: #023D77;
    --pendiente: #e39a25;
    --pendiente-texto: #9a5b00;
    color: var(--tinta);
  }

  #panel_resumen ::selection {
    background: #cfe0f1;
  }

  #panel_resumen .panel-datos {
    background: #fff;
    border: 1px solid var(--linea);
    border-radius: 8px;
    box-shadow: 0 1px 3px rgba(2, 61, 119, .06);
    height: calc(100% - 16px);
    margin-bottom: 16px;
  }

  #panel_resumen .panel-institucion {
    height: auto;
  }

  #panel_resumen .panel-cabecera {
    align-items: center;
    display: flex;
    flex-wrap: wrap;
    gap: 8px 16px;
    justify-content: space-between;
    padding: 16px 20px 12px;
  }

  #panel_resumen h2 {
    font-size: 1.0625rem;
    font-weight: 700;
    margin: 0;
    text-wrap: balance;
  }

  #panel_resumen h2 small {
    color: var(--apagado);
    font-size: .8125rem;
    font-weight: 400;
    margin-left: 4px;
  }

  #panel_resumen .panel-resumen-general {
    border-bottom: 1px solid var(--linea);
    padding: 18px 20px 14px;
  }

  #panel_resumen #titulo_avance {
    font-size: 1.375rem;
    margin-bottom: 12px;
  }

  #panel_resumen #titulo_avance strong {
    color: var(--pendiente-texto);
  }

  #panel_resumen .leyenda-barra {
    color: var(--apagado);
    display: flex;
    flex-wrap: wrap;
    font-size: .8125rem;
    gap: 2px 18px;
    list-style: none;
    margin: 10px 0 0;
    padding: 0;
  }

  #panel_resumen .leyenda-barra b {
    color: var(--tinta);
    font-variant-numeric: tabular-nums;
  }

  #panel_resumen .leyenda-avance {
    margin-left: auto;
  }

  #panel_resumen .leyenda-barra i {
    border-radius: 2px;
    display: inline-block;
    height: 10px;
    margin-right: 6px;
    width: 10px;
  }

  #panel_resumen .punto-con {
    background: var(--marca);
  }

  #panel_resumen .punto-sin {
    background: var(--pendiente);
  }

  #panel_resumen .tabla-panel {
    overflow-x: auto;
  }

  #panel_resumen table {
    border-collapse: collapse;
    font-size: .9375rem;
    width: 100%;
  }

  #panel_resumen thead th {
    background: #f7f9fb;
    border-bottom: 1px solid var(--linea);
    color: var(--apagado);
    font-size: .8125rem;
    font-weight: 600;
    padding: 7px 12px;
    white-space: nowrap;
  }

  #panel_resumen tbody th,
  #panel_resumen tbody td,
  #panel_resumen tfoot th,
  #panel_resumen tfoot td {
    border-bottom: 1px solid var(--linea);
    padding: 10px 12px;
  }

  #panel_resumen tbody tr {
    transition: background-color .15s ease-out;
  }

  #panel_resumen tbody tr:hover {
    background: #fafbfd;
  }

  #panel_resumen tbody tr:last-child th,
  #panel_resumen tbody tr:last-child td {
    border-bottom: 1px solid #cfd6de;
  }

  #panel_resumen tbody th {
    font-weight: 400;
    min-width: 170px;
  }

  #panel_resumen tbody .nombre-fila {
    margin-bottom: 6px;
  }

  #panel_resumen tfoot th,
  #panel_resumen tfoot td {
    border-bottom: 0;
    font-weight: 700;
  }

  #panel_resumen th:first-child,
  #panel_resumen td:first-child {
    padding-left: 20px;
  }

  #panel_resumen th:last-child,
  #panel_resumen td:last-child {
    padding-right: 20px;
  }

  #panel_resumen .num {
    font-variant-numeric: tabular-nums;
    text-align: right;
    white-space: nowrap;
  }

  #panel_resumen .celda-sin.hay {
    color: var(--pendiente-texto);
    font-weight: 700;
  }

  #panel_resumen .etiqueta-nivel {
    background: #eef3f8;
    border-radius: 3px;
    color: var(--marca);
    display: inline-block;
    font-size: .75rem;
    font-weight: 600;
    padding: 1px 7px;
  }

  #panel_resumen .fila-nombre {
    align-items: baseline;
    display: flex;
    flex-wrap: wrap;
    font-weight: 600;
    gap: 2px 12px;
    justify-content: space-between;
    margin-bottom: 6px;
  }

  #panel_resumen .fila-enlaces {
    display: inline-flex;
    font-size: .8125rem;
    font-weight: 400;
    gap: 10px;
  }

  #panel_resumen a {
    color: var(--marca);
    text-underline-offset: 2px;
  }

  #panel_resumen a:focus-visible,
  #panel_resumen button:focus-visible {
    border-radius: 3px;
    outline: 2px solid var(--marca);
    outline-offset: 2px;
  }

  #panel_resumen .barra {
    background: var(--pendiente);
    border-radius: 3px;
    height: 6px;
    overflow: hidden;
  }

  #panel_resumen .barra span {
    background: var(--marca);
    display: block;
    height: 100%;
    transition: width .25s ease-out;
    width: 0;
  }

  #panel_resumen .barra-general {
    border-radius: 4px;
    height: 10px;
  }

  #panel_resumen[aria-busy="true"] .barra {
    background: var(--linea);
  }

  #panel_resumen .panel-lateral {
    display: flex;
    flex-direction: column;
  }

  #panel_resumen .lista-graduados {
    flex: 1;
    margin: 0;
    padding: 0 20px;
  }

  #panel_resumen .lista-graduados > div {
    align-items: center;
    border-top: 1px solid var(--linea);
    display: flex;
    justify-content: space-between;
    padding: 14px 0;
  }

  #panel_resumen .lista-graduados dt {
    font-weight: 600;
  }

  #panel_resumen .lista-graduados dt a,
  #panel_resumen .lista-graduados dt small {
    display: block;
    font-size: .8125rem;
    font-weight: 400;
  }

  #panel_resumen .lista-graduados dt small {
    color: var(--apagado);
  }

  #panel_resumen .lista-graduados dd {
    font-size: 1.75rem;
    font-variant-numeric: tabular-nums;
    font-weight: 700;
    margin: 0;
  }

  #panel_resumen .panel-nota {
    border-top: 1px solid var(--linea);
    color: var(--apagado);
    font-size: .8125rem;
    margin: 0;
    padding: 10px 20px 14px;
  }

  #panel_resumen .panel-catalogos {
    background: #fff;
    border: 1px solid var(--linea);
    border-radius: 8px;
    box-shadow: 0 1px 3px rgba(2, 61, 119, .06);
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    margin-bottom: 16px;
  }

  #panel_resumen .panel-catalogos a {
    align-items: center;
    color: var(--tinta);
    display: flex;
    gap: 12px;
    padding: 14px 20px;
    text-decoration: none;
    transition: background-color .15s ease-out;
  }

  #panel_resumen .panel-catalogos a + a {
    border-left: 1px solid var(--linea);
  }

  #panel_resumen .panel-catalogos a:hover {
    background: #f4f7fa;
  }

  #panel_resumen .panel-catalogos b {
    color: var(--marca);
    font-size: 1.375rem;
    font-variant-numeric: tabular-nums;
  }

  #panel_resumen .panel-catalogos span {
    font-size: .875rem;
    line-height: 1.25;
  }

  #panel_resumen .panel-catalogos small {
    color: var(--apagado);
    display: block;
    font-size: .75rem;
  }

  #panel_resumen .institucion-acciones {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
  }

  #panel_resumen .institucion-cuerpo {
    align-items: center;
    border-top: 1px solid var(--linea);
    display: flex;
    gap: 24px;
    padding: 18px 20px 20px;
  }

  #panel_resumen .institucion-logo {
    align-items: center;
    border: 1px solid var(--linea);
    border-radius: 8px;
    display: flex;
    flex: 0 0 170px;
    height: 104px;
    justify-content: center;
    padding: 10px;
  }

  #panel_resumen .institucion-logo img {
    max-height: 100%;
    max-width: 100%;
    object-fit: contain;
  }

  #panel_resumen .institucion-datos {
    display: grid;
    flex: 1;
    gap: 14px 28px;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    margin: 0;
  }

  #panel_resumen .institucion-nombre {
    grid-column: 1 / -1;
  }

  #panel_resumen .institucion-datos dt {
    color: var(--apagado);
    font-size: .8125rem;
    font-weight: 400;
  }

  #panel_resumen .institucion-datos dd {
    font-weight: 600;
    margin: 0;
    overflow-wrap: anywhere;
  }

  #panel_resumen #empresa_nombre {
    font-size: 1.125rem;
    font-weight: 700;
  }

  #panel_resumen .etiqueta-movil {
    display: none;
  }

  #panel_resumen #tabla_programas .barra {
    max-width: 320px;
  }

  #panel_resumen .alerta-panel {
    align-items: center;
    background: #fdf1f1;
    border: 1px solid #f0c9c9;
    border-radius: 8px;
    color: #8f1f1f;
    display: flex;
    flex-wrap: wrap;
    gap: 8px 16px;
    justify-content: space-between;
    margin-bottom: 16px;
    padding: 10px 16px;
  }

  #panel_resumen .alerta-panel[hidden] {
    display: none;
  }

  @media (max-width: 991.98px) {
    #panel_resumen .panel-datos {
      height: auto;
    }

    #panel_resumen .panel-catalogos {
      grid-template-columns: repeat(2, 1fr);
    }

    #panel_resumen .panel-catalogos a:nth-child(3) {
      border-left: 0;
    }

    #panel_resumen .panel-catalogos a:nth-child(n+3) {
      border-top: 1px solid var(--linea);
    }

    #panel_resumen .institucion-datos {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }

  @media (max-width: 575.98px) {
    #panel_resumen .col-avance,
    #panel_resumen .col-nivel {
      display: none;
    }

    #panel_resumen .etiqueta-movil {
      display: inline-block;
    }

    #panel_resumen table {
      font-size: .875rem;
    }

    #panel_resumen thead th,
    #panel_resumen thead th.num {
      padding: 6px 8px;
      white-space: normal;
    }

    #panel_resumen tbody th,
    #panel_resumen tbody td,
    #panel_resumen tfoot th,
    #panel_resumen tfoot td {
      padding: 10px 8px;
    }

    #panel_resumen th:first-child,
    #panel_resumen td:first-child {
      padding-left: 16px;
    }

    #panel_resumen th:last-child,
    #panel_resumen td:last-of-type {
      padding-right: 16px;
    }

    /* Con Avance oculto, Sin diploma pasa a ser la última columna visible */
    #panel_resumen .celda-sin,
    #panel_resumen thead th:nth-last-child(2):not(:first-child) {
      padding-right: 16px;
    }

    #panel_resumen tbody th {
      min-width: 0;
    }

    #panel_resumen .fila-enlaces {
      flex-wrap: wrap;
    }

    #panel_resumen .leyenda-avance {
      margin-left: 0;
    }

    #panel_resumen .panel-catalogos {
      grid-template-columns: 1fr;
    }

    #panel_resumen .panel-catalogos a + a {
      border-left: 0;
      border-top: 1px solid var(--linea);
    }

    #panel_resumen .institucion-cuerpo {
      align-items: stretch;
      flex-direction: column;
    }

    #panel_resumen .institucion-logo {
      flex-basis: auto;
    }

    #panel_resumen .institucion-datos {
      grid-template-columns: minmax(0, 1fr);
    }
  }
</style>
