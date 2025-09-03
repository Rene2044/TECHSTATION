using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;

namespace TipicosYeams
{
    public class CRUD
    {
        SqlConnection con = new SqlConnection("Data Source=DESKTOP-M3IFJDA;Initial Catalog=Tipicos_Yeams;Integrated Security=True;");
        //SqlCommandBuilder cmb;
        public DataSet ds = new DataSet();
        public SqlDataAdapter da;
        public SqlCommand cmd;
        public SqlDataReader dr;

        public SqlConnection Conectar()
        {
            try
            {
                if (con.State == ConnectionState.Closed) 
                { 
                    con.Open(); 
                }
            }
            catch (Exception ex)
            {
                //MessageBox.Show("Error al establecer la conexión");
                Console.WriteLine("Error al conectar: " + ex.Message);
            }
            return con;
        }
        //METODO PARA LLENAR CON REGISTROS EL CONTROL DATAGRIDVIEW
        public void LlenarGrid(string sql, string tabla)
        {
            ds.Tables.Clear();
            da = new SqlDataAdapter(sql, con);
            //cmb = new SqlCommandBuilder(da);
            da.Fill(ds, tabla);
        }
        
        public bool Gestion(string sql)
        {
            using (SqlConnection connection = Conectar()) 
            { 
                using (SqlCommand command = new SqlCommand(sql, connection))
                {
                    try { return command.ExecuteNonQuery() > 0; }
                    catch (Exception ex)
                    { 
                        // Manejo de error de ejecución
                      Console.WriteLine("Error al ejecutar la gestión: " + ex.Message); 
                        return false; 
                    }
                } 
            }
        }

        public void ConsultarText(string sql)
        {
            using (SqlConnection connection = Conectar()) 
            { 
                cmd = new SqlCommand(sql, connection); 
                dr = cmd.ExecuteReader(); 
            }
        }
        // cierra la conexión con la base de datos
        public void Cerrar() 
        {
            if (con.State == ConnectionState.Open) 
            { 
                con.Close(); 
            }
        }
    }
}