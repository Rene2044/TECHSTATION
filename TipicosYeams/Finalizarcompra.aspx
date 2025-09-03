<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="Finalizarcompra.aspx.cs" Inherits="TipicosYeams.Finalizarcompra" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Title" runat="server">
    Finalizar Compra
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container mt-5">
        <div class="row">

            <!-- DETALLES DE FACTURACIÓN -->
            <div class="col-md-6">
                <div class="card border p-4 shadow-sm">
                    <h2 class="text-center mb-4">Detalles de Facturación</h2>

                    <div class="text-center mb-3">
                        <img src="resources/logoTramparente.png" width="250" alt="Logo" />
                    </div>

                    <div class="form-group mb-3">
                        <label for="nombre">Nombre *</label>
                        <asp:TextBox ID="txtNombre" CssClass="form-control" runat="server" />
                    </div>

                    <div class="form-group mb-3">
                        <label for="telefono">Teléfono *</label>
                        <asp:TextBox ID="txtTelefono" CssClass="form-control" runat="server" />
                    </div>

                    <div class="form-group mb-3">
                        <label for="direccion">Dirección de la calle *</label>
                        <asp:TextBox ID="txtDireccion" CssClass="form-control" runat="server" />
                    </div>

                    <div class="form-group mb-3">
                        <label for="referencia">Referencia *</label>
                        <asp:TextBox ID="txtReferencia" CssClass="form-control" runat="server" />
                    </div>

                    <div class="form-group mb-3">
                        <label for="email">Correo electrónico *</label>
                        <asp:TextBox ID="txtEmail" CssClass="form-control" runat="server" />
                    </div>

                    <hr />

                    <!-- NUEVO APARTADO: PAGO CONTRAENTREGA -->
                    <div class="form-group mb-3">
                        <h5>Pago contraentrega</h5>
                        <p>¿Con cuánto efectivo pagará?</p>
                        <asp:TextBox ID="txtMontoPago" CssClass="form-control" Placeholder="Ej. $20.00" runat="server" />
                        <small class="text-muted">Esto ayuda al repartidor a llevar el cambio exacto.</small>
                    </div>
                </div>
            </div>

            <!-- DETALLES DEL PEDIDO -->
            <div class="col-md-6">
                <div class="card border p-4 shadow-sm">
                    <h2 class="text-center mb-4">Tu Pedido</h2>

                    <div id="pedidoItems"></div>
                    <hr />

                    <div class="form-group d-flex justify-content-between">
                        <span><strong>Subtotal:</strong></span>
                        <span class="text-danger" id="subtotalPedido"></span>
                    </div>

                    <div class="form-group d-flex justify-content-between">
                        <span><strong>Envío:</strong></span>
                        <span class="text-danger" id="envioPedido">Precio fijo: $1.50</span>
                    </div>

                    <div class="form-group d-flex justify-content-between">
                        <span><strong>Total:</strong></span>
                        <span class="text-danger" id="totalPedido" style="font-size: 1.5em;"><strong></strong></span>
                    </div>
                </div>

                <!-- TIEMPOS DE ENTREGA -->
                <div class="card border p-4 shadow-sm mt-3">
                    <h5>Tiempo estimado de entrega:</h5>
                    <ul>
                        <li><strong>Lunes a viernes:</strong> 50 minutos a 1 hora</li>
                        <li><strong>Sábados y domingos:</strong> 1 hora a 1 hora 30 minutos</li>
                    </ul>
                    <h5>Tiempo para recoger en tienda:</h5>
                    <ul>
                        <li><strong>Lunes a domingo:</strong> 40 minutos</li>
                    </ul>
                    <p class="text-muted">*Sus datos personales se utilizarán para procesar su pedido.</p>
                </div>

                <!-- BOTÓN DE PEDIDO -->
                <div class="text-center mt-4">
                    <asp:Button ID="btnRealizarPedido" CssClass="btn btn-danger btn-lg" runat="server"
                     Text="REALIZAR EL PEDIDO"
                     OnClick="btnRealizarPedido_Click" />

                </div>
            </div>
        </div>
    </div>

    <!-- JS: Cargar Pedido -->
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            renderPedido();
        });

        function renderPedido() {
            const pedidoItems = document.getElementById('pedidoItems');
            const productos = JSON.parse(localStorage.getItem('productos')) || [];
            let subtotal = 0;

            pedidoItems.innerHTML = '';
            productos.forEach((producto) => {
                const itemHtml = `
                    <div class="form-group d-flex justify-content-between">
                        <span><strong>${producto.nombre}</strong> x ${producto.cantidad}</span>
                        <span>$${(producto.precio * producto.cantidad).toFixed(2)}</span>
                    </div>
                    <hr>`;
                pedidoItems.insertAdjacentHTML('beforeend', itemHtml);
                subtotal += producto.precio * producto.cantidad;
            });

            document.getElementById('subtotalPedido').innerText = `$${subtotal.toFixed(2)}`;
            const envio = parseFloat(document.getElementById('envioPedido').innerText.replace('Precio fijo: $', ''));
            const total = subtotal + envio;
            document.getElementById('totalPedido').innerText = `$${total.toFixed(2)}`;
        }
    </script>
</asp:Content>
