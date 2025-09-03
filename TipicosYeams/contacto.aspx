<%@ Page Title="" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="contacto.aspx.cs" Inherits="TipicosYeams.contacto" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Title" runat="server">
    Contacto
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
<style>
    .contacto-header {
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
    .contacto-header h1 {
        font-size: 2.7rem;
        font-weight: 900;
        color: #e63946;
        margin-bottom: 0.7rem;
        letter-spacing: 1px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 0.7rem;
        text-shadow: 0 2px 12px #ffb3b3;
    }
    .contacto-header p {
        font-size: 1.25rem;
        color: #444;
        margin-bottom: 0.5rem;
    }
    .contacto-header .header-line {
        width: 80px;
        height: 5px;
        background: linear-gradient(90deg, #e63946 60%, #ffb3b3 100%);
        border-radius: 2px;
        margin: 1.2rem auto 0 auto;
        animation: fadeInUp 1.2s both;
    }
    .contacto-header .header-emoji {
        font-size: 2.2rem;
        margin-left: 0.5rem;
        vertical-align: middle;
        animation: bounce 1.5s infinite alternate;
    }
    @keyframes bounce {
        0% { transform: translateY(0); }
        100% { transform: translateY(-10px); }
    }
    .contacto-glass-container {
        display: flex;
        flex-wrap: wrap;
        gap: 2.5rem;
        justify-content: center;
        align-items: flex-start;
        margin: 40px auto 0 auto;
        max-width: 1100px;
    }
    .contacto-info-glass, .contacto-form-glass {
        background: rgba(255,255,255,0.7);
        backdrop-filter: blur(8px) saturate(1.2);
        border-radius: 2rem;
        box-shadow: 0 4px 32px rgba(230,57,70,0.10);
        padding: 2.5rem 2rem 2rem 2rem;
        min-width: 320px;
        flex: 1 1 350px;
        animation: fadeInUp 1s both;
    }
    .contacto-info-glass h2 {
        color: #e63946;
        font-weight: 800;
        font-size: 2rem;
        margin-bottom: 1.2rem;
        display: flex;
        align-items: center;
        gap: 0.7rem;
    }
    .contacto-info-glass p {
        font-size: 1.1rem;
        margin-bottom: 0.7rem;
        color: #333;
        display: flex;
        align-items: center;
        gap: 0.6rem;
    }
    .redes-sociales {
        margin: 1.2rem 0 1.7rem 0;
        display: flex;
        gap: 1.1rem;
    }
    .btn-social {
        display: flex;
        align-items: center;
        justify-content: center;
        width: 48px;
        height: 48px;
        border-radius: 50%;
        font-size: 1.5rem;
        color: #fff;
        background: #e63946;
        box-shadow: 0 2px 8px rgba(230,57,70,0.10);
        transition: background 0.2s, transform 0.2s;
        text-decoration: none;
    }
    .btn-social.facebook { background: #3b5998; }
    .btn-social.instagram { background: #e4405f; }
    .btn-social.whatsapp { background: #25d366; }
    .btn-social:hover { transform: scale(1.13) rotate(-8deg); }
    .mapa-glass {
        margin-top: 1.2rem;
        border-radius: 1.2rem;
        overflow: hidden;
        box-shadow: 0 2px 16px rgba(230,57,70,0.13);
        border: 3px solid #fff;
    }
    .mapa-glass iframe {
        width: 100%;
        height: 220px;
        border: none;
        border-radius: 1.2rem;
    }
    .contacto-form-glass h3 {
        color: #e63946;
        font-weight: 700;
        margin-bottom: 1.2rem;
        font-size: 1.4rem;
        display: flex;
        align-items: center;
        gap: 0.7rem;
    }
    .form-label {
        font-weight: 600;
        color: #e63946;
    }
    .form-control {
        border-radius: 1rem;
        border: 2px solid #eee;
        margin-bottom: 1rem;
        font-size: 1.08rem;
        transition: border 0.2s, box-shadow 0.2s;
        box-shadow: 0 1px 4px rgba(230,57,70,0.04);
    }
    .form-control:focus {
        border: 2px solid #e63946;
        box-shadow: 0 2px 12px rgba(230,57,70,0.10);
    }
    .btn-enviar-modern {
        background: linear-gradient(90deg, #e63946 60%, #ffb3b3 100%);
        color: #fff;
        border: none;
        padding: 12px 32px;
        border-radius: 2rem;
        font-weight: 700;
        font-size: 1.1em;
        box-shadow: 0 2px 12px rgba(230,57,70,0.10);
        cursor: pointer;
        transition: background 0.2s, color 0.2s, transform 0.2s;
        margin-top: 0.5rem;
    }
    .btn-enviar-modern:hover {
        background: linear-gradient(90deg, #b71c1c 60%, #e57373 100%);
        color: #fff;
        transform: scale(1.04);
    }
    .toast {
        position: fixed;
        top: 30px;
        right: 30px;
        min-width: 260px;
        background: #fff;
        color: #333;
        border-radius: 1rem;
        box-shadow: 0 2px 16px rgba(230,57,70,0.13);
        padding: 1.2rem 1.5rem;
        z-index: 9999;
        display: none;
        font-size: 1.1rem;
        align-items: center;
        gap: 0.7rem;
        border-left: 6px solid #e63946;
        animation: fadeInUp 0.7s both;
    }
    .toast.success { border-left-color: #25d366; }
    .toast.error { border-left-color: #e63946; }
    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(40px); }
        to { opacity: 1; transform: translateY(0); }
    }
    /* WhatsApp floating button */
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
    @media (max-width: 900px) {
        .contacto-glass-container {
            flex-direction: column;
            gap: 1.5rem;
        }
    }
</style>

<div class="contacto-header">
    <h1><i class="fas fa-comments"></i> ¡Contáctanos! <span class="header-emoji">💬</span></h1>
    <p>¿Tienes preguntas, sugerencias o simplemente quieres saludar? <br> ¡Estamos aquí para escucharte y ayudarte en lo que necesites!</p>
    <div class="header-line"></div>
</div>

<div class="contacto-glass-container">
    <!-- Información de contacto -->
    <div class="contacto-info-glass animate-fadein">
        <h2><i class="fas fa-phone-alt"></i> Contáctanos</h2>
        <p><i class="fas fa-map-marker-alt"></i> Metro Centro San Miguel</p>
        <p><i class="fas fa-envelope"></i> contactanos al techstation@gmail.com</p>
        <div class="redes-sociales">
            <a href="#" class="btn-social facebook" title="Facebook"><i class="fab fa-facebook-f"></i></a>
            <a href="#" class="btn-social instagram" title="Instagram"><i class="fab fa-instagram"></i></a>
            <a href="#" class="btn-social whatsapp" title="WhatsApp"><i class="fab fa-whatsapp"></i></a>
        </div>
        <div class="mapa-glass">
            <iframe src="https://www.google.com/maps?q=Parque+Central,+San+Miguel,+El+Salvador&output=embed" allowfullscreen></iframe>
        </div>
    </div>
    <!-- Formulario de contacto -->
    <div class="contacto-form-glass animate-fadein">
        <h3><i class="fas fa-paper-plane"></i> Envíanos un mensaje</h3>
        <div class="mb-3">
            <asp:Label ID="lblNombre" runat="server" CssClass="form-label" Text="Nombre completo:" />
            <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" />
        </div>
        <div class="mb-3">
            <asp:Label ID="lblEmail" runat="server" CssClass="form-label" Text="Correo electrónico:" />
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" />
        </div>
        <div class="mb-3">
            <asp:Label ID="lblAsunto" runat="server" CssClass="form-label" Text="Asunto:" />
            <asp:TextBox ID="txtAsunto" runat="server" CssClass="form-control" />
        </div>
        <div class="mb-3">
            <asp:Label ID="lblMensaje" runat="server" CssClass="form-label" Text="Mensaje:" />
            <asp:TextBox ID="txtMensaje" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" />
        </div>
        <asp:Button ID="btnEnviar" runat="server" CssClass="btn-enviar-modern" Text="Enviar mensaje" OnClick="btnEnviar_Click" />
        <br /><br />
        <asp:Label ID="lblResultado" runat="server" ForeColor="Green" />
    </div>
</div>
<!-- Toast para feedback visual -->
<div id="toast" class="toast"></div>
<!-- Botón flotante de WhatsApp -->
<a href="https://wa.me/50312345678" class="whatsapp-float" target="_blank" title="¡Chatea con nosotros en WhatsApp!"><i class="fab fa-whatsapp"></i></a>
<script>
// Validación visual y feedback tipo toast
function showToast(msg, type) {
    var toast = document.getElementById('toast');
    toast.innerHTML = msg;
    toast.className = 'toast ' + (type || '');
    toast.style.display = 'flex';
    setTimeout(function () { toast.style.display = 'none'; }, 3500);
}
// Validación en el cliente antes de enviar
window.addEventListener('DOMContentLoaded', function () {
    var btn = document.querySelector('.btn-enviar-modern');
    if (btn) {
        btn.addEventListener('click', function (e) {
            var nombre = document.getElementById('<%=txtNombre.ClientID%>').value.trim();
            var email = document.getElementById('<%=txtEmail.ClientID%>').value.trim();
            var asunto = document.getElementById('<%=txtAsunto.ClientID%>').value.trim();
            var mensaje = document.getElementById('<%=txtMensaje.ClientID%>').value.trim();
            if (!nombre || !email || !asunto || !mensaje) {
                showToast('Por favor, completa todos los campos.', 'error');
                e.preventDefault();
                return false;
            }
            // Validación básica de email
            var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                showToast('Por favor, ingresa un correo válido.', 'error');
                e.preventDefault();
                return false;
            }
        });
    }
});
// Mostrar feedback del servidor si existe
window.addEventListener('DOMContentLoaded', function () {
    var lbl = document.getElementById('<%=lblResultado.ClientID%>');
    if (lbl && lbl.innerText && lbl.innerText.trim() !== '') {
        var type = lbl.innerText.includes('Gracias') ? 'success' : 'error';
        showToast(lbl.innerText, type);
    }
});
</script>
</asp:Content>

