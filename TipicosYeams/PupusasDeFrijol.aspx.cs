using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TipicosYeams
{
    public partial class PupusasDeFrijol : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnAgregarCarrito_Click(object sender, EventArgs e)
        {
            string producto = "Pupusa de Frijol con Queso";
            decimal precio = 1.75m;
            int cantidad = int.Parse(Request.Form["cantidad"]); // Recupera la cantidad seleccionada
            decimal subtotal = precio * cantidad;

            string connectionString = WebConfigurationManager.ConnectionStrings["CarritoDB"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Carrito (Producto, Precio, Cantidad, Subtotal) VALUES (@Producto, @Precio, @Cantidad, @Subtotal)";
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@Producto", producto);
                    command.Parameters.AddWithValue("@Precio", precio);
                    command.Parameters.AddWithValue("@Cantidad", cantidad);
                    command.Parameters.AddWithValue("@Subtotal", subtotal);

                    connection.Open();
                    command.ExecuteNonQuery();
                    connection.Close();
                }
            }

            // Redirige al carrito después de agregar el producto
            Response.Redirect("Carrito.aspx");
            Response.End();
        }
    }
}