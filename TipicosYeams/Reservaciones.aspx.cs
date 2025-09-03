using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Text;

namespace TipicosYeams
{
    public partial class Reservaciones : System.Web.UI.Page
    {
        // Simulación de reservas (en producción, consulta tu BD)
        private static List<ReservaDemo> ReservasDemo = new List<ReservaDemo>
        {
            new ReservaDemo { Fecha = new DateTime(2024, 6, 10), Nombre = "Ana", Personas = 4, Correo = "ana@mail.com" },
            new ReservaDemo { Fecha = new DateTime(2024, 6, 10), Nombre = "Luis", Personas = 2, Correo = "luis@mail.com" },
            new ReservaDemo { Fecha = new DateTime(2024, 6, 11), Nombre = "Carlos", Personas = 5, Correo = "carlos@mail.com" },
            new ReservaDemo { Fecha = new DateTime(2024, 6, 12), Nombre = "Maria", Personas = 3, Correo = "maria@mail.com" },
            new ReservaDemo { Fecha = new DateTime(2024, 6, 12), Nombre = "Pedro", Personas = 6, Correo = "pedro@mail.com" },
            new ReservaDemo { Fecha = new DateTime(2024, 6, 12), Nombre = "Sofia", Personas = 2, Correo = "sofia@mail.com" },
        };
        private const int MaxReservasPorDia = 5;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Establecer la fecha mínima como hoy
                txtFecha.Attributes["min"] = DateTime.Now.ToString("yyyy-MM-dd");
                txtNuevaFecha.Attributes["min"] = DateTime.Now.ToString("yyyy-MM-dd");
                pnlDetalleReservas.Visible = false;
            }
        }

        protected void btnReservar_Click(object sender, EventArgs e)
        {
            try
            {
                // Validaciones
                if (string.IsNullOrEmpty(txtFecha.Text) || string.IsNullOrEmpty(txtCorreo.Text))
                {
                    ShowMessage("Por favor complete todos los campos requeridos.", "error");
                    return;
                }

                // Validar formato de correo
                if (!IsValidEmail(txtCorreo.Text))
                {
                    ShowMessage("Por favor ingrese un correo electrónico válido.", "error");
                    return;
                }

                // Validar fecha futura
                DateTime fechaReserva = DateTime.Parse(txtFecha.Text);
                if (fechaReserva < DateTime.Today)
                {
                    ShowMessage("La fecha de reserva debe ser futura.", "error");
                    return;
                }

                // Aquí iría la lógica para guardar en la base de datos
                // Por ahora, solo mostraremos un mensaje de éxito
                string mensaje = $"¡Reserva realizada con éxito!<br/>" +
                               $"Fecha: {fechaReserva.ToString("dd/MM/yyyy")}<br/>" +
                               $"Personas: {ddlPersonas.SelectedValue}<br/>" +
                               $"Te enviaremos una confirmación a {txtCorreo.Text}";

                ShowMessage(mensaje, "success");

                // Limpiar formulario
                ClearForm();
            }
            catch (Exception ex)
            {
                ShowMessage("Ocurrió un error al procesar tu reserva. Por favor intenta nuevamente.", "error");
                // Aquí podrías registrar el error en un log
            }
        }

        protected void btnBuscarReserva_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(txtCorreoModificar.Text))
                {
                    ShowModifyMessage("Por favor ingrese un correo electrónico.", "error");
                    return;
                }

                // Aquí iría la lógica para buscar en la base de datos
                // Por ahora, simularemos una búsqueda exitosa
                pnlModificar.Visible = true;
                ShowModifyMessage("Reserva encontrada. Puedes modificar los detalles.", "info");
            }
            catch (Exception ex)
            {
                ShowModifyMessage("Error al buscar la reserva. Por favor intenta nuevamente.", "error");
            }
        }

        protected void btnActualizarReserva_Click(object sender, EventArgs e)
        {
            try
            {
                // Validaciones
                if (string.IsNullOrEmpty(txtNuevaFecha.Text))
                {
                    ShowModifyMessage("Por favor seleccione una nueva fecha.", "error");
                    return;
                }

                // Aquí iría la lógica para actualizar en la base de datos
                string mensaje = $"¡Reserva actualizada con éxito!<br/>" +
                               $"Nueva fecha: {DateTime.Parse(txtNuevaFecha.Text).ToString("dd/MM/yyyy")}<br/>" +
                               $"Número de personas: {ddlNuevasPersonas.SelectedValue}";

                ShowModifyMessage(mensaje, "success");
                pnlModificar.Visible = false;
            }
            catch (Exception ex)
            {
                ShowModifyMessage("Error al actualizar la reserva. Por favor intenta nuevamente.", "error");
            }
        }

        protected void btnCancelarReserva_Click(object sender, EventArgs e)
        {
            try
            {
                // Aquí iría la lógica para cancelar en la base de datos
                ShowModifyMessage("Reserva cancelada exitosamente.", "success");
                pnlModificar.Visible = false;
            }
            catch (Exception ex)
            {
                ShowModifyMessage("Error al cancelar la reserva. Por favor intenta nuevamente.", "error");
            }
        }

        protected void calReservas_DayRender(object sender, DayRenderEventArgs e)
        {
            var reservasPorDia = ReservasDemo.Where(r => r.Fecha.Date == e.Day.Date).ToList();
            if (reservasPorDia.Count > 0)
            {
                if (reservasPorDia.Count >= MaxReservasPorDia)
                {
                    e.Cell.BackColor = System.Drawing.Color.Yellow;
                    e.Cell.ToolTip = "Día saturado";
                    e.Cell.Controls.Add(new Literal { Text = "<br/><span style='color:red;font-weight:bold;'>Saturado</span>" });
                }
                else
                {
                    e.Cell.BackColor = System.Drawing.Color.LightGreen;
                    e.Cell.ToolTip = $"Reservas: {reservasPorDia.Count}";
                    e.Cell.Controls.Add(new Literal { Text = $"<br/><span style='color:green;'>{reservasPorDia.Count} reservas</span>" });
                }
            }
        }

        protected void calReservas_SelectionChanged(object sender, EventArgs e)
        {
            DateTime fecha = calReservas.SelectedDate;
            var reservas = ReservasDemo.Where(r => r.Fecha.Date == fecha.Date).ToList();
            lblFechaSeleccionada.Text = fecha.ToString("dd/MM/yyyy");
            if (reservas.Count == 0)
            {
                litDetalleReservas.Text = "<span style='color:#dc3545;'>No hay reservas para este día.</span>";
            }
            else
            {
                StringBuilder sb = new StringBuilder();
                sb.Append("<ul style='padding-left:18px;'>");
                foreach (var r in reservas)
                {
                    sb.Append($"<li><b>{r.Nombre}</b> - {r.Personas} personas - {r.Correo}</li>");
                }
                sb.Append("</ul>");
                litDetalleReservas.Text = $"Total de reservas: <b>{reservas.Count}</b>" + sb.ToString();
            }
            pnlDetalleReservas.Visible = true;
        }

        private void ShowMessage(string message, string type)
        {
            lblMensaje.Text = message;
            lblMensaje.CssClass = $"message message-{type}";
        }

        private void ShowModifyMessage(string message, string type)
        {
            lblModificarMensaje.Text = message;
            lblModificarMensaje.CssClass = $"message message-{type}";
        }

        private void ClearForm()
        {
            txtFecha.Text = string.Empty;
            txtCorreo.Text = string.Empty;
            txtTelefono.Text = string.Empty;
            txtNotas.Text = string.Empty;
            ddlPersonas.SelectedIndex = 0;
        }

        private bool IsValidEmail(string email)
        {
            try
            {
                var addr = new System.Net.Mail.MailAddress(email);
                return addr.Address == email;
            }
            catch
            {
                return false;
            }
        }

        // Clase demo para reservas
        public class ReservaDemo
        {
            public DateTime Fecha { get; set; }
            public string Nombre { get; set; }
            public int Personas { get; set; }
            public string Correo { get; set; }
        }
    }
}