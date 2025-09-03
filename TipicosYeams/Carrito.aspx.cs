using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TipicosYeams
{
    public partial class Carrito : System.Web.UI.Page
    {
        private static List<Producto> productos = new List<Producto>();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            { // Cargar datos iniciales del carrito
              //CargarDatosCarrito(); }
            }
        }

        [WebMethod]
        public static List<Producto> GetProductos()
        { // Aquí deberías obtener los productos desde la base de datos o alguna otra fuente
          
              return productos;
         
        }

        [WebMethod] 
        public static string AgregarProducto(string nombre, string imagen, decimal precio, int cantidad) { 
            Producto nuevoProducto = new Producto 
            { 
                Id = productos.Count + 1, 
                Nombre = nombre, 
                Imagen = imagen, 
                Precio = precio, 
                Cantidad = cantidad 
            }; 
            productos.Add(nuevoProducto); 
            return "Producto agregado exitosamente"; 
        }
    } 
    public class Producto { 
        public int Id { get; set; } 
        public string Nombre { get; set; } 
        public string Imagen { get; set; } 
        public decimal Precio { get; set; } 
        public int Cantidad { get; set; }

    }
}