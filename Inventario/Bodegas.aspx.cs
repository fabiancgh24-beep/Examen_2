using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Inventario
{
    public partial class Bodegas : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["conexion"].ConnectionString
        );

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LlenarGrid();
            }
        }

        // =============== CARGAR DATOS ===============
        public void LlenarGrid()
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM bodegas", con);
            con.Open();
            GridViewBodegas.DataSource = cmd.ExecuteReader();
            GridViewBodegas.DataBind();
            con.Close();
        }

        // =============== GUARDAR ===============
        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand(
                "INSERT INTO bodegas (nombre, ubicacion) VALUES (@nombre, @ubicacion)", con);

            cmd.Parameters.AddWithValue("@nombre", tDescripcion.Text.Trim());
            cmd.Parameters.AddWithValue("@ubicacion", tUbicacion.Text.Trim());

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LlenarGrid();
            Limpiar();
        }

        // =============== MODIFICAR ===============
        protected void btnModificar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand(
                "UPDATE bodegas SET nombre = @nombre, ubicacion = @ubicacion WHERE codigo = @codigo", con);

            cmd.Parameters.AddWithValue("@codigo", tCodigo.Text.Trim());
            cmd.Parameters.AddWithValue("@nombre", tDescripcion.Text.Trim());
            cmd.Parameters.AddWithValue("@ubicacion", tUbicacion.Text.Trim());

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LlenarGrid();
            Limpiar();
        }

        // =============== ELIMINAR ===============
        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand(
                "DELETE FROM bodegas WHERE codigo = @codigo", con);

            cmd.Parameters.AddWithValue("@codigo", tCodigo.Text.Trim());

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LlenarGrid();
            Limpiar();
        }

        // =============== SELECCIONAR REGISTRO ===============
        protected void GridViewBodegas_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow fila = GridViewBodegas.SelectedRow;

            tCodigo.Text = fila.Cells[0].Text;
            tDescripcion.Text = fila.Cells[1].Text;
            tUbicacion.Text = fila.Cells[2].Text;
        }

        // =============== LIMPIAR ===============
        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            Limpiar();
        }

        private void Limpiar()
        {
            tCodigo.Text = "";
            tDescripcion.Text = "";
            tUbicacion.Text = "";
        }
    }
}
