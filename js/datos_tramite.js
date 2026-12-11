// Datos del trámite: fecha de matrícula, fecha de egreso, fecha de inicio de trámite y créditos.
// Se registran en el primer formulario del expediente y el formulario del diploma los trae ya llenos.
// Las mismas reglas se validan otra vez en el servidor (controller/validar_datos_tramite.php).
var DatosTramite = (function () {
  var REGLAS = {
    pregrado: { creditos: 210, anios: 5 },
    posgrado: { creditos: 48, anios: 1 },
  };

  function fechaValida(valor) {
    if (!/^\d{4}-\d{2}-\d{2}$/.test(valor || "")) {
      return false;
    }
    var partes = valor.split("-").map(Number);
    var f = new Date(partes[0], partes[1] - 1, partes[2]);
    // Rechaza fechas imposibles como 30 de febrero, que Date corre al mes siguiente
    return f.getFullYear() === partes[0] && f.getMonth() === partes[1] - 1 && f.getDate() === partes[2] && partes[0] > 1900;
  }

  function aniosCompletos(desde, hasta) {
    var a = new Date(desde + "T00:00:00");
    var b = new Date(hasta + "T00:00:00");
    var anios = b.getFullYear() - a.getFullYear();
    if (b.getMonth() < a.getMonth() || (b.getMonth() === a.getMonth() && b.getDate() < a.getDate())) {
      anios--;
    }
    return anios;
  }

  // Devuelve el mensaje del primer error, o "" si todo está bien
  function validar(nivel, matricula, egreso, inicioTramite, creditos) {
    var regla = REGLAS[nivel];
    if (!matricula || !egreso || !inicioTramite || creditos === "" || creditos === null || creditos === undefined) {
      return "La fecha de matrícula, la fecha de egreso, la fecha de inicio de trámite y el número de créditos son obligatorios.";
    }
    if (!fechaValida(matricula)) return "La fecha de matrícula no es válida.";
    if (!fechaValida(egreso)) return "La fecha de egreso no es válida.";
    if (!fechaValida(inicioTramite)) return "La fecha de inicio de trámite no es válida.";

    var n = Number(creditos);
    if (!Number.isInteger(n) || n < 0) {
      return "El número de créditos debe ser un número entero.";
    }
    if (n < regla.creditos) {
      return "El número de créditos no puede ser menor a " + regla.creditos + ".";
    }
    if (matricula > egreso) {
      return "La fecha de matrícula no puede ser mayor a la fecha de egreso.";
    }
    if (aniosCompletos(matricula, egreso) < regla.anios) {
      return regla.anios === 1
        ? "Entre la fecha de matrícula y la fecha de egreso debe haber al menos 1 año completo."
        : "Entre la fecha de matrícula y la fecha de egreso debe haber al menos " + regla.anios + " años completos.";
    }
    if (inicioTramite < egreso) {
      return "La fecha de inicio de trámite no puede ser antes de la fecha de egreso.";
    }
    var hoy = new Date();
    var hoyTexto = hoy.getFullYear() + "-" + String(hoy.getMonth() + 1).padStart(2, "0") + "-" + String(hoy.getDate()).padStart(2, "0");
    if (inicioTramite > hoyTexto) {
      return "La fecha de inicio de trámite no puede ser una fecha futura.";
    }
    return "";
  }

  function limpiarFecha(valor) {
    // La BD guarda fechas vacías como 0000-00-00
    return fechaValida(valor) ? valor : "";
  }

  // Llena los cuatro campos del formulario de diploma con lo registrado en el expediente.
  // Si el expediente ya los tiene, quedan bloqueados; si es un registro antiguo sin ellos, se pueden escribir.
  function llenarDiploma(data, creditosPorDefecto) {
    var campos = {
      txt_fecha_matricula: limpiarFecha(data.Fecha_matricula),
      txt_fecha_egreso: limpiarFecha(data.Fecha_egreso),
      txt_fecha_inicio_tra: limpiarFecha(data.Fecha_inicio_tramite),
      txt_nro_credi: Number(data.Nro_creditos) > 0 ? data.Nro_creditos : (creditosPorDefecto || ""),
    };
    var completos = true;
    Object.keys(campos).forEach(function (id) {
      var input = document.getElementById(id);
      if (!input) return;
      input.value = campos[id];
      var tieneValor = campos[id] !== "" && !(id === "txt_nro_credi" && !(Number(data.Nro_creditos) > 0));
      input.readOnly = tieneValor;
      if (!tieneValor) completos = false;
    });
    var aviso = document.getElementById("aviso_datos_tramite");
    if (aviso) aviso.style.display = completos ? "" : "none";
  }

  return { validar: validar, llenarDiploma: llenarDiploma };
})();
