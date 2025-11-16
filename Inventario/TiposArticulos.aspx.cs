using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Inventario
{
    public partial class TiposArticulos : System.Web.UI.Page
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

        // =====================================================
        //   CARGAR GRID
        // =====================================================
        public void LlenarGrid()
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM tipos_articulos", con);

            con.Open();
            GridViewTipos.DataSource = cmd.ExecuteReader();
            GridViewTipos.DataBind();
            con.Close();
        }

        // =====================================================
        //   GUARDAR
        // =====================================================
        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand(
                "INSERT INTO tipos_articulos (descripcion) VALUES (@descripcion)", con);

            cmd.Parameters.AddWithValue("@descripcion", tDescripcion.Text.Trim());

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LlenarGrid();
            Limpiar();
        }

        // =====================================================
        //   MODIFICAR
        // =====================================================
        protected void btnModificar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand(
                "UPDATE tipos_articulos SET descripcion = @descripcion WHERE codigo = @codigo", con);

            cmd.Parameters.AddWithValue("@codigo", tCodigo.Text.Trim());
            cmd.Parameters.AddWithValue("@descripcion", tDescripcion.Text.Trim());

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LlenarGrid();
            Limpiar();
        }

        // =====================================================
        //   ELIMINAR
        // =====================================================
        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand(
                "DELETE FROM tipos_articulos WHERE codigo = @codigo", con);

            cmd.Parameters.AddWithValue("@codigo", tCodigo.Text.Trim());

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LlenarGrid();
            Limpiar();
        }

        // =====================================================
        //   SELECCIONAR REGISTRO
        // =====================================================
        protected void GridViewTipos_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow fila = GridViewTipos.SelectedRow;

            tCodigo.Text = fila.Cells[0].Text;
            tDescripcion.Text = fila.Cells[1].Text;
        }

        // =====================================================
        //   LIMPIAR
        // =====================================================
        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            Limpiar();
        }

        public void Limpiar()
        {
            tCodigo.Text = "";
            tDescripcion.Text = "";
        }
    }
}
