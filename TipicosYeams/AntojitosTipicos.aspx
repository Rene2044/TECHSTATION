<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="AntojitosTipicos.aspx.cs" Inherits="TipicosYeams.AntojitosTipicos" %>
<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    Zona Gamer  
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
                <h3>Bienvenido a la sección de Zona Gamer</h3>
                <p>Prepárate para entrar en un universo donde la potencia, la estrategia y la adrenalina se unen. Aquí no solo jugamos: dominamos.</p>
            </div>
        </div>

        <div class="row mt-4 mb-5">
            <!-- Tarjeta para Pupusa de Queso -->
            <div class="col-md-4">
                <div class="card">
                    
                    <img src="AcerNitro5.jpg" class="card-img-top" alt="Acer Nitro 5">
                    <div class="card-body text-center">
                        <h5 class="card-title" style="font-weight: bold;" >Laptop Gaming Acer Nitro 5</h5>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;">Con una arquitectura robusta, gráficos dedicados y una refrigeración optimizada, es ideal tanto para gamers como para profesionales que buscan potencia sin comprometer su presupuesto.</p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$1200.00</p>
                        <a href="YocaFrita.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>
                </div>
            </div>

                        <div class="col-md-4">
                <div class="card">
                    
                    <img src="Resources/88/teclado.jpg" class="card-img-top" alt="Pupusa de Queso">
                    <div class="card-body text-center">
                        <h5 class="card-title" style="font-weight: bold;" >Teclado retro iluninado fondo negro</h5>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 85.00</p>
                        <a href="YocaFrita.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>
                </div>
            </div>



           
       <!-- Tarjeta para Pupusa de Queso -->
       <div class="col-md-4">
           <div class="card">
               
               <img src="Resources/88/t1.jpg" class="card-img-top" alt="Pupusa de Queso">
               <div class="card-body text-center">
                   <h5 class="card-title" style="font-weight: bold;" >Teclado retro iluninado fondo blanco</h5>
                   <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                   <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 85.00</p>
                   <a href="YocaFrita.aspx" class="btn btn-danger">Seleccionar Opción</a>
               </div>
           </div>
       </div>




                     
       <!-- Tarjeta para Pupusa de Queso -->
       <div class="col-md-4">
           <div class="card">
               
               <img src="Resources/88/t2.jpg" class="card-img-top" alt="Pupusa de Queso">
               <div class="card-body text-center">
                   <h5 class="card-title" style="font-weight: bold;" >Teclado balnco y negre inalambrico</h5>
                   <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                   <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 105.00</p>
                   <a href="YocaFrita.aspx" class="btn btn-danger">Seleccionar Opción</a>
               </div>
           </div>
       </div>




       <!-- Tarjeta para Pupusa de Queso -->
       <div class="col-md-4">
           <div class="card">
               
               <img src="Resources/88/po.jpg" class="card-img-top" alt="Pupusa de Queso">
               <div class="card-body text-center">
                   <h5 class="card-title" style="font-weight: bold;" >Mouse gamer LogiTech</h5>
                   <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                   <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 95.00</p>
                   <a href="YocaFrita.aspx" class="btn btn-danger">Seleccionar Opción</a>
               </div>
           </div>
       </div>



                                  
       <!-- Tarjeta para Pupusa de Queso -->
       <div class="col-md-4">
           <div class="card">
               
               <img src="Resources/88/mou2.jpg" class="card-img-top" alt="Pupusa de Queso">
               <div class="card-body text-center">
                   <h5 class="card-title" style="font-weight: bold;" >Mouse gamer Auroza</h5>
                   <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                   <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 70.00</p>
                   <a href="YocaFrita.aspx" class="btn btn-danger">Seleccionar Opción</a>
               </div>
           </div>
       </div>



                                           
       <!-- Tarjeta para Pupusa de Queso -->
       <div class="col-md-4">
           <div class="card">
               
               <img src="Resources/88/au.jpg" class="card-img-top" alt="Pupusa de Queso">
               <div class="card-body text-center">
                   <h5 class="card-title" style="font-weight: bold;" >Audifono gamer Kotion</h5>
                   <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                   <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 58.00</p>
                   <a href="YocaFrita.aspx" class="btn btn-danger">Seleccionar Opción</a>
               </div>
           </div>
       </div>




       <!-- Tarjeta para Pupusa de Queso -->
       <div class="col-md-4">
           <div class="card">
               
               <img src="Resources/88/aa.jpg" class="card-img-top" alt="Pupusa de Queso">
               <div class="card-body text-center">
                   <h5 class="card-title" style="font-weight: bold;" >Audifono gamer Logitech</h5>
                   <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                   <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 165.00</p>
                   <a href="YocaFrita.aspx" class="btn btn-danger">Seleccionar Opción</a>
               </div>
           </div>
       </div>


                                                    
       <!-- Tarjeta para Pupusa de Queso -->
       <div class="col-md-4">
           <div class="card">
               
               <img src="Resources/88/mando.jpg" class="card-img-top" alt="Pupusa de Queso">
               <div class="card-body/ text-center">
                   <h5 class="card-title" style="font-weight: bold;" >Mando Ps5</h5>
                   <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                   <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 85.00</p>
                   <a href="YocaFrita.aspx" class="btn btn-danger">Seleccionar Opción</a>
               </div>
           </div>
       </div>
            
            



            <!-- Tarjeta para Pupusa de Frijol con Queso -->
            <div class="col-md-4">
                <div class="card">
                    
                    <img src="Resources/88/mm.jpg" class="card-img-top" alt="Pupusa de Frijol con Queso">
                    <div class="card-body text-center">
                        <h5  class="card-title" style="font-weight: bold;">Mando Xbox </p>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 90.00</p>
                        <a href="EloteLoco.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>



</asp:Content>
