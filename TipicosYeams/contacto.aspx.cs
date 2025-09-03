using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TipicosYeams
{
    public partial class contacto : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            string nombre = txtNombre.Text.Trim();
            string email = txtEmail.Text.Trim();
            string asunto = txtAsunto.Text.Trim();
            string mensaje = txtMensaje.Text.Trim();

            try
            {
                MailMessage mail = new MailMessage();
                mail.From = new MailAddress("no-reply@tipicosyeams.com");
                mail.To.Add("contacto@tipicosyeams.com");
                mail.Subject = $"[Formulario Web] {asunto}";
                mail.Body = $"Nombre: {nombre}\nCorreo: {email}\n\nMensaje:\n{mensaje}";

                SmtpClient smtp = new SmtpClient("smtp.tuservidor.com");
                smtp.Port = 587;
                smtp.Credentials = new System.Net.NetworkCredential("usuario", "contraseña");
                smtp.EnableSsl = true;

                smtp.Send(mail);

                lblResultado.ForeColor = System.Drawing.Color.Green;
                lblResultado.Text = "✅ ¡Gracias por contactarnos! Te responderemos pronto.";
            }
            catch (Exception ex)
            {
                lblResultado.ForeColor = System.Drawing.Color.Red;
                lblResultado.Text = "❌ Error al enviar el mensaje. Intenta nuevamente más tarde.";
            }
        }



    }
}