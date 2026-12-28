<script src="../js/console_historial_sunedu.js?rev=<?php echo time();?>"></script>

<div class="content-header">
  <div class="container-fluid">
    <div class="row mb-2">
      <div class="col-sm-6">
        <h1 class="m-0"><b>HISTORIAL SUNEDU</b></h1>
      </div>
      <div class="col-sm-6">
        <ol class="breadcrumb float-sm-right">
          <li class="breadcrumb-item"><a href="../index.php">MENU</a></li>
          <li class="breadcrumb-item active">HISTORIAL SUNEDU</li>
        </ol>
      </div>
    </div>
  </div>
</div>

<div class="content">
  <div class="container-fluid">
    <div class="row">
      <div class="col-lg-12">
        <div class="card">
          <div class="card-header">
            <h3 class="card-title"><i class="nav-icon fas fa-history"></i>&nbsp;&nbsp;<b>Registros enviados a SUNEDU (1992 a la fecha)</b></h3>
          </div>
          <div class="card-body">
            <div class="row">
              <div class="col-md-3 form-group">
                <label for="hs_filtro_anio" style="font-size:small;">Año del diploma:</label>
                <select class="form-control" id="hs_filtro_anio">
                  <option value="">Todos</option>
                </select>
              </div>
              <div class="col-md-3 form-group">
                <label for="hs_filtro_grado" style="font-size:small;">Grado:</label>
                <select class="form-control" id="hs_filtro_grado">
                  <option value="">Todos</option>
                  <option value="BACHILLER">Bachiller</option>
                  <option value="TITULO">Título</option>
                </select>
              </div>
              <div class="col-md-3 form-group">
                <label for="hs_filtro_diploma" style="font-size:small;">Diploma escaneado:</label>
                <select class="form-control" id="hs_filtro_diploma">
                  <option value="">Todos</option>
                  <option value="SI">Subido</option>
                  <option value="NO">Pendiente</option>
                </select>
              </div>
              <div class="col-md-3 form-group d-flex align-items-end">
                <small class="text-muted">Busca por DNI, apellidos y nombres, programa, número de diploma o de resolución.</small>
              </div>
            </div>
            <div class="table-responsive">
              <table id="tabla_historial_sunedu" class="table table-striped table-bordered" style="width:100%">
                <thead style="background-color:#0A5D86;color:#FFFFFF;">
                  <tr>
                    <th style="text-align:center">Nro.</th>
                    <th style="text-align:center">DNI</th>
                    <th style="text-align:center">Apellidos y nombres</th>
                    <th style="text-align:center">Grado</th>
                    <th style="text-align:center">Programa</th>
                    <th style="text-align:center">Modalidad</th>
                    <th style="text-align:center">Fecha diploma</th>
                    <th style="text-align:center">N° diploma</th>
                    <th style="text-align:center">Diploma</th>
                    <th style="text-align:center">Acción</th>
                  </tr>
                </thead>
              </table>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- Detalle del registro -->
<div class="modal fade" id="modal_hs_detalle" tabindex="-1" role="dialog" aria-hidden="true">
  <div class="modal-dialog modal-xl" role="document">
    <div class="modal-content">
      <div class="modal-header py-2" style="background-color:#1FA0E0;">
        <h5 class="modal-title" style="color:white;"><b>DETALLE DEL REGISTRO SUNEDU</b> <small id="hs_detalle_titulo"></small></h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Cerrar"><span aria-hidden="true">&times;</span></button>
      </div>
      <div class="modal-body py-2" id="hs_detalle_cuerpo"></div>
      <div class="modal-footer py-2">
        <button type="button" class="btn btn-danger" data-dismiss="modal"><i class="fas fa-times"></i> Cerrar</button>
      </div>
    </div>
  </div>
</div>

<!-- Subir diploma -->
<div class="modal fade" id="modal_hs_diploma" tabindex="-1" role="dialog" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header" style="background-color:#1FA0E0;">
        <h5 class="modal-title" style="color:white;"><b>SUBIR DIPLOMA</b></h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Cerrar"><span aria-hidden="true">&times;</span></button>
      </div>
      <div class="modal-body">
        <input type="hidden" id="hs_diploma_id">
        <p class="mb-1"><b id="hs_diploma_persona"></b></p>
        <p class="text-muted" id="hs_diploma_grado"></p>
        <div class="form-group">
          <label for="hs_diploma_archivo">Diploma escaneado (PDF, máximo 10 MB)<b style="color:red">(*)</b>:</label>
          <input type="file" class="form-control" id="hs_diploma_archivo" accept="application/pdf,.pdf">
        </div>
        <small class="text-muted" id="hs_diploma_aviso"></small>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-success" id="hs_diploma_guardar" onclick="HistorialSunedu.subirDiploma()"><i class="fas fa-upload"></i> Subir</button>
        <button type="button" class="btn btn-danger" data-dismiss="modal"><i class="fas fa-times"></i> Cerrar</button>
      </div>
    </div>
  </div>
</div>

<style>
  #hs_detalle_cuerpo .hs-seccion { font-size: 16px; font-weight: 700; color: #0A5D86; border-bottom: 2px solid #0A5D86; margin: 8px 0 8px; padding-bottom: 3px; }
  #hs_detalle_cuerpo .hs-campo { margin-bottom: 8px; }
  #hs_detalle_cuerpo .hs-campo small { display: block; color: #0A5D86; font-size: 12px; font-weight: 700; text-transform: uppercase; letter-spacing: .3px; line-height: 1.3; }
  #hs_detalle_cuerpo .hs-campo div { font-size: 16px; font-weight: 400; color: #111827; line-height: 1.35; word-break: break-word; }
</style>

<script>
  $(document).ready(function() {
    HistorialSunedu.iniciar();
  });
</script>
