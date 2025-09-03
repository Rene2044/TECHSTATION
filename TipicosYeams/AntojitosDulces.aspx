<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="AntojitosDulces.aspx.cs" Inherits="TipicosYeams.AntojitosDulces" %>
<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    Accesorios de Red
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
                <h3>Bienvenido a la sección de Red</h3>
                <p>Aquí puedes explorar nuestros variedad  productos.</p>
            </div>
        </div>

        <div class="row mt-4 mb-5">
            <!-- Tarjeta para Pupusa de Queso -->
            <div class="col-md-4">
                <div class="card">
                    
                    <img src="Resources/router.jpg" class="card-img-top" alt="Pupusa de Queso">
                    <div class="card-body text-center">
                        <h5 class="card-title" style="font-weight: bold;" >Router Tp-Link</h5>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 49.99.</p>
                        <a href="EmpanadasDePlatano.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>
                </div>
            </div>

            <!-- Tarjeta para Pupusa de Frijol con Queso -->
            <div class="col-md-4">
                <div class="card">
                    <img src="Resources/pi.jpg" class="card-img-top" alt="Nuegados">
                    <div class="card-body text-center">
                        <h5 class="card-title" style="font-weight: bold;">Router dual band xiaomi</h5>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 70.00</p>
                        <a href="Nuegados.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>
                </div>
            </div>



             <!-- Tarjeta para Pupusa de Frijol con Queso -->
 <div class="col-md-4">
     <div class="card">
         <img src="Resources/camara.jpg" class="card-img-top" alt="Nuegados">
         <div class="card-body text-center">
             <h5 class="card-title" style="font-weight: bold;">Camara de videovigilancia inalambrica</h5>
             <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
             <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 30.00</p>
             <a href="Nuegados.aspx" class="btn btn-danger">Seleccionar Opción</a>
         </div>
     </div>
 </div>



            <div class="col-md-4">
    <div class="card">
        <img src="Resources/cable.jpg" class="card-img-top" alt="Nuegados">
        <div class="card-body text-center">
            <h5 class="card-title" style="font-weight: bold;">Cable de Ethernet</h5>
            <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
            <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 10.00</p>
            <a href="Nuegados.aspx" class="btn btn-danger">Seleccionar Opción</a>
        </div>
    </div>
</div>


             <!-- Tarjeta para Pupusa de Frijol con Queso -->
 <div class="col-md-4">
     <div class="card">
         <img src="Resources/sol.jpg" class="card-img-top" alt="Nuegados">
         <div class="card-body text-center">
             <h5 class="card-title" style="font-weight: bold;">Panel solar xiaomi serie bw 5w usb-c</h5>
             <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
             <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 40.00</p>
             <a href="Nuegados.aspx" class="btn btn-danger">Seleccionar Opción</a>
         </div>
     </div>
 </div>





             <!-- Tarjeta para Pupusa de Frijol con Queso -->
 <div class="col-md-4">
     <div class="card">
         <img src="Resources/ms.jpg" class="card-img-top" alt="Nuegados">
         <div class="card-body text-center">
             <h5 class="card-title" style="font-weight: bold;">Switch tp-link 24 puertos </h5>
             <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
             <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 50.00</p>
             <a href="Nuegados.aspx" class="btn btn-danger">Seleccionar Opción</a>
         </div>
     </div>
 </div>



        </div>
    </div>
</div>



</asp:Content>
