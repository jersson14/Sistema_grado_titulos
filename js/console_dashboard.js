var formato_numero = new Intl.NumberFormat("es-PE");

function numero(n) {
  return formato_numero.format(n);
}

// Trunca para que un avance incompleto nunca se muestre como 100 %
function porcentaje(con, total) {
  if (!total) {
    return "—";
  }
  return (Math.floor((con / total) * 1000) / 10).toFixed(1) + " %";
}

function ancho_barra(expedientes, con_diploma) {
  return expedientes ? (con_diploma / expedientes) * 100 + "%" : "0";
}

function llenar_fila(id, expedientes, con_diploma) {
  var fila = $("#" + id);
  var sin_diploma = expedientes - con_diploma;
  fila.find(".celda-exp").text(numero(expedientes));
  fila.find(".celda-con").text(numero(con_diploma));
  fila
    .find(".celda-sin")
    .text(numero(sin_diploma))
    .toggleClass("hay", sin_diploma > 0);
  fila.find(".celda-por").text(porcentaje(con_diploma, expedientes));
  fila.find(".barra span").css("width", ancho_barra(expedientes, con_diploma));
}

function celdas_numericas(expedientes, con_diploma) {
  var sin_diploma = expedientes - con_diploma;
  return [
    $("<td class='num'>").text(numero(expedientes)),
    $("<td class='num'>").text(numero(con_diploma)),
    $("<td class='num celda-sin'>")
      .toggleClass("hay", sin_diploma > 0)
      .text(numero(sin_diploma)),
  ];
}

function celda_nombre(nombre, expedientes, con_diploma) {
  return $("<th scope='row'>").append(
    $("<div class='nombre-fila'>").text(nombre),
    $("<div class='barra'>").append(
      $("<span>").css("width", ancho_barra(expedientes, con_diploma)),
    ),
  );
}

function llenar_tabla(cuerpo, pie, filas) {
  var total_exp = 0;
  var total_con = 0;
  var tbody = $("#" + cuerpo).empty();

  filas.forEach(function (fila) {
    var expedientes = Number(fila.expedientes);
    var con_diploma = Number(fila.con_diploma);
    total_exp += expedientes;
    total_con += con_diploma;
    tbody.append(
      $("<tr>").append(
        celda_nombre(fila.nombre, expedientes, con_diploma),
        celdas_numericas(expedientes, con_diploma),
      ),
    );
  });

  $("#" + pie)
    .empty()
    .append(
      $("<tr>").append(
        $("<th scope='row'>").text("Total"),
        celdas_numericas(total_exp, total_con),
      ),
    );
}

function llenar_programas(filas) {
  var tbody = $("#tabla_programas").empty();
  if (!filas.length) {
    tbody.append(
      $("<tr>").append(
        $("<td colspan='5'>").text("Esta sede aún no tiene expedientes registrados."),
      ),
    );
    return;
  }
  filas.forEach(function (fila) {
    var expedientes = Number(fila.expedientes);
    var con_diploma = Number(fila.con_diploma);
    var nivel = fila.nivel == "TITULO" ? "Título" : "Bachiller";
    var nombre = celda_nombre(fila.nombre, expedientes, con_diploma);
    // En celular el nivel va junto al nombre para que Sin diploma quepa en pantalla
    nombre.find(".nombre-fila").append(
      " ",
      $("<span class='etiqueta-nivel etiqueta-movil'>").text(nivel),
    );
    tbody.append(
      $("<tr>").append(
        nombre,
        $("<td class='col-nivel'>").append($("<span class='etiqueta-nivel'>").text(nivel)),
        celdas_numericas(expedientes, con_diploma),
      ),
    );
  });
}

function titulo_avance(total_exp, total_sin) {
  var titulo = $("#titulo_avance").empty();
  if (!total_exp) {
    titulo.text("Aún no hay expedientes registrados");
  } else if (!total_sin) {
    titulo.text("Los " + numero(total_exp) + " expedientes tienen diploma");
  } else {
    titulo.append(
      $("<strong>").text(
        numero(total_sin) +
          (total_sin == 1 ? " expediente sin diploma" : " expedientes sin diploma"),
      ),
      document.createTextNode(" de " + numero(total_exp) + " registrados"),
    );
  }
}

function cargar_panel() {
  var panel = $("#panel_resumen");
  if (!panel.length) {
    return;
  }
  $(".btn-actualizar").prop("disabled", true);

  $.ajax({
    url: "../controller/dashboard/controlador_dashboard.php",
    type: "POST",
    dataType: "json",
  })
    .done(function (data) {
      var total_exp = 0;
      var total_con = 0;
      var niveles = {};
      var lista = ["BACHILLER", "TITULO"];

      data.niveles.forEach(function (fila) {
        niveles[fila.nivel] = fila;
      });
      if (data.posgrado) {
        niveles.POSGRADO = data.posgrado;
        lista.push("POSGRADO");
      }

      lista.forEach(function (nivel) {
        var fila = niveles[nivel] || { expedientes: 0, con_diploma: 0 };
        total_exp += Number(fila.expedientes);
        total_con += Number(fila.con_diploma);
        llenar_fila("nivel_" + nivel, Number(fila.expedientes), Number(fila.con_diploma));
      });
      llenar_fila("nivel_TOTAL", total_exp, total_con);
      titulo_avance(total_exp, total_exp - total_con);

      $("#barra_general span").css("width", ancho_barra(total_exp, total_con));
      $("#leyenda_con").text(numero(total_con));
      $("#leyenda_sin").text(numero(total_exp - total_con));
      $("#leyenda_avance").text(porcentaje(total_con, total_exp));

      $("#personas_pregrado").text(numero(data.personas_pregrado));
      $("#registros_mes").text(numero(data.registros_mes));

      if (data.sede !== undefined) {
        $("#nombre_sede").text(data.sede.replace(/^SEDE\s+/i, ""));
        llenar_programas(data.programas);
      } else {
        $("#personas_posgrado").text(numero(data.personas_posgrado));
        llenar_tabla("tabla_sedes", "total_sedes", data.sedes);
        llenar_tabla("tabla_facultades", "total_facultades", data.facultades);

        var catalogos = data.catalogos;
        var bachiller = Number(catalogos.programas_bachiller);
        var titulo = Number(catalogos.programas_titulo);
        $("#total_facultades_activas").text(numero(catalogos.facultades));
        $("#total_programas_pre").text(numero(bachiller + titulo));
        $("#detalle_programas_pre").text(
          numero(bachiller) + " de bachiller, " + numero(titulo) + " de título",
        );
        $("#total_programas_pos").text(numero(catalogos.programas_posgrado));
        $("#total_autoridades").text(numero(catalogos.autoridades));
      }

      $("#panel_error").prop("hidden", true);
      $("#panel_hora").text(
        "Actualizado a las " +
          new Date().toLocaleTimeString("es-PE", { hour: "2-digit", minute: "2-digit" }),
      );
    })
    .fail(function (xhr, status) {
      // Un "abort" lo pide el propio código, no es un error
      if (status !== "abort") {
        $("#panel_error").prop("hidden", false);
      }
    })
    .always(function () {
      panel.attr("aria-busy", "false");
      $(".btn-actualizar").prop("disabled", false);
    });
}
