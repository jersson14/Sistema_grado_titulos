var datos_empresa = null;
function listar_empresa(){
  var panel = $("#panel_institucion");
  if(!panel.length){
    return;
  }
  $.ajax({
    url:"../controller/empresa/controlador_listar_empresa.php",
    type:'POST',
    dataType:'json'
  }).done(function(resp){
    datos_empresa = resp.data && resp.data.length ? resp.data[0] : null;
    panel.find(".editar, .foto").prop("disabled",!datos_empresa);
    if(!datos_empresa){
      $("#empresa_nombre").text("No hay datos registrados");
      return;
    }
    $("#empresa_nombre").text(datos_empresa.emp_razon);
    $("#empresa_email").text(datos_empresa.emp_email);
    $("#empresa_telefono").text(datos_empresa.emp_telefono);
    $("#empresa_codigo").text(datos_empresa.emp_cod);
    $("#empresa_direccion").text(datos_empresa.emp_direccion);
    $("#empresa_logo").attr("src","../"+datos_empresa.emp_logo).prop("hidden",false);
  }).fail(function(){
    $("#empresa_nombre").text("No se pudieron cargar los datos. Actualiza la página.");
  });
}
$(document).on('click','#panel_institucion .editar',function(){
    var data = datos_empresa;
    $("#modal_editar").modal('show');
    document.getElementById('txt_id_empresa').value=data.empresa_id;
    document.getElementById('txt_nombre').value=data.emp_razon;
    document.getElementById('txt_email').value=data.emp_email;
    document.getElementById('txt_codigo').value=data.emp_cod;
    document.getElementById('txt_telefono').value=data.emp_telefono;
    document.getElementById('txt_direccion').value=data.emp_direccion;
  })
  function Modificar_Empleado(){
    let id = document.getElementById('txt_id_empresa').value;
    let nom = document.getElementById('txt_nombre').value;
    let email = document.getElementById('txt_email').value;
    let cod = document.getElementById('txt_codigo').value;
    let tel = document.getElementById('txt_telefono').value;
    let dir = document.getElementById('txt_direccion').value;

    if(id.length==0 || nom.length==0 || email.length==0 || cod.length==0 || tel.length==0 || dir.length==0){
        return Swal.fire("Mensaje de Advertencia","Tiene campos vacios","warning");
    }
    if(validar_email(email)){
  
    }else{
      return Swal.fire("Mensaje de Advertencia","El formato de Email es incorrecto","warning");
  
    }
    $.ajax({
      "url":"../controller/empresa/controlador_modificar_empresa.php",
      type:'POST',
      data:{
          id:id,
          nom:nom,
          email:email,
          cod:cod,
          tel:tel,
          dir:dir,

      }
    }).done(function(resp){
      if(resp>0){
          Swal.fire("Mensaje de Confirmación","Datos de la institución Actualizado","success").then((value)=>{
            listar_empresa();
          $("#modal_editar").modal('hide');

          });
        
      }else{
        return Swal.fire("Mensaje de Error","No se completo el proceso","error");
  
      }
    })
  }
  function validar_email(email) {
    var regex = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
    return regex.test(email) ? true : false;
  }
  $(document).on('click','#panel_institucion .foto',function(){
    var data = datos_empresa;
    $("#modal_editar_foto").modal('show');
    document.getElementById('txt_idempresa_foto').value=data.empresa_id;
    document.getElementById('lb_empresa').innerHTML=data.emp_razon;
    document.getElementById('fotoactual').value=data.emp_logo;
  
  })
  function Modificar_Foto_Empresa(){
    let id = document.getElementById("txt_idempresa_foto").value
    let foto = document.getElementById("txt_foto").value
    let fotoactual = document.getElementById("fotoactual").value
  
    if(id.length==0 || foto.length==0){
      return Swal.fire("Mensaje de Advertencia","Tiene campos vacios","warning");
  }
  
      let extension = foto.split('.').pop();
      let nombrefoto="";
      let f = new Date();
      if(foto.length>0){
        nombrefoto="IMG"+f.getDate()+"-"+(f.getMonth()+1)+"-"+f.getFullYear()+"-"+f.getHours()+"-"+f.getMilliseconds()+"."+extension;
      }
      let formData = new FormData();
      let fotoobj = $("#txt_foto")[0].files[0];
  
      formData.append("id",id);
      formData.append("nombrefoto",nombrefoto);
      formData.append("fotoactual",fotoactual);
      formData.append("foto",fotoobj);
      $.ajax({
        url:"../controller/empresa/controlador_empresa_modificar_foto.php",
        type:'POST',
        data:formData,
        contentType:false,
        processData:false,
        success:function(resp){
          if(resp.length>0){
            Swal.fire("Mensaje de Confirmación","Foto actualizada","success").then((value)=>{
              $("#modal_editar_foto").modal('hide');
              listar_empresa();
              document.getElementById('txt_foto').value="";
  
            });
          }else{
            Swal.fire("Mensaje de Advertencia","No se pudo actualizar la foto","warning");
          }
        }
      });
  }

  function Total_facultad(){
    $.ajax({
        "url":"../controller/empresa/controlador_total_facultades.php",
        type:'POST'
        }).done(function(resp){
        var data = JSON.parse(resp);
        var cadena="";
        if(data.length>0){
          $("#total_facul").html(data[0][0]);
        }
        else{
            return Swal.fire("Mensaje de Error","No se pudo traer los resultados","error");
        }
    })
  }
  

  function Total_escuelas(){
    $.ajax({
        "url":"../controller/empresa/controlador_total_escuelas.php",
        type:'POST'
        }).done(function(resp){
        var data = JSON.parse(resp);
        var cadena="";
        if(data.length>0){
          $("#totalescuelas").html(data[0][0]);
        }
        else{
            return Swal.fire("Mensaje de Error","No se pudo traer los resultados","error");
        }
    })
  }
  function Total_programada(){
    $.ajax({
        "url":"../controller/empresa/controlador_total_programas.php",
        type:'POST'
        }).done(function(resp){
        var data = JSON.parse(resp);
        var cadena="";
        if(data.length>0){
          $("#total_program").html(data[0][0]);
        }
        else{
            return Swal.fire("Mensaje de Error","No se pudo traer los resultados","error");
        }
    })
  }
  
  function Total_autoridad(){
    $.ajax({
        "url":"../controller/empresa/controlador_total_autoridad.php",
        type:'POST'
        }).done(function(resp){
        var data = JSON.parse(resp);
        var cadena="";
        if(data.length>0){
          $("#total_autoridad").html(data[0][0]);
        }
        else{
            return Swal.fire("Mensaje de Error","No se pudo traer los resultados","error");
        }
    })
  }