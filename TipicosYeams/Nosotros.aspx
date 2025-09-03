<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="Nosotros.aspx.cs" Inherits="TipicosYeams.Nosotros" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Title" runat="server">
    Nosotros
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
<style>
    .nosotros-section {
        max-width: 1200px;
        margin: auto;
        padding: 40px 20px;
    }
    .nosotros-header {
        text-align: center;
        margin-bottom: 50px;
    }
    .nosotros-header h1 {
        font-size: 3em;
        color: #e63946;
        margin-bottom: 10px;
        letter-spacing: 1px;
        font-weight: 800;
        text-shadow: 0 2px 12px #ffb3b3;
    }
    .nosotros-header p {
        font-size: 1.3em;
        color: #666;
        margin-bottom: 0;
    }
    .info-block-glass {
        display: flex;
        align-items: center;
        margin-bottom: 50px;
        gap: 30px;
        flex-wrap: wrap;
        background: rgba(255,255,255,0.7);
        backdrop-filter: blur(8px) saturate(1.2);
        border-radius: 2rem;
        box-shadow: 0 4px 32px rgba(230,57,70,0.10);
        padding: 32px 24px;
        position: relative;
        overflow: hidden;
        animation: fadeInUp 1s both;
    }
    .info-block-glass.reverse {
        flex-direction: row-reverse;
    }
    .info-text {
        flex: 1;
        min-width: 260px;
    }
    .info-text h2 {
        font-size: 2em;
        color: #e63946;
        margin-bottom: 15px;
        font-weight: 700;
        display: flex;
        align-items: center;
        gap: 0.7rem;
    }
    .info-text p {
        font-size: 1.13em;
        line-height: 1.7;
        color: #444;
    }
    .info-image {
        flex: 1;
        min-width: 260px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .info-img-real {
        width: 100%;
        max-width: 350px;
        aspect-ratio: 1/1;
        object-fit: cover;
        border-radius: 1.5rem;
        box-shadow: 0 4px 24px rgba(230,57,70,0.13);
        border: 4px solid #fff;
        transition: transform 0.3s;
        background: #f8f9fa;
    }
    .info-block-glass:hover .info-img-real {
        transform: scale(1.04) rotate(-2deg);
    }
    .valores-container {
        display: flex;
        flex-wrap: wrap;
        align-items: flex-start;
        justify-content: center;
        gap: 40px;
        background: rgba(255,255,255,0.7);
        backdrop-filter: blur(8px) saturate(1.2);
        border-radius: 2rem;
        box-shadow: 0 4px 32px rgba(230,57,70,0.10);
        padding: 32px 24px;
        margin-bottom: 40px;
        animation: fadeInUp 1.2s both;
    }
    .valores-text {
        flex: 1;
        min-width: 250px;
    }
    .valores-list {
        flex: 1;
        min-width: 250px;
    }
    .valores-list ul {
        list-style: none;
        padding: 0;
    }
    .valores-list li {
        font-size: 1.13em;
        margin-bottom: 16px;
        display: flex;
        align-items: center;
        gap: 0.7rem;
        color: #444;
        font-weight: 500;
        transition: color 0.2s;
    }
    .valores-list li i {
        color: #e63946;
        font-size: 1.3em;
        min-width: 1.5em;
    }
    .valores-list li:hover {
        color: #e63946;
    }
    /* Animaciones */
    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(40px); }
        to { opacity: 1; transform: translateY(0); }
    }
    /* Testimonios/Equipo */
    .equipo-section {
        background: rgba(255,255,255,0.7);
        backdrop-filter: blur(8px) saturate(1.2);
        border-radius: 2rem;
        box-shadow: 0 4px 32px rgba(230,57,70,0.10);
        padding: 32px 24px;
        margin-bottom: 40px;
        animation: fadeInUp 1.4s both;
    }
    .equipo-title {
        color: #e63946;
        font-weight: 700;
        margin-bottom: 24px;
        text-align: center;
        font-size: 1.7em;
    }
    .equipo-list {
        display: flex;
        flex-wrap: wrap;
        gap: 32px;
        justify-content: center;
    }
    .equipo-card {
        background: #fff;
        border-radius: 1.5rem;
        box-shadow: 0 2px 12px rgba(230,57,70,0.10);
        padding: 18px 16px 12px 16px;
        text-align: center;
        width: 180px;
        animation: fadeInUp 1.6s both;
    }
    .equipo-img {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 50%;
        margin-bottom: 10px;
        border: 3px solid #e63946;
    }
    .equipo-nombre {
        font-weight: 700;
        color: #e63946;
        margin-bottom: 2px;
    }
    .equipo-rol {
        font-size: 0.98em;
        color: #666;
        margin-bottom: 0;
    }
    /* Botón de acción */
    .btn-accion {
        display: inline-block;
        margin: 0 auto;
        margin-top: 32px;
        padding: 1rem 2.5rem;
        background: linear-gradient(90deg, #e63946 60%, #ffb3b3 100%);
        color: #fff;
        font-weight: 700;
        font-size: 1.2em;
        border: none;
        border-radius: 2rem;
        box-shadow: 0 2px 12px rgba(230,57,70,0.10);
        transition: background 0.2s, color 0.2s, transform 0.2s;
        text-decoration: none;
    }
    .btn-accion:hover {
        background: linear-gradient(90deg, #b71c1c 60%, #e57373 100%);
        color: #fff;
        transform: scale(1.04);
        text-decoration: none;
    }
    @media screen and (max-width: 900px) {
        .info-block-glass, .valores-container, .equipo-section {
            flex-direction: column !important;
            padding: 18px 8px;
        }
        .info-img-real {
            max-width: 100%;
            min-width: 180px;
        }
    }
</style>

<div class="nosotros-section">
    <div class="nosotros-header">
        <h1><i class="fas fa-users"></i> Sobre Nosotros</h1>
        <p>Conoce más sobre TECHSTATION.</p>
    </div>

    <div class="info-block-glass animate-fadein">
        <div class="info-text">
            <h2><i class="fas fa-history"></i> Nuestra Historia</h2>
            <p>
                TECHSTATION nació como respuesta a la creciente necesidad de soluciones confiables en el mundo de los accesorios de computación. Desde nuestros inicios, hemos apostado por la integración entre funcionalidad, diseño y tecnología, ofreciendo productos que optimizan el rendimiento de equipos personales y empresariales.
Nuestra trayectoria se ha forjado acompañando a emprendedores, estudiantes y profesionales en sus proyectos digitales, brindando herramientas que facilitan la conectividad, la productividad y la experiencia de usuario. Cada cable, adaptador, periférico o componente que ofrecemos está pensado para sumar valor y eficiencia

            </p>
        </div>
        <div class="info-image">
           
            <img src="Logo.jpeg" class="info-img-real" alt="Fachada Tipicos Yeams">
        </div>
    </div>

    <div class="info-block-glass reverse animate-fadein">
        <div class="info-text">
            <h2><i class="fas fa-bullseye"></i> Misión</h2>
            <p>
                En TECHSTATION, nuestra misión es proporcionar accesorios tecnológicos de alta calidad, accesibles y adaptados a las necesidades reales del mercado.
Nos comprometemos con la innovación constante, la atención personalizada y la mejora continua, buscando que cada cliente encuentre en nosotros un aliado confiable para potenciar su entorno digital.
Promovemos el desarrollo tecnológico local, apoyando la transformación digital de negocios, instituciones educativas y hogares, con soluciones que combinan rendimiento, durabilidad y estética

            </p>
        </div>
        
            <img src="Vision.jpg" class="info-img-real" alt="Pupusas Tipicos Yeams">
        </div>
    </div>

    <div class="info-block-glass animate-fadein">
        <div class="info-text">
            <h2><i class="fas fa-eye"></i> Visión</h2>
            <p>
                Ser la tienda de computación referente en innovación, servicio y confianza en la región, destacando por nuestra capacidad de adaptación, soporte técnico y compromiso con el crecimiento tecnológico de nuestros usuarios.
            </p>
        </div>
        <div class="info-image">
            <img src="Vision1.jpg" class="info-img-real" alt="Clientes Tipicos Yeams">
        </div>
    </div>

    <div class="valores-container animate-fadein">
        <div class="valores-text">
            <h2><span style="color: red;"><i class="fas fa-gem"></i>Valores</h2>
            <p>
                En TECHSTATION nos guiamos por principios que reflejan nuestra identidad y compromiso con cada cliente.
            </p>
        </div>
        <div class="valores-list">
            <ul>
                <li><i class="fas fa-hand-holding-heart"></i> Honestidad</li>
                <li><i class="fas fa-seedling"></i> Compromiso</li>
                <li><i class="fas fa-users"></i> Innovacion</li>
                <li><i class="fas fa-star"></i> Empatia</li>
                <li><i class="fas fa-lightbulb"></i> Responsabilidad</li>
            </ul>
        </div>
    </div>

    <div class="equipo-section animate-fadein">
        <div class="equipo-title"><i class="fas fa-user-friends"></i> Nuestro Equipo</div>
        <div class="equipo-list">
            <div class="equipo-card">
              
                <img src="\resources\Foto-Felipe.jpeg" class="equipo-img" alt="Chef principal">
                <div class="equipo-nombre">René Orellana</div>
                <div class="equipo-rol">Chef Principal</div>
            </div>
            <div class="equipo-card">
    <img src="\resources\Foto-Edgar.jpeg" class="equipo-img" alt="Chef principal">
    <div class="equipo-nombre">Luis Angel</div>
    <div class="equipo-rol">Chef</div>
</div>
            <div class="equipo-card">
                <img src="\resources\Foto-Edgar.jpeg" class="equipo-img" alt="Gerente">
                <div class="equipo-nombre">Jasson Ramos</div>
                <div class="equipo-rol">Gerente</div>
            </div>
        </div>
    </div>

    <div class="text-center">
        <a href="Default.aspx" class="btn-accion"><i class=""></i> Conoce nuestro Catalogo</a>
    </div>
</div>
</asp:Content>


