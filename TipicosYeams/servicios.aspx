<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="servicios.aspx.cs" Inherits="TipicosYeams.servicios" %>
<asp:Content ID="Content1" ContentPlaceHolderID="Title" runat="server">
    Servicios
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
<style>
    body {
        background: #f8f9fa;
    }
    .servicios-header-glass {
        max-width: 900px;
        margin: 0 auto 2.5rem auto;
        text-align: center;
        padding: 2.5rem 1rem 2rem 1rem;
        background: linear-gradient(120deg, #fff 60%, #ffeaea 100%);
        border-radius: 2rem;
        box-shadow: 0 4px 32px rgba(230,57,70,0.08);
        position: relative;
        animation: fadeInUp 1s both;
    }
    .servicios-header-glass h2 {
        font-size: 2.5rem;
        color: #e63946;
        font-weight: 900;
        margin-bottom: 0.7rem;
        letter-spacing: 1px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 0.7rem;
        text-shadow: 0 2px 12px #ffb3b3;
    }
    .servicios-header-glass p {
        font-size: 1.2rem;
        color: #444;
        margin-bottom: 0.5rem;
    }
    .servicios-header-glass .header-line {
        width: 80px;
        height: 5px;
        background: linear-gradient(90deg, #e63946 60%, #ffb3b3 100%);
        border-radius: 2px;
        margin: 1.2rem auto 0 auto;
        animation: fadeInUp 1.2s both;
    }
    .servicios-section-glass {
        max-width: 1100px;
        margin: 0 auto;
        padding: 0 10px 40px 10px;
    }
    .servicios-grid {
        display: flex;
        flex-wrap: wrap;
        gap: 2.5rem;
        justify-content: center;
        margin-bottom: 2.5rem;
    }
    .servicio-card-glass {
        background: rgba(255,255,255,0.7);
        backdrop-filter: blur(8px) saturate(1.2);
        border-radius: 2rem;
        box-shadow: 0 4px 32px rgba(230,57,70,0.10);
        padding: 2.2rem 1.5rem 1.5rem 1.5rem;
        min-width: 270px;
        max-width: 340px;
        flex: 1 1 300px;
        text-align: center;
        transition: transform 0.25s, box-shadow 0.25s;
        animation: fadeInUp 1.1s both;
        position: relative;
        overflow: hidden;
    }
    .servicio-card-glass:hover {
        transform: translateY(-10px) scale(1.04);
        box-shadow: 0 8px 32px rgba(230,57,70,0.18);
    }
    .servicio-icon-glass {
        width: 80px;
        height: 80px;
        background: linear-gradient(135deg, #e63946 60%, #ffb3b3 100%);
        color: #fff;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 2.7rem;
        margin: 0 auto 18px auto;
        box-shadow: 0 2px 12px rgba(230,57,70,0.10);
        transition: background 0.2s, transform 0.2s;
        animation: bounce 1.5s infinite alternate;
    }
    .servicio-card-glass:hover .servicio-icon-glass {
        background: linear-gradient(135deg, #b71c1c 60%, #e57373 100%);
        transform: scale(1.12) rotate(-8deg);
    }
    .servicio-title {
        font-size: 1.35rem;
        font-weight: bold;
        color: #e63946;
        margin-bottom: 0.5rem;
    }
    .servicio-desc {
        color: #555;
        font-size: 1.08rem;
        margin-top: 10px;
    }
    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(40px); }
        to { opacity: 1; transform: translateY(0); }
    }
    @keyframes bounce {
        0% { transform: translateY(0); }
        100% { transform: translateY(-10px); }
    }
    /* Por qué elegirnos */
    .porque-section {
        background: rgba(255,255,255,0.7);
        backdrop-filter: blur(8px) saturate(1.2);
        border-radius: 2rem;
        box-shadow: 0 4px 32px rgba(230,57,70,0.10);
        padding: 2rem 1.5rem;
        margin-bottom: 2.5rem;
        max-width: 900px;
        margin-left: auto;
        margin-right: auto;
        animation: fadeInUp 1.2s both;
    }
    .porque-title {
        color: #e63946;
        font-weight: 800;
        font-size: 1.3rem;
        margin-bottom: 1rem;
        text-align: center;
    }
    .porque-list {
        display: flex;
        flex-wrap: wrap;
        gap: 1.5rem;
        justify-content: center;
        margin: 0;
        padding: 0;
        list-style: none;
    }
    .porque-list li {
        display: flex;
        align-items: center;
        gap: 0.7rem;
        font-size: 1.08rem;
        color: #444;
        background: #fff;
        border-radius: 1.2rem;
        padding: 0.7rem 1.2rem;
        box-shadow: 0 2px 8px rgba(230,57,70,0.07);
        font-weight: 500;
        transition: background 0.2s, color 0.2s;
    }
    .porque-list li i {
        color: #e63946;
        font-size: 1.3em;
        min-width: 1.5em;
    }
    .porque-list li:hover {
        color: #e63946;
        background: #ffeaea;
    }
    /* Botón de acción */
    .btn-servicio-accion {
        display: block;
        margin: 2.5rem auto 0 auto;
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
    .btn-servicio-accion:hover {
        background: linear-gradient(90deg, #b71c1c 60%, #e57373 100%);
        color: #fff;
        transform: scale(1.04);
        text-decoration: none;
    }
    @media (max-width: 900px) {
        .servicios-grid {
            flex-direction: column;
            gap: 1.5rem;
        }
        .servicio-card-glass {
            min-width: 220px;
            max-width: 100%;
        }
    }
</style>

<div class="servicios-header-glass">
    <h2><i class="fas fa-desktop"></i> Nuestros Servicios</h2>
    <p>¡Descubre cómo podemos hacer tu experiencia más Innovadora y Digital!</p>
    <div class="header-line"></div>
</div>

<div class="servicios-section-glass">
    <div class="servicios-grid">
        <!-- Servicio 1 -->
        <div class="servicio-card-glass animate-fadein">
            <div class="servicio-icon-glass"><i class="fas fa-truck"></i></div>
            <div class="servicio-title">Entrega a domicilio</div>
            <div class="servicio-desc">
                ¿No puedes visitarnos? ¡Nosotros llegamos hasta tu puerta! Rápido, seguro.
            </div>
        </div>
        <!-- Servicio 2 -->
        <div class="servicio-card-glass animate-fadein">
            <div class="servicio-icon-glass"><i class="fas fa-user-tie"></i></div>
            <div class="servicio-title">Asesoria para Eventos</div>
            <div class="servicio-desc">
                Equipos, accesorios y asesoría personalizada para que tu evento tenga el mejor respaldo digital. ¡Hazlo especial con tecnología de verdad!
            </div>
        </div>
        <!-- Servicio 3 -->
        <div class="servicio-card-glass animate-fadein">
            <div class="servicio-icon-glass"><i class="fas fa-calendar-check"></i></div>
            <div class="servicio-title">Reservación de Citas</div>
            <div class="servicio-desc">
                Visítanos y descubre nuestra selección de computadoras, accesorios y tecnología de punta en un ambiente cómodo y personalizado. ¡Te esperamos con atención experta y las mejores ofertas!
            </div>
        </div>
    </div>

    <!-- Por qué elegirnos -->
    <div class="porque-section animate-fadein">
        <div class="porque-title"><i class="fas fa-star"></i> ¿Por qué elegir TECHSTATION?</div>
        <ul class="porque-list">
            <li><i class="fas fa-leaf"></i>Lo último en computación sin romper tu presupuesto</li>
            <li><i class="fas fa-heart"></i>Te asesoramos como si fueras parte del equipo</li>
            <li><i class="fas fa-award"></i>No solo vendemos, también te acompañamos después</li>
            <li><i class="fas fa-clock"></i>Porque sabemos que tu tiempo vale oro</li>
        </ul>
    </div>

    <a href="contacto.aspx" class="btn-servicio-accion"><i class="fas fa-paper-plane"></i> Solicita tu servicio</a>
</div>

</asp:Content>
