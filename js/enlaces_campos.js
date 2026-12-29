// Muestra debajo de cada campo de texto de los formularios los enlaces que contiene, en azul y clicables.
// Sirve para Trabajo de Investigación, Metadato o Link y cualquier otro campo con una URL.
(function () {
  var PATRON = /\b(?:https?:\/\/|www\.)[^\s<>"']+/gi;
  var CAMPOS = ".modal textarea, .modal input[type='text']";

  function enlacesDe(texto) {
    var lista = [];
    (texto || "").replace(PATRON, function (url) {
      url = url.replace(/[.,;:)\]]+$/, ""); // signos de puntuación al final no son parte del enlace
      if (lista.indexOf(url) === -1) lista.push(url);
    });
    return lista;
  }

  function actualizar(campo) {
    var $campo = $(campo);
    var valor = $campo.val() || "";
    if ($campo.data("enlaces-valor") === valor) return;
    $campo.data("enlaces-valor", valor);

    // En un grupo con botones (input-group) los enlaces van debajo del grupo
    var ancla = $campo.parent(".input-group").length ? $campo.parent() : $campo;
    var caja = ancla.next(".enlaces-campo");
    var enlaces = enlacesDe(valor);
    if (!enlaces.length) {
      caja.remove();
      return;
    }
    if (!caja.length) {
      caja = $('<div class="enlaces-campo"></div>').insertAfter(ancla);
    }
    caja.empty();
    $.each(enlaces, function (_, url) {
      var destino = /^https?:\/\//i.test(url) ? url : "http://" + url;
      $("<a>", { href: destino, target: "_blank", rel: "noopener noreferrer", title: "Abrir enlace en otra pestaña" })
        .append('<i class="fas fa-external-link-alt"></i> ')
        .append(document.createTextNode(url))
        .appendTo(caja);
    });
  }

  // Al escribir o pegar
  $(document).on("input change", CAMPOS, function () {
    actualizar(this);
  });

  // Los campos que se llenan por código (botones de búsqueda, editar, ver más) no disparan eventos:
  // se intercepta la asignación del valor para mostrar el enlace en el mismo momento
  function revisarLuego(campo) {
    if (!$(campo).is(CAMPOS)) return;
    setTimeout(function () { actualizar(campo); }, 0);
  }
  [window.HTMLInputElement, window.HTMLTextAreaElement].forEach(function (Tipo) {
    var desc = Tipo && Object.getOwnPropertyDescriptor(Tipo.prototype, "value");
    if (!desc || !desc.set || !desc.configurable) return;
    Object.defineProperty(Tipo.prototype, "value", {
      configurable: true,
      enumerable: desc.enumerable,
      get: desc.get,
      set: function (v) {
        desc.set.call(this, v);
        revisarLuego(this);
      },
    });
  });

  // Respaldo: por si algún campo se llena de otra forma, se revisan los formularios abiertos cada segundo
  setInterval(function () {
    $(".modal.show").find("textarea, input[type='text']").each(function () {
      actualizar(this);
    });
  }, 1000);

  $("<style>").text(
    ".enlaces-campo{margin-top:4px;font-size:13px;line-height:1.4;word-break:break-all}" +
    ".enlaces-campo a{display:block;color:#0d6efd;text-decoration:underline}" +
    ".enlaces-campo a:hover{color:#0a58ca}"
  ).appendTo("head");
})();
