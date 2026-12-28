// Historial SUNEDU en el registro de Título: lo usa el botón BACHILLER (buscarBachiller).
// Solo llena los campos vacíos, para no pisar lo que ya trajo el sistema, Reniec, UMIL o lo escrito a mano.
var HistorialSuneduBuscar = (function () {
  var CONTROLADOR = "../controller/historial_sunedu/";

  function escapar(texto) {
    return $("<div>").text(texto == null ? "" : String(texto)).html();
  }

  function fecha(valor) {
    if (!valor) return "-";
    var p = valor.split("-");
    return p[2] + "/" + p[1] + "/" + p[0];
  }

  function nombreGrado(g) {
    return g === "TITULO" ? "Título" : "Bachiller";
  }

  // Registros del DNI en el historial. Nunca falla: ante un error devuelve una lista vacía.
  function consultar(dni) {
    dni = (dni || "").trim();
    if (!/^\d{8}$/.test(dni)) return Promise.resolve([]);
    return new Promise(function (resolver) {
      $.ajax({ url: CONTROLADOR + "controlador_buscar_dni.php", type: "POST", data: { dni: dni }, dataType: "json" })
        .done(function (r) { resolver(r && r.status === "ok" ? r.data : []); })
        .fail(function () { resolver([]); });
    });
  }

  // El registro más reciente del grado pedido, o null
  function ultimo(registros, grado) {
    var lista = $.grep(registros, function (r) { return r.grado === grado; });
    return lista.length ? lista[lista.length - 1] : null;
  }

  // Devuelve "lleno", "igual", "distinto" o "" (sin dato en el historial o campo inexistente)
  function llenarCampo(selector, valor) {
    var campo = $(selector);
    if (!campo.length || valor === null || valor === undefined || valor === "") return "";
    valor = String(valor);
    var actual = (campo.val() || "").toString().trim();
    if (actual === "") {
      if (campo.is("select") && !campo.find('option[value="' + valor.replace(/"/g, '\\"') + '"]').length) return "";
      campo.val(valor).trigger("change");
      return "lleno";
    }
    return actual.toUpperCase() === valor.toUpperCase() ? "igual" : "distinto";
  }

  // 040 es el código SUNEDU de la UTEA
  function esUtea(procedencia) {
    var p = (procedencia || "").toUpperCase();
    return p === "040" || p.indexOf("TECNOLÓGICA DE LOS ANDES") !== -1 || p.indexOf("TECNOLOGICA DE LOS ANDES") !== -1;
  }

  // Llena el formulario con un registro del historial. Devuelve qué campos llenó y cuáles tenían otro valor.
  function llenar(registro) {
    var campos = [
      ["#txt_nom", registro.nombres, "Nombres"],
      ["#txt_apepa", registro.apellido_paterno, "Apellido paterno"],
      ["#txt_apema", registro.apellido_materno, "Apellido materno"],
      ["#select_sexo", registro.sexo, "Sexo"],
      ["#txt_fecha_matri", registro.fecha_matricula, "Fecha de matrícula"],
      ["#txt_fecha_egres", registro.fecha_egreso, "Fecha de egreso"],
      // Algunos registros antiguos traen 0 créditos: se toma como dato vacío
      ["#txt_nro_credi_reg", registro.numero_creditos > 0 ? registro.numero_creditos : "", "Número de créditos"],
      ["#txt_fecha_inicio_tra_reg", registro.fecha_inicio_tramite, "Fecha de inicio del trámite"],
      // Procedencias: solo cuando el bachiller o la institución de origen no son la UTEA
      ["#txt_proceden_bachi", esUtea(registro.procedencia_bachiller) ? "" : registro.procedencia_bachiller, "Procedencia de bachiller"],
      ["#txt_procedeni_insti_ori", registro.procedencia_institucion_origen, "Procedencia de institución de origen"],
      ["#txt_proceden_titu_ori", registro.procedencia_titulo_pedagogico, "Procedencia del título pedagógico"],
    ];
    // Los 4 datos del trámite: si el historial no los tiene, se avisa
    var DEL_TRAMITE = ["Fecha de matrícula", "Fecha de egreso", "Número de créditos", "Fecha de inicio del trámite"];
    var llenados = [];
    var distintos = [];
    var faltantes = [];
    $.each(campos, function (_, c) {
      if ((c[1] === null || c[1] === undefined || c[1] === "") && DEL_TRAMITE.indexOf(c[2]) !== -1) {
        faltantes.push(c[2]);
        return;
      }
      var r = llenarCampo(c[0], c[1]);
      if (r === "lleno") llenados.push(c[2]);
      if (r === "distinto") distintos.push(c[2]);
    });
    // Trae PRESENCIAL por defecto: se toma el del historial
    var modoEstudio = (registro.modalidad_estudio || "").toUpperCase();
    if (modoEstudio && $("#txt_modo_estu").length && $("#txt_modo_estu").val() !== modoEstudio) {
      $("#txt_modo_estu").val(modoEstudio);
      llenados.push("Modo de estudio");
    }
    // Facultad y escuela de Título: solo si el formulario aún no tiene facultad (el sistema ya la eligió si encontró al bachiller)
    var escuela = "";
    var facultad = $("#select_facultad");
    if (facultad.length && !facultad.val()) {
      if (registro.escuela_titulo_id && facultad.find('option[value="' + registro.escuela_titulo_facultad + '"]').length) {
        // El segundo parámetro hace que el select de escuela marque esta escuela al cargarse
        facultad.val(registro.escuela_titulo_facultad).trigger("change", [registro.escuela_titulo_id]);
        llenados.push("Facultad y escuela (" + registro.escuela_titulo_nombre + ")");
      } else {
        escuela = registro.programa || "";
      }
    }
    // SUNEDU no registra la sede
    var sedePendiente = $("#select_cede").length > 0 && !$("#select_cede").val();
    return { llenados: llenados, distintos: distintos, faltantes: faltantes, grado: registro.grado,
             sinEscuela: escuela, sedePendiente: sedePendiente };
  }

  function enlaceDiploma(registro) {
    if (registro.tiene_diploma != 1) return "";
    return ' · <a href="' + CONTROLADOR + "controlador_ver_diploma.php?id=" + encodeURIComponent(registro.id_grado) +
      '" target="_blank"><i class="fas fa-file-pdf"></i> ver diploma</a>';
  }

  // Bloque HTML para el mensaje del botón BACHILLER
  function resumen(registros, usado, resultado) {
    if (!registros.length) {
      return "<strong>ℹ Historial SUNEDU:</strong> El DNI no tiene registros.";
    }
    var html = "<strong>✓ Historial SUNEDU:</strong><br><div style='margin: 5px 0 5px 15px;'>";
    $.each(registros, function (_, r) {
      html += nombreGrado(r.grado) + " en " + escapar(r.programa || "-") + " · Diploma N° " +
        escapar(r.diploma_numero || "-") + " del " + fecha(r.diploma_fecha) + enlaceDiploma(r) + "<br>";
    });
    html += "</div>";
    if (usado && resultado) {
      html += resultado.llenados.length
        ? "<div style='margin-left:15px'>Campos completados con el historial: " + resultado.llenados.join(", ") + ".</div>"
        : "<div style='margin-left:15px'>No había campos vacíos que completar con el historial.</div>";
      if (resultado.llenados.indexOf("Fecha de inicio del trámite") !== -1 && resultado.grado !== "TITULO") {
        html += "<div style='margin-left:15px;color:#b45309'>La fecha de inicio del trámite viene del trámite de " +
          nombreGrado(resultado.grado) + ": revisa que corresponda al trámite del título.</div>";
      }
      if (resultado.faltantes.length) {
        html += "<div style='margin-left:15px;color:#b91c1c'><b>El historial SUNEDU no tiene:</b> " + resultado.faltantes.join(", ") +
          ". Complétalos a mano.<br><small>SUNEDU registra la matrícula y el egreso desde 2016, los créditos desde 2017-2018" +
          " y la fecha de inicio del trámite desde 2020; los registros anteriores no los traen.</small></div>";
      }
      if (resultado.sinEscuela) {
        html += "<div style='margin-left:15px;color:#b91c1c'><b>Escuela:</b> el programa del historial (" + escapar(resultado.sinEscuela) +
          ") no tiene una escuela de Título en el sistema. Selecciona la facultad y la escuela a mano.</div>";
      }
      if (resultado.sedePendiente) {
        html += "<div style='margin-left:15px;color:#b45309'><b>Sede:</b> SUNEDU no registra la sede. Selecciónala en Datos del Expediente.</div>";
      }
      if (resultado.distintos.length) {
        html += "<div style='margin-left:15px;color:#b45309'>Tienen otro valor que en el historial (no se cambiaron): " +
          resultado.distintos.join(", ") + ".</div>";
      }
    }
    // El formulario no tiene campo para el programa de estudio: se avisa si no es ciclo regular
    if (usado && usado.programa_estudio && usado.programa_estudio !== "CICLO REGULAR") {
      html += "<div style='margin-left:15px;color:#b45309'><b>Programa de estudio en SUNEDU:</b> " +
        escapar(usado.programa_estudio) + ". Tenlo en cuenta al registrar.</div>";
    }
    if (!ultimo(registros, "BACHILLER")) {
      html += "<div style='margin-left:15px;color:#b45309'>No figura un bachiller de la UTEA en el historial: si su bachiller es de otra universidad, " +
        "llena <b>Procedencia de Bachiller</b> en Datos de la Modalidad.</div>";
    }
    var titulo = ultimo(registros, "TITULO");
    if (titulo) {
      html += "<div style='margin-left:15px;color:#b91c1c'><b>Atención:</b> esta persona ya figura en SUNEDU con el Título en " +
        escapar(titulo.programa || "-") + " (diploma N° " + escapar(titulo.diploma_numero || "-") + ", " + fecha(titulo.diploma_fecha) + ").</div>";
    }
    return html;
  }

  return { consultar: consultar, ultimo: ultimo, llenar: llenar, resumen: resumen };
})();
