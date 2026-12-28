// Módulo Historial SUNEDU: lista de registros enviados a SUNEDU y diplomas escaneados
var HistorialSunedu = (function () {
  var tabla = null;
  var CONTROLADOR = "../controller/historial_sunedu/";

  function escapar(texto) {
    return $("<div>").text(texto == null ? "" : String(texto)).html();
  }

  function fecha(valor) {
    if (!valor) return "";
    var p = valor.split("-");
    return p[2] + "/" + p[1] + "/" + p[0];
  }

  function nombreCompleto(f) {
    return [f.apellido_paterno, f.apellido_materno].filter(Boolean).join(" ") + ", " + (f.nombres || "");
  }

  function cargarAnios() {
    $.post(CONTROLADOR + "controlador_anios.php", function (anios) {
      if (!$.isArray(anios)) return; // el error ya lo muestra la lista
      var opciones = '<option value="">Todos</option>';
      $.each(anios, function (_, a) {
        if (!a.anio) return; // registros sin fecha: se ven con "Todos"
        opciones += '<option value="' + escapar(a.anio) + '">' + escapar(a.anio) + " (" + a.cantidad + ")</option>";
      });
      $("#hs_filtro_anio").html(opciones);
    }, "json");
  }

  function listar() {
    tabla = $("#tabla_historial_sunedu").DataTable({
      serverSide: true,
      processing: true,
      destroy: true,
      pageLength: 10,
      lengthMenu: [[10, 25, 50, 100], [10, 25, 50, 100]],
      order: [[6, "desc"]],
      searchDelay: 500,
      pagingType: "full_numbers",
      ajax: {
        url: CONTROLADOR + "controlador_listar.php",
        type: "POST",
        data: function (d) {
          d.anio = $("#hs_filtro_anio").val();
          d.grado = $("#hs_filtro_grado").val();
          d.diploma = $("#hs_filtro_diploma").val();
        },
        // El servidor responde {status: "error", message} cuando falla la base de datos
        dataSrc: function (r) {
          if (r && r.status === "error") {
            Swal.fire("Historial SUNEDU", r.message, "error");
            return [];
          }
          return r.data;
        },
        error: function (xhr) {
          var r = xhr.responseJSON;
          Swal.fire("Historial SUNEDU", r && r.message ? r.message : "No se pudo cargar la lista (error " + xhr.status + ").", "error");
        },
      },
      columns: [
        {
          data: null, orderable: false, className: "text-center",
          render: function (d, t, f, meta) { return meta.settings._iDisplayStart + meta.row + 1; },
        },
        { data: "dni", className: "text-center", render: escapar },
        { data: null, render: function (d, t, f) { return escapar(nombreCompleto(f)); } },
        {
          data: "grado", className: "text-center",
          render: function (g) {
            return g === "TITULO"
              ? '<span class="badge badge-primary">TÍTULO</span>'
              : '<span class="badge badge-info">BACHILLER</span>';
          },
        },
        { data: "programa", render: escapar },
        {
          data: "modalidad",
          render: function (m, t, f) { return escapar(m) + (f.ciclo ? " - (Ciclo " + escapar(f.ciclo) + ")" : ""); },
        },
        { data: "diploma_fecha", className: "text-center", render: fecha },
        { data: "diploma_numero", className: "text-center", render: escapar },
        {
          data: "tiene_diploma", orderable: false, className: "text-center",
          render: function (s) {
            return s == 1
              ? '<span class="badge badge-success">SUBIDO</span>'
              : '<span class="badge badge-warning">PENDIENTE</span>';
          },
        },
        {
          data: null, orderable: false, className: "text-center", width: "130px",
          render: function (d, t, f) {
            var b = '<button class="btn btn-info btn-sm hs-detalle" title="Ver datos"><i class="fas fa-eye"></i></button> ';
            b += '<button class="btn btn-success btn-sm hs-subir" title="' + (f.tiene_diploma == 1 ? "Reemplazar diploma" : "Subir diploma") + '"><i class="fas fa-upload"></i></button> ';
            if (f.tiene_diploma == 1) {
              b += '<button class="btn btn-primary btn-sm hs-ver" title="Ver diploma"><i class="fas fa-file-pdf"></i></button> ';
              b += '<button class="btn btn-danger btn-sm hs-quitar" title="Quitar diploma"><i class="fas fa-trash"></i></button>';
            }
            return b;
          },
        },
      ],
      language: {
        processing: "Cargando...",
        search: "Buscar:",
        lengthMenu: "Mostrar _MENU_ registros",
        info: "Mostrando _START_ a _END_ de _TOTAL_ registros",
        infoEmpty: "Sin registros",
        infoFiltered: "(filtrado de _MAX_ registros)",
        zeroRecords: "No se encontraron registros",
        paginate: { first: "Primero", last: "Último", next: "Siguiente", previous: "Anterior" },
      },
    });
  }

  function filaDe(boton) {
    return tabla.row($(boton).closest("tr")).data();
  }

  // Secciones del detalle: [campo, etiqueta, ancho en columnas de 12]
  var SECCIONES = [
    ["Datos personales", [
      ["dni", "DNI", 2], ["apellido_paterno", "Apellido paterno", 3], ["apellido_materno", "Apellido materno", 3],
      ["nombres", "Nombres", 3], ["sexo", "Sexo", 1],
    ]],
    ["Grado académico", [
      ["grado", "Grado", 2], ["facultad", "Facultad", 4], ["programa", "Programa", 6],
      ["denominacion", "Denominación", 6], ["segunda_especialidad", "Segunda especialidad", 6],
      ["programa_estudio", "Programa de estudio", 2], ["numero_creditos", "Créditos", 1],
      ["modalidad", "Modalidad de obtención", 3], ["ciclo", "Ciclo", 1], ["modalidad_estudio", "Modalidad de estudio", 2],
      ["modo_sustentacion", "Modo de sustentación", 2], ["requisito_idioma", "Req. idioma", 1],
      ["procedencia_bachiller", "Procedencia del bachiller", 4],
      ["procedencia_institucion_origen", "Institución de origen", 4],
      ["procedencia_titulo_pedagogico", "Procedencia del título pedagógico", 4],
      ["trabajo_investigacion", "Trabajo de investigación", 12],
    ]],
    ["Fechas, resolución y diploma", [
      ["fecha_matricula", "Matrícula", 2], ["fecha_egreso", "Egreso", 2], ["fecha_inicio_tramite", "Inicio del trámite", 2],
      ["resolucion_numero", "N° de resolución", 3], ["resolucion_fecha", "Fecha de resolución", 3],
      ["diploma_numero", "N° de diploma", 2], ["diploma_fecha", "Fecha del diploma", 2], ["tipo_emision", "Tipo de emisión", 2],
      ["registro_libro", "Libro", 2], ["registro_folio", "Folio", 2], ["registro_numero", "Registro", 2],
    ]],
    ["Autoridades", [
      ["autoridad1", "Rector(e)", 4], ["autoridad2", "Secretario General", 4], ["autoridad3", "Decano de Facultad", 4],
    ]],
  ];

  function verDetalle(f) {
    $.post(CONTROLADOR + "controlador_detalle.php", { id_grado: f.id_grado }, function (r) {
      if (r.status !== "ok") {
        Swal.fire("Historial SUNEDU", r.message, "warning");
        return;
      }
      var d = r.data;
      var html = "";
      $.each(SECCIONES, function (_, s) {
        var campos = "";
        $.each(s[1], function (_, c) {
          var v = d[c[0]];
          if (v === null || v === "") return;
          if (/^fecha_|_fecha$/.test(c[0])) v = fecha(v);
          if (c[0] === "grado") v = v === "TITULO" ? "TÍTULO" : v;
          campos += '<div class="col-md-' + c[2] + ' hs-campo"><small>' + c[1] + "</small><div>" + escapar(v) + "</div></div>";
        });
        if (campos) html += '<div class="hs-seccion">' + s[0] + '</div><div class="row">' + campos + "</div>";
      });
      if (d.modalidad_original && d.modalidad_original !== d.modalidad) {
        html += '<small class="text-muted">Modalidad tal como vino en el Excel: ' + escapar(d.modalidad_original) + "</small>";
      }
      $("#hs_detalle_titulo").text("· ID " + d.id_grado);
      $("#hs_detalle_cuerpo").html(html);
      $("#modal_hs_detalle").modal("show");
    }, "json");
  }

  function abrirSubida(f) {
    $("#hs_diploma_id").val(f.id_grado);
    $("#hs_diploma_persona").text(nombreCompleto(f) + " - DNI " + f.dni);
    $("#hs_diploma_grado").text((f.grado === "TITULO" ? "Título" : "Bachiller") + " en " + (f.programa || "") + " · Diploma N° " + (f.diploma_numero || "-"));
    $("#hs_diploma_aviso").text(f.tiene_diploma == 1 ? "Este registro ya tiene un diploma: el archivo nuevo lo reemplazará." : "");
    $("#hs_diploma_archivo").val("");
    $("#modal_hs_diploma").modal("show");
  }

  function subirDiploma() {
    var archivo = $("#hs_diploma_archivo")[0].files[0];
    if (!archivo) {
      Swal.fire("Subir diploma", "Selecciona el PDF del diploma.", "warning");
      return;
    }
    if (!/\.pdf$/i.test(archivo.name)) {
      Swal.fire("Subir diploma", "El diploma debe ser un archivo PDF.", "warning");
      return;
    }
    if (archivo.size > 10 * 1024 * 1024) {
      Swal.fire("Subir diploma", "El archivo pasa de 10 MB.", "warning");
      return;
    }
    var datos = new FormData();
    datos.append("id_grado", $("#hs_diploma_id").val());
    datos.append("diploma", archivo);
    $("#hs_diploma_guardar").prop("disabled", true);
    $.ajax({
      url: CONTROLADOR + "controlador_subir_diploma.php",
      type: "POST",
      data: datos,
      processData: false,
      contentType: false,
      dataType: "json",
    }).done(function (r) {
      if (r.status === "ok") {
        $("#modal_hs_diploma").modal("hide");
        tabla.ajax.reload(null, false);
        Swal.fire("Subir diploma", r.message, "success");
      } else {
        Swal.fire("Subir diploma", r.message, "warning");
      }
    }).fail(function (xhr) {
      var r = xhr.responseJSON;
      Swal.fire("Subir diploma", r && r.message ? r.message : "No se pudo subir el archivo.", "error");
    }).always(function () {
      $("#hs_diploma_guardar").prop("disabled", false);
    });
  }

  function quitarDiploma(f) {
    Swal.fire({
      title: "¿Quitar el diploma?",
      text: "Se eliminará el PDF subido de " + nombreCompleto(f) + ".",
      icon: "warning",
      showCancelButton: true,
      confirmButtonColor: "#d33",
      confirmButtonText: "Sí, quitar",
      cancelButtonText: "Cancelar",
    }).then(function (res) {
      if (!res.isConfirmed) return;
      $.post(CONTROLADOR + "controlador_quitar_diploma.php", { id_grado: f.id_grado }, function (r) {
        tabla.ajax.reload(null, false);
        Swal.fire("Quitar diploma", r.message, r.status === "ok" ? "success" : "warning");
      }, "json");
    });
  }

  function iniciar() {
    cargarAnios();
    listar();
    $("#hs_filtro_anio, #hs_filtro_grado, #hs_filtro_diploma").on("change", function () {
      tabla.ajax.reload();
    });
    $("#tabla_historial_sunedu")
      .off("click")
      .on("click", ".hs-detalle", function () { verDetalle(filaDe(this)); })
      .on("click", ".hs-subir", function () { abrirSubida(filaDe(this)); })
      .on("click", ".hs-ver", function () {
        window.open(CONTROLADOR + "controlador_ver_diploma.php?id=" + encodeURIComponent(filaDe(this).id_grado), "_blank");
      })
      .on("click", ".hs-quitar", function () { quitarDiploma(filaDe(this)); });
  }

  return { iniciar: iniciar, subirDiploma: subirDiploma };
})();
