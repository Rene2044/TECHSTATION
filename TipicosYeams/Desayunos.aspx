<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="Desayunos.aspx.cs" Inherits="TipicosYeams.Desayunos" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Title" runat="server">
    Home Office
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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
                <h3>Bienvenido a la sección de Home Office</h3>
                <p>Aquí puedes explorar nuestra variedad articulos.</p>
            </div>
        </div>

        <div class="row mt-4 mb-5">
            <!-- Tarjeta para Pupusa de Queso -->
                    <div class="col-md-4">
                <div class="card">
                    <img src="Resources/88/impresora.jpg" class="card-img-top" alt="Pupusa de Queso">
                    <div class="card-body text-center">
                        <h5 class="card-title" style="font-weight: bold;" >Impresora Marca Cannon</h5>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 175.00</p>
                        <a href="DesayunoTipico.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>
                </div>
            </div>


                 <div class="col-md-4">
         <div class="card">
             <img src="Resources/88/yyy.jpg" class="card-img-top" alt="Pupusa de Queso">
             <div class="card-body text-center">
                 <h5 class="card-title" style="font-weight: bold;" >Impresora Marca Epson</h5>
                 <p class="card-text" style="color: gray; font-size: 0.875rem;"></p> 
                 <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 775.00</p>
                 <a href="DesayunoTipico.aspx" class="btn btn-danger">Seleccionar Opción</a>
             </div>
         </div>
     </div>

                 <div class="col-md-4">
         <div class="card">
             <img src="Resources/88/10.jpg" class="card-img-top" alt="Pupusa de Queso">
             <div class="card-body text-center">
                 <h5 class="card-title" style="font-weight: bold;" >Impresora Marca Hp</h5>
                 <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                 <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 475.00</p>
                 <a href="DesayunoTipico.aspx" class="btn btn-danger">Seleccionar Opción</a>
             </div>
         </div>
     </div>



            
            <div class="col-md-4">
                <div class="card">
                    <img src="Resources/88/impresora termica.jpg" class="card-img-top" alt="Pupusa de Frijol con Queso">
                    <div class="card-body text-center">
                        <h5 class="card-title" style="font-weight: bold;">Impresora Termica Marca Epson</h5>
                        <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
                        <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 45.00</p>
                        <a href="TamalesDeElote.aspx" class="btn btn-danger">Seleccionar Opción</a>
                    </div>
                </div>
            </div>



                        <div class="col-md-4">
    <div class="card">
        <img src="Resources/tintas.jpg" class="card-img-top" alt="Pupusa de Queso">
        <div class="card-body text-center">
            <h5 class="card-title" style="font-weight: bold;" >tintas Marca Hp</h5>
            <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
            <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 35.00</p>
            <a href="DesayunoTipico.aspx" class="btn btn-danger">Seleccionar Opción</a>
        </div>
    </div>
</div>




                                    <div class="col-md-4">
    <div class="card">
        <img src="Resources/life.jpg" class="card-img-top" alt="Pupusa de Queso">
        <div class="card-body text-center">
            <h5 class="card-title" style="font-weight: bold;" >Licencia de microsoft windows 11 home </h5>
            <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
            <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 165.00</p>
            <a href="DesayunoTipico.aspx" class="btn btn-danger">Seleccionar Opción</a>
        </div>
    </div>
</div>


                                                <div class="col-md-4">
    <div class="card">
        <img src="Resources/55.jpg" class="card-img-top" alt="Pupusa de Queso">
        <div class="card-body text-center">
            <h5 class="card-title" style="font-weight: bold;" >Licencia de microsoft profecionall plus </h5>
            <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
            <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 250.00</p>
            <a href="DesayunoTipico.aspx" class="btn btn-danger">Seleccionar Opción</a>
        </div>
    </div>
</div>



                                  <div class="col-md-4">
  <div class="card">
      <img src="Resources/ta.jpg" class="card-img-top" alt="Pupusa de Queso">
      <div class="card-body text-center">
          <h5 class="card-title" style="font-weight: bold;" >Licencia Office</h5>
          <p class="card-text" style="color: gray; font-size: 0.875rem;"></p>
          <p class="card-text" style="color: red; font-size: 1.25rem; font-weight: bold;">$ 35.00</p>
          <a href="DesayunoTipico.aspx" class="btn btn-danger">Seleccionar Opción</a>
      </div>
  </div>







        </div>
    </div>
</div>
</asp:Content>
