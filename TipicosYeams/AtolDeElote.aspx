<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="AtolDeElote.aspx.cs" Inherits="TipicosYeams.AtolDeElote" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Title" runat="server">
    Samsung Note10+
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="container mt-5">
    <div class="row mt-3 mb-5">
        <!-- Imagen del producto -->
        <div class="col-md-6">
            <img src="Note10.jpg" alt="Samsung Note10+" style="width: 100%; height: auto; border-radius: 8px;">
        </div>

        <!-- Detalles del producto -->
        <div class="col-md-6">
            <h2 class="fw-bold">Samsleejdhfkjwghjkdfqjwkdjkjqwkhdjkwq+</h2>
            <p class="text-danger fs-4 fw-bold">$399.00</p>

            <p class="text-muted">
                <strong>Descripción:</strong> El Galaxy Note 10+ sigue siendo un referente en productividad móvil. Su pantalla Dynamic AMOLED ofrece una experiencia visual envolvente, mientras que el S Pen transforma tareas cotidianas en procesos creativos y eficientes.
            </p>

            <!-- Selector de cantidad -->
            <div class="form-group mt-3">
                <label for="cantidad" class="fw-bold">Cantidad</label>
                <div class="d-flex align-items-center">
                    <button class="btn btn-outline-secondary" onclick="cambiarCantidad(-1)" aria-label="Disminuir cantidad">-</button>
                    <input type="number" id="cantidad" value="1" min="1" class="form-control text-center mx-2" style="width: 60px; font-size: 1.25rem;">
                    <button class="btn btn-outline-secondary" onclick="cambiarCantidad(1)" aria-label="Aumentar cantidad">+</button>
                </div>
            </div>

           <!-- Comentarios de personalización -->
<div class="form-group mt-4">
  <label for="comentarioPersonalizado" class="fw-bold">
    Comentarios sobre tu pedido
  </label>
  <textarea id="comentarioPersonalizado" class="form-control" rows="2"
    placeholder="Ej: añadir cargador de 45w..."
    style="resize: none; font-size: 0.95rem; border: 1px solid #ccc; border-radius: 6px;"></textarea>
  <small class="text-muted">Agrega algun accesorio extra.</small>
</div>



            <!-- Botón para añadir al carrito -->
            <button type="button" class="btn btn-danger mt-4 w-100 fs-5" onclick="addToCart()">Añadir al carrito</button>

            <!-- Modal de confirmación -->
            <div id="modal" class="modal-confirmacion">
                <p class="fw-bold fs-5">Producto añadido al carrito</p>
                <button class="btn btn-primary" onclick="closeModal()">Aceptar</button>
            </div>
            <div id="modal-overlay" class="modal-overlay"></div>

            <!-- Información adicional -->
            <p class="mt-3 text-muted small">
                <strong>Categoría:</strong> Teléfono Movil<br>
                <strong>Empresa:</strong> TECHSTATION
            </p>
        </div>
    </div>
</div>

<style>
    .modal-confirmacion {
        display: none;
        position: fixed;
        top: 50%; left: 50%;
        transform: translate(-50%, -50%);
        background: white;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        z-index: 1000;
        text-align: center;
    }

    .modal-overlay {
        display: none;
        position: fixed;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background: rgba(0,0,0,0.5);
        z-index: 999;
    }
</style>

<script>
    function cambiarCantidad(valor) {
        const input = document.getElementById('cantidad');
        let cantidad = parseInt(input.value);
        cantidad = isNaN(cantidad) ? 1 : cantidad;
        cantidad = Math.max(1, cantidad + valor);
        input.value = cantidad;
    }

    function addToCart() {
        const cantidad = parseInt(document.getElementById('cantidad').value);
        const producto = "Samsung Galaxy Note10+";
        const precio = 399.00;
        const productos = JSON.parse(localStorage.getItem('productos')) || [];

        let existente = productos.find(p => p.nombre === producto);
        if (existente) {
            existente.cantidad += cantidad;
        } else {
            productos.push({
                id: productos.length + 1,
                nombre: producto,
                imagen: 'Resources/88/111.jpg',
                precio: precio,
                cantidad: cantidad
            });
        }

        localStorage.setItem('productos', JSON.stringify(productos));
        showModal();
    }

    function showModal() {
        document.getElementById('modal').style.display = 'block';
        document.getElementById('modal-overlay').style.display = 'block';
    }

    function closeModal() {
        document.getElementById('modal').style.display = 'none';
        document.getElementById('modal-overlay').style.display = 'none';
        window.location.href = "Carrito.aspx";
    }
</script>

</asp:Content>
