<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="Bebidas.aspx.cs" Inherits="TipicosYeams.Bebidas" %>
<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    Zona Movil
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
                <h3>Bienvenido a la zona movil</h3>
                <p>Aquí puedes explorar nuestros seccion de moviles y tablets.</p>
            </div>
        </div>

        <div class="row mt-4 mb-5">
            <!-- Tarjeta para Pupusa de Queso -->
            <div class="col-md-4">
                <div class="card">
                    <img src="Resources/111.jpg" class="card-img-top" alt="Pupusa de Queso">
                    <div class="card-body text-center">
                        <h5 class="card-title" style="font-weight: bold;" >Samsung Note 10+</h5>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$799.00</p>
                        <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>

                </div>
            </div>



             

                        <div class="col-md-4">
                <div class="card">
                    <img src="Resources/re.jpg" class="card-img-top" alt="Pupusa de Queso">
                    <div class="card-body text-center">
                        <h5 class="card-title" style="font-weight: bold;" >Xiaomi Redmi Note 14 pro+</h5>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 499.00</p>
                        <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>
                </div>
            </div>


     <!-- Tarjeta para Pupusa de Queso -->
     <div class="col-md-4">
         <div class="card">
             <img src="Resources/88/w.jpg" class="card-img-top" alt="Pupusa de Queso">
             <div class="card-body text-center">
                 <h5 class="card-title" style="font-weight: bold;" >Samsung Galaxy Note 10</h5>
                 <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
                 <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 500.00</p>
                 <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
             </div>
         </div>
     </div>




     <!-- Tarjeta para Pupusa de Queso -->
     <div class="col-md-4">
         <div class="card">
             <img src="Resources/j.jpg" class="card-img-top" alt="Pupusa de Queso">
             <div class="card-body text-center">
                 <h5 class="card-title" style="font-weight: bold;" >Samsung Galexy S24 Ultra</h5>
                 <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
                 <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 1.500.00</p>
                 <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
             </div>
         </div>
     </div>


     <!-- Tarjeta para Pupusa de Queso -->
     <div class="col-md-4">
         <div class="card">
             <img src="Resources/88/s8.jpg" class="card-img-top" alt="Pupusa de Queso">
             <div class="card-body text-center">
                 <h5 class="card-title" style="font-weight: bold;" >Samsung Galaxy S8 plus </h5>
                 <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
                 <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 250.00</p>
                 <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
             </div>
         </div>
     </div>


     <!-- Tarjeta para Pupusa de Queso -->
     <div class="col-md-4">
         <div class="card">
             <img src="Resources/88/iphone.jpg" class="card-img-top" alt="Pupusa de Queso">
             <div class="card-body text-center">
                 <h5 class="card-title" style="font-weight: bold;" >Iphone 16 pro max</h5>
                 <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
                 <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 1.499.00</p>
                 <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
             </div>
         </div>
     </div>




     <!-- Tarjeta para Pupusa de Queso -->
     <div class="col-md-4">
         <div class="card">
             <img src="Resources/88/s5.jpg" class="card-img-top" alt="Pupusa de Queso">
             <div class="card-body text-center">
                 <h5 class="card-title" style="font-weight: bold;" >iphone 5s</h5>
                 <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
                 <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 30.00</p>
                 <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
             </div>
         </div>
     </div>



     <!-- Tarjeta para Pupusa de Queso -->
     <div class="col-md-4">
         <div class="card">
             <img src="Resources/88/11.jpg" class="card-img-top" alt="Pupusa de Queso">
             <div class="card-body text-center">
                 <h5 class="card-title" style="font-weight: bold;" >Ipad air 11 chip M3</h5>
                 <p class="card-text" style="color: gray; font-size: 0.875rem;">..</p>
                 <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 769.00</p>
                 <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
             </div>
         </div>
     </div>





                                         
     <!-- Tarjeta para Pupusa de Queso -->
     <div class="col-md-4">
         <div class="card">
             <img src="Resources/88/m.jpg" class="card-img-top" alt="Pupusa de Queso">
             <div class="card-body text-center">
                 <h5 class="card-title" style="font-weight: bold;" >Ipad 11 chip A16</h5>
                 <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
                 <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 449.00</p>
                 <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
             </div>
         </div>
     </div>



                                            
     <!-- Tarjeta para Pupusa de Queso -->
    <div class="col-md-4">
    
         <div class="card">
             <img src="Resources/88/0.jpg" class="card-img-top" alt="Pupusa de Queso">
             <div class="card-body text-center">
                 <h5 class="card-title" style="font-weight: bold;" >Ipad pro 13 chip M4</h5>
                 <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
                 <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 1.669.00</p>
                 <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
             </div>
         </div>
     </div>


   <!-- Tarjeta para Pupusa de Queso -->
   <div class="col-md-4">
       <div class="card">
           <img src="Resources/88/tab10.jpg" class="card-img-top" alt="Pupusa de Queso">
           <div class="card-body text-center">
               <h5 class="card-title" style="font-weight: bold;" >Galaxy tab S10 Ultra</h5>
               <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
               <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 1.209.00</p>
               <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
           </div>
       </div>
   </div>


                                                                                                
   <!-- Tarjeta para Pupusa de Queso -->
   <div class="col-md-4">
       <div class="card">
           <img src="Resources/88/litee.jpg" class="card-img-top" alt="Pupusa de Queso">
           <div class="card-body text-center">
               <h5 class="card-title" style="font-weight: bold;" >Galaxy tab S6 Lite</h5>
               <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
               <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 259.00</p>
               <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
           </div>
       </div>
   </div>


      
   <!-- Tarjeta para Pupusa de Queso -->
   <div class="col-md-4">
       <div class="card">
           <img src="Resources/88/a9.jpg" class="card-img-top" alt="Pupusa de Queso">
           <div class="card-body text-center">
               <h5 class="card-title" style="font-weight: bold;" >Galaxy tab A9</h5>
               <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
               <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 169.00</p>
               <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
           </div>
       </div>
   </div>



<!-- Tarjeta para Pupusa de Queso -->
<div class="col-md-4">
    <div class="card">
        <img src="Resources/88/pad2.jpg" class="card-img-top" alt="Pupusa de Queso">
        <div class="card-body text-center">
            <h5 class="card-title" style="font-weight: bold;" >Xiaomi Pad 2</h5>
            <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
            <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 199.00</p>
            <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
        </div>
    </div>
</div>



   <div class="col-md-4">                                                                                                                         
    <div class="card">
        <img src="Resources/88/7pro.jpg" class="card-img-top" alt="Pupusa de Queso">
        <div class="card-body text-center">
            <h5 class="card-title" style="font-weight: bold;" >Xiaomi Pad 7 pro</h5>
            <p class="card-text" style="color: gray; font-size: 0.875rem;">...</p>
            <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 549.00</p>
            <a href="HorchataDeMorro.aspx" class="btn btn-danger">Seleccionar Opción</a>
        </div>
    </div>
</div>





       
        </div>
    </div>



</asp:Content>
