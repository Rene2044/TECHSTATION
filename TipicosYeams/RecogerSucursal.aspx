<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="RecogerSucursal.aspx.cs" Inherits="TipicosYeams.RecogerSucursal" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Title" runat="server">
    Finalizar Compra-Recoger en Sucursal
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container mt-5"> 
    <div class="row"> 
        <!-- Sección de Detalles de Facturación --> 
        <div class="col-lg-12 border p-4"">
            <h2 class="text-center mb-4">Detalles del Pedido</h2> 
         <div style="text-align: center;">
  <img src="resources/logoTramparente.png" width="200" alt="Logo" />
</div>
            <div class="form-group col-md-6- border p-4 text-center"> 
                <label for="nombre">Ingrese su nombre, para que pueda recoger su pedido *</label> 
                <input type="text" id="nombre" name="nombre" class="form-control" required /> 
            </div> 

            <p></p> 
 
                 <div class="col-lg-12 border p-4""> 

                <div class="col-lg-12 border p-4" id="pedidoItems">
                    <!-- Aquí se inyectarán los productos del pedido -->
                </div>

                <hr>

                <div class="form-group d-flex justify-content-between">
                    <span><strong>Subtotal:</strong></span>
                    <span class="text-danger" id="subtotalPedido"></span>
                </div>

                <hr>

                <hr>

                <div class="form-group d-flex justify-content-between">
                    <span><strong>Total:</strong></span>
                    <span class="text-danger" id="totalPedido" style="font-size: 1.5em;"><strong></strong></span>
                </div>

                 </div>

                <hr>

                <div class="col-lg-12 border p-4""> 

                <div class="form-group text-center"> 
                    <p><strong>Tiempo promedio de Servicio a domicilio:</strong></p> 
                    <ul> 
                        <li>Lunes a viernes: 50 minutos a 1 hora</li> 
                        <li>Sábados y Domingos: 1 hora a 1 hora 30 minutos</li> 
                    </ul> 
                    <p><strong>Tiempo promedio para RECOGER EN TIENDA:</strong></p> 
                    <ul> 
                        <li>Lunes a domingo: 40 minutos</li>
                    </ul> 
                </div> 

                    <hr>

                    <p></p>

                </div> 
                <div class="form-group text-center"> 
                    <p>Sus datos personales se utilizarán para procesar su pedido.</p> 
                </div> 

            <hr>
            <p></p>

                <div class="form-group text-center"> 
                    <button type="submit" class="btn btn-danger btn-lg btn-block" style="font-size:1em; padding: 0.5rem 12rem;" onclick="realizarPedido()">REALIZAR PEDIDO</button> 
                </div> 
            </div> 
        </div> 
    </div>
 
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            renderPedido();
        });

        function renderPedido() {
            const pedidoItems = document.getElementById('pedidoItems');
            const productos = JSON.parse(localStorage.getItem('productos')) || [];

            let subtotal = 0;

            pedidoItems.innerHTML = '';
            productos.forEach((producto, index) => {
                const itemHtml = ` 
        <div class="form-group d-flex justify-content-between">
        <span><strong>${producto.nombre}</strong> x ${producto.cantidad}</span> 
        <span>$${(producto.precio * producto.cantidad).toFixed(2)}</span> 
        </div>
        <hr>
        `;
                pedidoItems.insertAdjacentHTML('beforeend', itemHtml);
                subtotal += producto.precio * producto.cantidad;
            });
            document.getElementById('subtotalPedido').innerText = `$${subtotal.toFixed(2)}`;           
            const total = subtotal;
            document.getElementById('totalPedido').innerText = `$${total.toFixed(2)}`;
        }
        // Función para finalizar la compra 

        function realizarPedido() {
            Swal.fire({
                title: 'Tipicos Yeams dice:',
                text: 'Compra realizada con éxito',
                icon: 'success',
                confirmButtonText: 'Aceptar'
            })
            .then((result) => {
                if (result.isConfirmed) {
                    // Vaciar el carrito 
                    localStorage.removeItem('productos');
                    window.location.href = "Default.aspx";
                }
            });
        }

    </script>

</asp:Content>
