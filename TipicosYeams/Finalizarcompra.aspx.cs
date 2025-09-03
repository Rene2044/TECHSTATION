using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TipicosYeams
{
    public partial class Finalizarcompra : System.Web.UI.Page
    {
        CRUD cru = new CRUD();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //cru.Conectar();
            }

        }


        protected void btnRealizarPedido_Click(object sender, EventArgs e)
        {
            string insertar = "INSERT INTO datosUsuario (nombre, telefono, direccion, referencia, email) VALUES (@nombre, @telefono, @direccion, @referencia, @email)";

            using (SqlConnection conn = cru.Conectar())
            {
                try
                {
                    conn.Open();

                    using (SqlCommand cmd = new SqlCommand(insertar, conn))
                    {
                        cmd.Parameters.AddWithValue("@nombre", txtNombre.Text.Trim());
                        cmd.Parameters.AddWithValue("@telefono", txtTelefono.Text.Trim());
                        cmd.Parameters.AddWithValue("@direccion", txtDireccion.Text.Trim());
                        cmd.Parameters.AddWithValue("@referencia", txtReferencia.Text.Trim());
                        cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());

                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            borrarCampos();
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Error al intentar guardar los datos');", true);
                        }
                    }
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"alert('Error al intentar guardar los datos: {ex.Message}');", true);
                }
            }
        }

        private void borrarCampos()
        {
            txtNombre.Text = "";
            txtTelefono.Text = "";
            txtDireccion.Text = "";
            txtReferencia.Text = "";
            txtEmail.Text = "";
            txtNombre.Focus();

            Session["productos"] = null;

            Response.Redirect("Default.aspx");
        }


    }
}