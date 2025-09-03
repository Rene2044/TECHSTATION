<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="EmpanadasDePlatano.aspx.cs" Inherits="TipicosYeams.EmpanadasDePlatano" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Title" runat="server">
    Empanadas de Platano
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<!-- Contenedor de la página de detalle de la pupusa -->
<div class="container mt-5">
    <div class="row mt-3 mb-5">
        <!-- Columna de imagen grande de la pupusa a la izquierda -->
        <div class="col-md-6">
            
            <img src="Resources/router.jpg" alt="Empanadas" style="width: 100%; height: auto; border-radius: 8px;">
        </div>

        <!-- Columna de detalles a la derecha -->
        <div class="col-md-6">
            <!-- Nombre de la pupusa y precio -->
            <h2 style="font-weight: bold;">TP-link</h2>
            <p style="color: red; font-size: 1.5rem; font-weight: bold;">$50.00</p>

            <!-- Descripción de la pupusa -->
            <p style="color: gray; font-size: 1rem;">
                <strong>Descripción:</strong> 
            </p>

            <!-- Selector de masa (maíz o arroz) -->
           <div class="form-group mt-3">
           <label for="masa" style="font-weight: bold;">Relleno de</label>
              <select id="masa" class="form-control" style="width: 150px;">
              <option value=""></option>
              <option value="Leche">Leche</option>
             </select>
         </div>

            <!-- Selector de cantidad con botones de incremento y decremento -->
            <div class="form-group mt-3">
                <label for="cantidad" style="font-weight: bold;">Cantidad</label>
                <div class="d-flex align-items-center">
                    <!-- Botón de decremento -->
                    <button class="btn btn-outline-secondary" onclick="decrement()" style="font-size: 1.25rem; padding: 5px 10px;">-</button>
                    
                    <!-- Input para la cantidad -->
                    <input type="number" id="cantidad" value="1" min="1" class="form-control text-center" style="width: 60px; margin: 0 10px; font-size: 1.25rem;">
                    
                    <!-- Botón de incremento -->
                    <button class="btn btn-outline-secondary" onclick="increment()" style="font-size: 1.25rem; padding: 5px 10px;">+</button>
                </div>
            </div>
             <!-- Comentario personalizado -->
<div class="form-group mt-3">
    <label for="comentarioPersonalizado" class="fw-bold">Comentarios sobre tu pedido</label>
    <textarea id="comentarioPersonalizado" class="form-control" rows="2"
      placeholder="Ej: sin azúcar, extra relleno, sin canela, con miel aparte..."
        style="resize: none; font-size: 0.95rem; border: 1px solid #ccc; border-radius: 6px;"></textarea>
    <small class="text-muted">Agrega preferencias o restricciones alimenticias si lo deseas.</small>
</div>

            <!-- Botón para añadir al carrito -->
            <button type="button" class="btn btn-danger mt-4" style="width: 100%; font-size: 1.25rem;" onclick="addToCart()">Añadir al carrito</button>

            <!-- Modal de confirmación de producto añadido -->
            <div id="modal" style="display: none; position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); 
                background: white; padding: 20px; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.3); z-index: 1000;"> 
                <p style="font-size: 1.2rem; font-weight: bold;">Producto añadido al carrito</p> 
                <button type="button" class="btn btn-primary" onclick="closeModal()">Aceptar</button> 
            </div>

            <!-- Fondo para modal -->
            <div id="modal-overlay" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 999;"></div>   

            <!-- Información adicional -->
            <p class="mt-3" style="color: gray; font-size: 0.9rem;">
                <strong>Categoría:</strong> Antojitos Dulces (Empanadas de Platano)<br>
                <strong>Empresa:</strong> Tipicos Yeams
            </p>
        </div>
    </div>
</div>

<!-- Script para los botones de incremento y decremento de cantidad -->
<script>
    function increment() {
        let cantidad = document.getElementById('cantidad');
        cantidad.value = parseInt(cantidad.value) + 1;
    }

    function decrement() {
        let cantidad = document.getElementById('cantidad');
        if (parseInt(cantidad.value) > 1) {
            cantidad.value = parseInt(cantidad.value) - 1;
        }
    }

    function addToCart() {
        var cantidad = document.getElementById('cantidad').value;
        var relleno = document.getElementById('masa').value;
        var producto = " (" + relleno + ")";
        var precio = 2.50;
        var subtotal = cantidad * precio;
        let productos = JSON.parse(localStorage.getItem('productos')) || [];

        // Verificar si el producto ya está en el carrito 
        let productoExistente = productos.find(p => p.nombre === producto && p.relleno === relleno);
        if (productoExistente) {
            productoExistente.cantidad += parseInt(cantidad);
        } else {
            const nuevoProducto = {
                id: productos.length + 1,
                nombre: producto,
                relleno: relleno,
                imagen: 'resources/router.jpg',
                precio: parseFloat(precio),
                cantidad: parseInt(cantidad)
            };
            productos.push(nuevoProducto);
        }

        localStorage.setItem('productos', JSON.stringify(productos));
        console.log(productos); 

        // Mostrar modal 
        showModal(); // Llamada AJAX para agregar al carrito 
    }

    function showModal() {
        document.getElementById('modal').style.display = 'block';
        document.getElementById('modal-overlay').style.display = 'block';
    }

    function closeModal() {
        document.getElementById('modal').style.display = 'none';
        document.getElementById('modal-overlay').style.display = 'none';
        // Opcional: redirigir al carrito después de cerrar el modal 
        window.location.href = "Carrito.aspx";
    }

</script>


</asp:Content>
