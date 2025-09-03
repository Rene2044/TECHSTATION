<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="Pupusas.aspx.cs" Inherits="TipicosYeams.Pupusas" %>
<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    Accesorios
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


<div class="container-fluid" style="display: flex;">
    <!-- Columna izquierda para filtros -->
    <div style="color: #000000; padding: 20px; width: 250px;">
        <h2 style="text-align: center; font-size: 24px; font-weight: bold; margin: 0;">Categorías</h2>
        
        <!-- Filtros de Categorías -->
        <ul style="list-style-type: none; padding: 0; margin-top: 20px;">
            <li><a href="Bebidas.aspx" style="color: #000000; text-decoration: none; display: block; padding: 10px;">Zona Movil</a></li>
            <li><a href="AntojitosTipicos.aspx" style="color: #000000; text-decoration: none; display: block; padding: 10px;">Zona Gamer</a></li>
            <li><a href="Pupusas.aspx" style="color: #000000; text-decoration: none; display: block; padding: 10px;">Accesorios</a></li>
            <li><a href="AntojitosDulces.aspx" style="color: #000000; text-decoration: none; display: block; padding: 10px;">Accesorios de Red</a></li>
            <li><a href="Desayunos.aspx" style="color: #000000; text-decoration: none; display: block; padding: 10px;">Home Office</a></li>
            <li><a href="Cenas.aspx" style="color: #000000; text-decoration: none; display: block; padding: 10px;">Computadoras</a></li>
        </ul>
    </div>

    <!-- Contenedor principal para las tarjetas de platillos -->
    <div class="container">
        <div class="row">
            <div class="col-12 text-center mt-5">
                <h3>Bienvenido a la sección de Accesorios</h3>
                <p>Aquí puedes explorar nuestros accesorios disponibles.</p>
            </div>
        </div>

        <div class="row mt-4 mb-5">
            <!-- Tarjeta para Pupusa de Queso -->
      
                        <div class="col-md-4">
                <div class="card">
                    <img src="Resources/88/tipo c.jpg" class="card-img-top" alt="Pupusa de Queso">
                    <div class="card-body text-center">
                        <h5 class="card-title" style="font-weight: bold;" >Cargador tipo usb tipo C</h5>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 25.00</p>
                        <a href="PupusasDeQueso.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>
                </div>
            </div>





               <div class="col-md-4">
       <div class="card">
           <img src="Resources/88/hdmi.jpg" class="card-img-top" alt="Pupusa de Queso">
           <div class="card-body text-center">
               <h5 class="card-title" style="font-weight: bold;" >cable tipo HDMI</h5>
               <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
               <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 7.50</p>
               <a href="PupusasDeQueso.aspx" class="btn btn-danger">Seleccionar Opción</a>
           </div>
       </div>
   </div>



                        <div class="col-md-4">
    <div class="card">
        <img src="Resources/sou.jpg" class="card-img-top" alt="Pupusa de Queso">
        <div class="card-body text-center">
            <h5 class="card-title" style="font-weight: bold;" > Xiaomi Soundbar</h5>
            <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
            <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$  57.00</p>
            <a href="PupusasDeQueso.aspx" class="btn btn-danger">Seleccionar Opción</a>
        </div>
    </div>
</div>



             
                                    <div class="col-md-4">
    <div class="card">
        <img src="Resources/jbl.jpg" class="card-img-top" alt="Pupusa de Queso">
        <div class="card-body text-center">
            <h5 class="card-title" style="font-weight: bold;" > Audífonos True Wireless Jbl Blancos</h5>
            <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
            <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$  99.00</p>
            <a href="PupusasDeQueso.aspx" class="btn btn-danger">Seleccionar Opción</a>
        </div>
    </div>
</div>



                                    <div class="col-md-4">
    <div class="card">
        <img src="Resources/sma.jpg" class="card-img-top" alt="Pupusa de Queso">
        <div class="card-body text-center">
            <h5 class="card-title" style="font-weight: bold;" >Smart Wach</h5>
            <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
            <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$  37.00</p>
            <a href="PupusasDeQueso.aspx" class="btn btn-danger">Seleccionar Opción</a>
        </div>
    </div>
</div>






               <div class="col-md-4">
       <div class="card">
           <img src="Resources/88/jax.jpg" class="card-img-top" alt="Pupusa de Queso">
           <div class="card-body text-center">
               <h5 class="card-title" style="font-weight: bold;" >Adaptador tipo C, a jax de audicular</h5>
               <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
               <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 8.00</p>
               <a href="PupusasDeQueso.aspx" class="btn btn-danger">Seleccionar Opción</a>
           </div>
       </div>
   </div>



            <!-- Tarjeta para Pupusa de Frijol con Queso -->
            <div class="col-md-4">
                <div class="card">
                    <img src="Resources/88/memoria.jpg" class="card-img-top" alt="Pupusa de Frijol con Queso">
                    <div class="card-body text-center">
                        <h5 class="card-title" style="font-weight: bold;">memoria de 64GB</h5>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 6.75</p>
                        <a href="PupusasDeFrijol.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>






</asp:Content>
