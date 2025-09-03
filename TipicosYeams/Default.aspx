<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="TipicosYeams.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    TECHSTATION 
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Hero Section -->
    <style>
        .hero-section {
            background: linear-gradient(120deg, #ffeaea 60%, #fff 100%), url('Resources/hero-bg.jpg') center/cover no-repeat;
            min-height: 340px;
            border-radius: 2rem;
            box-shadow: 0 8px 32px rgba(230,57,70,0.10);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 2.5rem;
            position: relative;
            overflow: hidden;
            animation: fadeInUp 1s both;
        }
        .hero-content {
            text-align: center;
            color: #e63946;
            z-index: 2;
            width: 100%;
        }
        .hero-content h1 {
            font-size: 2.8rem;
            font-weight: 900;
            margin-bottom: 1rem;
            letter-spacing: 1px;
            text-shadow: 0 2px 12px #ffb3b3;
            animation: fadeInUp 1.2s both;
        }
        .hero-content p {
            font-size: 1.3rem;
            color: #333;
            margin-bottom: 1.5rem;
            animation: fadeInUp 1.4s both;
        }
        .hero-btn {
            background: linear-gradient(90deg, #e63946 60%, #ffb3b3 100%);
            color: #fff;
            border: none;
            padding: 1rem 2.5rem;
            border-radius: 2rem;
            font-weight: 700;
            font-size: 1.2em;
            box-shadow: 0 2px 12px rgba(230,57,70,0.10);
            cursor: pointer;
            transition: background 0.2s, color 0.2s, transform 0.2s;
            margin-top: 0.5rem;
            animation: fadeInUp 1.6s both;
        }
        .hero-btn:hover {
            background: linear-gradient(90deg, #b71c1c 60%, #e57373 100%);
            color: #fff;
            transform: scale(1.04);
        }
        .hero-illus {
            position: absolute;
            right: 0;
            bottom: 0;
            width: 220px;
            opacity: 0.18;
            z-index: 1;
        }
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }
        /* Sidebar glassmorphism */
        .catalogo-sidebar-glass {
            background: rgba(255,255,255,0.7);
            backdrop-filter: blur(8px) saturate(1.2);
            border-radius: 2rem;
            box-shadow: 0 4px 32px rgba(230,57,70,0.10);
            animation: fadeInUp 1.2s both;
        }
        .catalogo-list-glass .catalogo-link-glass {
            display: flex;
            align-items: center;
            gap: 0.8rem;
            padding: 0.7rem 1rem;
            border-radius: 1.2rem;
            color: #e63946;
            font-weight: 600;
            font-size: 1.08rem;
            transition: background 0.2s, color 0.2s, transform 0.2s;
            margin-bottom: 0.5rem;
            text-decoration: none;
        }
        .catalogo-list-glass .catalogo-link-glass:hover {
            background: #ffeaea;
            color: #b71c1c;
            transform: scale(1.04);
        }
        .icon-glass {
            background: #e63946;
            color: #fff;
            border-radius: 50%;
            width: 36px;
            height: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            box-shadow: 0 2px 8px rgba(230,57,70,0.10);
            transition: background 0.2s, transform 0.2s;
        }
        .catalogo-link-glass:hover .icon-glass {
            background: #b71c1c;
            transform: scale(1.13) rotate(-8deg);
        }
        /* Tarjetas de platillos */
        .platillo-card {
            border-radius: 1.5rem;
            box-shadow: 0 4px 24px rgba(230,57,70,0.10);
            transition: transform 0.2s, box-shadow 0.2s;
            overflow: hidden;
            background: rgba(255,255,255,0.85);
            animation: fadeInUp 1.3s both;
        }
        .platillo-card:hover {
            transform: translateY(-8px) scale(1.03);
            box-shadow: 0 8px 32px rgba(230,57,70,0.18);
        }
        .platillo-img-wrap {
            background: #fff0f0;
            padding: 1.2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }
        .platillo-img {
            border-radius: 1rem;
            height: 220px;
            width: 100%;
            max-width: 320px;
            object-fit: cover;
            box-shadow: 0 2px 12px rgba(230,57,70,0.08);
            transition: transform 0.2s;
        }
        .platillo-img-wrap:hover .platillo-img {
            transform: scale(1.06);
        }
        .btn-modern {
            background: linear-gradient(90deg, #e63946 60%, #ffb3b3 100%);
            color: #fff;
            border: none;
            padding: 0.7rem 1.5rem;
            border-radius: 2rem;
            font-weight: 700;
            font-size: 1em;
            box-shadow: 0 2px 12px rgba(230,57,70,0.10);
            cursor: pointer;
            transition: background 0.2s, color 0.2s, transform 0.2s;
        }
        .btn-modern:hover {
            background: linear-gradient(90deg, #b71c1c 60%, #e57373 100%);
            color: #fff;
            transform: scale(1.04);
        }
        /* Testimonios */
        .testimonios-section {
            background: rgba(255,255,255,0.7);
            border-radius: 2rem;
            box-shadow: 0 4px 32px rgba(230,57,70,0.10);
            padding: 2.5rem 1.5rem;
            margin: 3rem 0 2rem 0;
            animation: fadeInUp 1.4s both;
        }
        .testimonios-title {
            color: #e63946;
            font-weight: 800;
            font-size: 1.5rem;
            margin-bottom: 1.2rem;
            text-align: center;
        }
        .testimonios-list {
            display: flex;
            flex-wrap: wrap;
            gap: 2rem;
            justify-content: center;
        }
        .testimonio-card {
            background: #fff;
            border-radius: 1.2rem;
            box-shadow: 0 2px 12px rgba(230,57,70,0.08);
            padding: 1.2rem 1.5rem;
            max-width: 320px;
            min-width: 220px;
            text-align: center;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .testimonio-card:hover {
            transform: scale(1.04) translateY(-6px);
            box-shadow: 0 8px 32px rgba(230,57,70,0.13);
        }
        .testimonio-avatar {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            object-fit: cover;
            margin-bottom: 0.7rem;
            border: 3px solid #e63946;
        }
        .testimonio-nombre {
            font-weight: 700;
            color: #e63946;
            margin-bottom: 0.2rem;
        }
        .testimonio-texto {
            color: #444;
            font-size: 1.02rem;
        }
        /* CTA */
        .cta-section {
            background: linear-gradient(90deg, #e63946 60%, #ffb3b3 100%);
            color: #fff;
            border-radius: 2rem;
            padding: 2.2rem 1.5rem;
            text-align: center;
            margin: 3rem 0 2rem 0;
            box-shadow: 0 4px 32px rgba(230,57,70,0.10);
            animation: fadeInUp 1.5s both;
        }
        .cta-section h2 {
            font-size: 2rem;
            font-weight: 800;
            margin-bottom: 1rem;
        }
        .cta-section .btn-modern {
            background: #fff;
            color: #e63946;
            font-weight: 800;
            font-size: 1.1rem;
            margin-top: 1rem;
        }
        .cta-section .btn-modern:hover {
            background: #ffeaea;
            color: #b71c1c;
        }
        /* Responsive */
        @media (max-width: 991px) {
            .hero-section { min-height: 220px; }
            .testimonios-list { flex-direction: column; align-items: center; }
        }
        @media (max-width: 767px) {
            .hero-section { min-height: 160px; padding: 1.2rem 0; }
            .catalogo-sidebar-glass { margin-bottom: 2rem; }
        }
        /* Centrado y mayor ancho para testimonios, CTA e info extra */
        .centered-section {
            max-width: 900px;
            margin: 0 auto 2.5rem auto;
            text-align: center;
        }
        .testimonios-section, .cta-section, .info-extra {
            margin-left: auto;
            margin-right: auto;
        }
        /* Botón flotante WhatsApp */
        .whatsapp-float {
            position: fixed;
            bottom: 30px;
            right: 30px;
            z-index: 9999;
            background: #25d366;
            color: #fff;
            border-radius: 50%;
            width: 60px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            box-shadow: 0 2px 16px rgba(37,211,102,0.18);
            transition: background 0.2s, transform 0.2s;
            cursor: pointer;
        }
        .whatsapp-float:hover {
            background: #128c7e;
            transform: scale(1.08);
        }
        .fullwidth-centered-section {
            width: 100vw;
            max-width: 100vw;
            margin-left: 50%;
            transform: translateX(-50%);
            text-align: center;
            padding-left: 0;
            padding-right: 0;
            margin-top: 3rem;
        }
        .testimonios-section, .cta-section, .info-extra {
            max-width: 1100px;
            margin: 0 auto 2.5rem auto;
        }
    </style>
    <div class="hero-section mb-4">
        <div class="hero-content">
            <h1>¡Bienvenido a TECHSTATION!</h1>
            <p>Descubre la auténtica experiencia tecnológica.<br> Innovación, confianza y soluciones a tu medida en cada equipo</p>
            <a href="Reservaciones.aspx" class="hero-btn">Reserva tu Cita</a>
        </div>
        <img src="Resources/hero-illus.svg" class="hero-illus" alt="Decoración" />
    </div>
    <div class="row gx-5 gy-4">
        <!-- Sidebar Catálogo Glassmorphism -->
        <aside class="col-lg-3 mb-4">
            <nav class="catalogo-sidebar-glass p-4 rounded-4 shadow-sm">
                <h4 class="mb-4 text-center text-danger fw-bold">Catálogo</h4>
                <ul class="list-unstyled catalogo-list-glass">
                    <li><a href="Bebidas.aspx" class="catalogo-link-glass"><span class="icon-glass"><i class="fas fa-phone"></i></span><span class="cat-text">Zona Movil</span></a></li>
                    <li><a href="AntojitosTipicos.aspx" class="catalogo-link-glass"><span class="icon-glass"><i class="fas fa-headphones"></i></span><span class="cat-text">Zona Gamer</span></a></li>
                    <li><a href="Pupusas.aspx" class="catalogo-link-glass"><span class="icon-glass"><i class="fas fa-toolbox"></i></span><span class="cat-text">Accesorios</span></a></li>
                    <li><a href="AntojitosDulces.aspx" class="catalogo-link-glass"><span class="icon-glass"><i class="fas fa-desktop"></i></span><span class="cat-text">Accesorios de Red</span></a></li>
                    <li><a href="Desayunos.aspx" class="catalogo-link-glass"><span class="icon-glass"><i class="fas fa-home"></i></span><span class="cat-text">Home Office</span></a></li>
                    <li><a href="Cenas.aspx" class="catalogo-link-glass"><span class="icon-glass"><i class="fas fa-keyboard"></i></span><span class="cat-text">Computadoras</span></a></li>
                </ul>
            </nav>
        </aside>
        <!-- Zona principal de platillos -->
        <section class="col-lg-9">
            <div class="row g-4">
                <div class="col-md-6 col-xl-4">
                    <div class="card platillo-card h-100">
                        <div class="platillo-img-wrap" onclick="window.location.href='Bebidas.aspx'">
                            <img src="Note.jpg" class="card-img-top platillo-img" alt="Zona Movil">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title"><i class="fas fa-phone-alt text-danger"></i> Zona Movil</h5>
                            <p class="card-text">Bebidas típicas salvadoreñas para refrescar el día.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-4">
                    <div class="card platillo-card h-100">
                        <div class="platillo-img-wrap" onclick="window.location.href='AntojitosTipicos.aspx'">
                            <img src="gaming.jpg" class="card-img-top platillo-img" alt="Zona Gamer">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title"><i class="fas fa-headphones text-danger"></i> Zona Gamer</h5>
                            <p class="card-text">Sabores tradicionales salvadoreños para disfrutar.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-4">
                    <div class="card platillo-card h-100">
                        <div class="platillo-img-wrap" onclick="window.location.href='Pupusas.aspx'">
                            <img src="Accesorios.jpg" class="card-img-top platillo-img" alt="Accesorios">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title"><i class="fas fa-toolbox text-danger"></i> Accesorios</h5>
                            <p class="card-text">Deliciosas pupusas rellenas de queso, frijoles y más.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-4">
                    <div class="card platillo-card h-100">
                        <div class="platillo-img-wrap" onclick="window.location.href='AntojitosDulces.aspx'">
                            <img src="Red.jpg" class="card-img-top platillo-img" alt="Accesorios de Red">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title"><i class="fas fa-desktop text-danger"></i> Accesorios de Red</h5>
                            <p class="card-text">Dulces irresistibles que endulzan tus momentos especiales.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-4">
                    <div class="card platillo-card h-100">
                        <div class="platillo-img-wrap" onclick="window.location.href='Desayunos.aspx'">
                            <img src="Home Office.jpg" class="card-img-top platillo-img" alt="Home Office">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title"><i class="fas fa-home text-danger"></i> Home Office</h5>
                            <p class="card-text">Inicia el día con los sabores auténticos de El Salvador.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-6 col-xl-4">
                    <div class="card platillo-card h-100">
                        <div class="platillo-img-wrap" onclick="window.location.href='Cenas.aspx'">
                            <img src="Torre.jpg" class="card-img-top platillo-img" alt="Computadoras">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title"><i class="fas fa-keyboard text-danger"></i> Computadoras</h5>
                            <p class="card-text">Platillos tradicionales para cerrar el día con un toque especial.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>
    <!-- Sección de testimonios, CTA e info extra a lo largo de la página -->
    <div class="fullwidth-centered-section">
        <div class="testimonios-section">
            <div class="testimonios-title"><i class="fas fa-star"></i> Lo que dicen nuestros clientes</div>
            <div class="testimonios-list">
                <div class="testimonio-card">

                    <img src="/resources/Cliente-2.jpg" class="testimonio-avatar" alt="Cliente 1" />
                    <div class="testimonio-nombre">María López</div>
                    <div class="testimonio-texto">“Compré mi laptop para trabajo remoto y la atención fue excelente ¡Recomendadísimos!”</div>
                </div>
                <div class="testimonio-card">
                    <img src="/resources/Cliente-1.jpg" class="testimonio-avatar" alt="Cliente 2" />
                    <div class="testimonio-nombre">Carlos Méndez</div>
                    <div class="testimonio-texto">“Hice mi pedido en línea y al día siguiente ya tenía mi computadora en casa. Todo llegó perfecto y el servicio postventa fue igual de bueno.”</div>
                </div>
                <div class="testimonio-card">
                    <img src="/resources/Cliente-3.jpg" class="testimonio-avatar" alt="Cliente 3" />
                    <div class="testimonio-nombre">Fernnando López</div>
                    <div class="testimonio-texto">“Buscaba una PC potente para gaming y aquí encontré la mejor configuración al mejor precio”</div>
                </div>
            </div>
        </div>
        <div class="cta-section">
            <h2>¿Listo para saborear El Salvador?</h2>
            <p>Reserva tu mesa o haz tu pedido en línea y vive la experiencia TECHSTATION.</p>
            <a href="Reservaciones.aspx" class="btn btn-modern">¡Reserva ahora!</a>
        </div>
        <div class="info-extra mt-5 p-4 rounded shadow-sm bg-light">
            <h3 class="mb-3 text-danger"><i class="fas fa-info-circle"></i> Sobre TECHSTATION</h3>
            <p>En <b>TECHSTATION</b> nos apasiona acercarte a la tecnología con soluciones confiables y personalizadas. Nuestra misión es ofrecerte una experiencia informática única, con productos de calidad, asesoría experta y un servicio que se adapta a tus necesidades. ¡Gracias por confiar en nosotros y formar parte de nuestra comunidad digital!</p>
            <ul class="list-unstyled">
                <li><i class="fas fa-check-circle text-danger"></i> Equipos y componentes de alta calidad</li>
                <li><i class="fas fa-check-circle text-danger"></i> Asesoría técnica personalizada</li>
                <li><i class="fas fa-check-circle text-danger"></i> Soluciones adaptadas a tu entorno profesional o personal</li>
            </ul>
        </div>
    </div>
    <!-- Botón flotante de WhatsApp -->
    <a href="https://wa.me/50312345678" class="whatsapp-float" target="_blank" title="¡Chatea con nosotros en WhatsApp!"><i class="fab fa-whatsapp"></i></a>
</asp:Content>
