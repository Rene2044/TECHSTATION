<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="Carrito.aspx.cs" Inherits="TipicosYeams.Carrito" %>


<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    Carrito
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="container mt-5">
    <h2 class="text-center mb-4">Carrito de Compra</h2>
    <div class="row mt-5 mb-5">
        <!-- Columna izquierda: productos en el carrito -->
        <div class="col-md-8">
            <div id="cartItems" class="table-responsive">
                <table class="table table-bordered"> 
                    <thead> 
                        <tr> 
                            <th>Imagen</th>
                            <th>Producto</th> 
                            <th>Precio</th> 
                            <th>Cantidad</th> 
                            <th>Subtotal</th> 
                            <th>Acciones</th> 
                        </tr> 
                    </thead> 
                    <tbody id="cartItemsBody"> 
                        <!-- Aquí se inyectarán los productos --> 
                    </tbody> 
                </table> 
            </div>
        </div>


        <!-- Columna derecha: resumen del carrito -->
        <div class="col-md-4">
            <div class="summary-box">
                <h4>Total del Carrito</h4>
                <div class="d-flex justify-content-between">
                    <p>Subtotal</p>
                    <p id="subtotalCarrito">$0.00</p> 
                </div> 
                <div class="d-flex align-items-center mt-3"> 
                    <input type="radio" name="envio" id="recoger" value="0" checked onchange="calcularTotal()"> 
                    <label for="recoger" class="ml-2 radio-label">Recoger en sucursal</label> 
                </div> 
                <div class="d-flex align-items-center mt-2"> 
                    <input type="radio" name="envio" id="enviar" value="1.50" onchange="calcularTotal()"> 
                    <label for="enviar" class="ml-2 radio-label">Enviar a... - Precio fijo: <span style="color:red;">$1.50</span></label> 
                </div> 
                <p class="mt-2 change-address"></p> 
                <div class="d-flex justify-content-between mt-4"> 
                    <h5>Total</h5> 
                    <h5 id="totalCarrito">$0.00</h5>
                </div>
                <button type="button" class="btn btn-danger btn-block btn-finalizar mt-4" onclick="finalizarCompra()">Finalizar Compra</button>
                <!--<button class="btn btn-danger btn-block btn-finalizar mt-4" onclick="finalizarCompra()">Finalizar Compra</button> -->
            </div>
        </div>
    </div>
</div>

   
<!-- Modal para ingresar nueva dirección --> 
    <div id="modalDireccion" class="modal" style="display:none;"> 
        <div class="modal-content"> 
            <span class="close" onclick="cerrarFormularioDireccion()">&times;</span> 
            <h2>Cambiar dirección de envío</h2> 
            <input type="text" id="txtNuevaDireccion" class="form-control" placeholder="Nueva dirección" /> 
            <button type="button" class="btn btn-primary mt-2" onclick="guardarNuevaDireccion()">Guardar</button> 
        </div> 
    </div>

    <script> 
        document.addEventListener('DOMContentLoaded', cargarProductos);

        function cargarProductos() {
            renderCart();
        }
           

        // Función para renderizar los productos en el carrito
        function renderCart() {
            const cartItemsBody = document.getElementById('cartItemsBody');
            const productos = JSON.parse(localStorage.getItem('productos')) || [];
            cartItemsBody.innerHTML = '';

            productos.forEach((producto, index) => {
                const itemHtml = `
               <tr>
               <td><img src="${producto.imagen}" alt="${producto.nombre}" style="width: 100px;"></td>
               <td>${producto.nombre} </td>
               <td>$${producto.precio.toFixed(2)}</td> 
               <td>
                   <div class="d-flex align-items-center">
                       <button type="button" class="btn btn-outline-secondary" onclick="decrement(${index})">-</button> 
                       <input type="text" value="${producto.cantidad}" class="form-control text-center mx-2" style="width: 60px;" readonly /> 
                       <button type="button" class="btn btn-outline-secondary" onclick="increment(${index})">+</button> 
                   </div>
               </td>
               <td>$${(producto.precio * producto.cantidad).toFixed(2)}</td> 
               <td><button type="button" class="btn btn-outline-danger" onclick="eliminar(${index})">Eliminar</button></td> 
               </tr>`;
                cartItemsBody.insertAdjacentHTML('beforeend', itemHtml);
            });
            calcularTotal();
        }


        // Funciones para incrementar y decrementar cantidad 
        function increment(index) {
            let productos = JSON.parse(localStorage.getItem('productos')) || [];
            productos[index].cantidad++;
            localStorage.setItem('productos', JSON.stringify(productos));
            renderCart();
        }

        function decrement(index) {
            let productos = JSON.parse(localStorage.getItem('productos')) || [];
            if (productos[index].cantidad > 1) {
                productos[index].cantidad--;
            }
          
                localStorage.setItem('productos', JSON.stringify(productos)); renderCart();
                renderCart();
        }

        function eliminar(index) {
            let productos = JSON.parse(localStorage.getItem('productos')) || [];
            productos.splice(index, 1); 
            localStorage.setItem('productos', JSON.stringify(productos));
            renderCart();
        }

        // Función para actualizar subtotal y total del carrito
        function calcularTotal() {
            const productos = JSON.parse(localStorage.getItem('productos')) || [];
            let subtotalCarrito = productos.reduce((total, producto) => total + producto.precio * producto.cantidad, 0);
            document.getElementById('subtotalCarrito').innerText = "$" + subtotalCarrito.toFixed(2);
            let envio = parseFloat(document.querySelector('input[name="envio"]:checked').value);
            let total = subtotalCarrito + envio;
            document.getElementById('totalCarrito').innerText = "$" + total.toFixed(2);
        }


        // Función para finalizar la compra 

        function finalizarCompra() {
            const productos = JSON.parse(localStorage.getItem('productos')) || [];
            if (productos.length === 0) {
                Swal.fire({
                    title: '',
                    text: 'Por favor añada un platillo al carrito',
                    icon: 'warning',
                    confirmButtonText: 'Aceptar'
                });
            } else {
            const recoger = document.getElementById('recoger').checked;
            if (recoger) {
                window.location.href = 'RecogerSucursal.aspx';
            } else {
                window.location.href = 'FinalizarCompra.aspx';
            }
            }
        }

        // Inicializar el carrito 
        document.addEventListener('DOMContentLoaded', cargarProductos); 

    </script>



</asp:Content>

