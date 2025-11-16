using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Inventario
{
    public partial class Articulos : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["conexion"].ConnectionString
        );

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LlenarTipos();
                LlenarBodegas();
                LlenarGrid();
            }
        }

        // =============================
        // LLENAR GRID
        // =============================
        public void LlenarGrid()
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM articulos", con);

            con.Open();
            GridViewArticulos.DataSource = cmd.ExecuteReader();
            GridViewArticulos.DataBind();
            con.Close();
        }

        // =============================
        // LLENAR COMBO TIPOS
        // =============================
        public void LlenarTipos()
        {
            SqlCommand cmd = new SqlCommand("SELECT codigo, descripcion FROM tipos_articulos", con);

            con.Open();
            ddlTipos.DataSource = cmd.ExecuteReader();
            ddlTipos.DataTextField = "descripcion";
            ddlTipos.DataValueField = "codigo";
            ddlTipos.DataBind();
            con.Close();
        }

        // =============================
        // LLENAR COMBO BODEGAS
        // =============================
        public void LlenarBodegas()
        {
            SqlCommand cmd = new SqlCommand("SELECT codigo, nombre FROM bodegas", con);

            con.Open();
            ddlBodegas.DataSource = cmd.ExecuteReader();
            ddlBodegas.DataTextField = "nombre";
            ddlBodegas.DataValueField = "codigo";
            ddlBodegas.DataBind();
            con.Close();
        }

        // =============================
        // GUARDAR
        // =============================
        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand(
                "INSERT INTO articulos (descripcion, precio, cantidad, tipoarticulos, bodega1) " +
                "VALUES (@descripcion, @precio, @cantidad, @tipo, @bodega)", con);

            cmd.Parameters.AddWithValue("@descripcion", tDescripcion.Text.Trim());
            cmd.Parameters.AddWithValue("@precio", tPrecio.Text.Trim());
            cmd.Parameters.AddWithValue("@cantidad", tCantidad.Text.Trim());
            cmd.Parameters.AddWithValue("@tipo", ddlTipos.SelectedValue);
            cmd.Parameters.AddWithValue("@bodega", ddlBodegas.SelectedValue);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LlenarGrid();
            Limpiar();
        }

        // =============================
        // MODIFICAR
        // =============================
        protected void btnModificar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand(
                "UPDATE articulos SET descripcion=@descripcion, precio=@precio, cantidad=@cantidad, " +
                "tipoarticulos=@tipo, bodega1=@bodega WHERE codigo=@codigo", con);

            cmd.Parameters.AddWithValue("@codigo", tCodigo.Text.Trim());
            cmd.Parameters.AddWithValue("@descripcion", tDescripcion.Text.Trim());
            cmd.Parameters.AddWithValue("@precio", tPrecio.Text.Trim());
            cmd.Parameters.AddWithValue("@cantidad", tCantidad.Text.Trim());
            cmd.Parameters.AddWithValue("@tipo", ddlTipos.SelectedValue);
            cmd.Parameters.AddWithValue("@bodega", ddlBodegas.SelectedValue);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LlenarGrid();
            Limpiar();
        }

        // =============================
        // ELIMINAR
        // =============================
        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand(
                "DELETE FROM articulos WHERE codigo=@codigo", con);

            cmd.Parameters.AddWithValue("@codigo", tCodigo.Text.Trim());

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LlenarGrid();
            Limpiar();
        }

        // =============================
        // SELECCIONAR DEL GRID
        // =============================
        protected void GridViewArticulos_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow fila = GridViewArticulos.SelectedRow;

            tCodigo.Text = fila.Cells[0].Text;
            tDescripcion.Text = fila.Cells[1].Text;
            tPrecio.Text = fila.Cells[2].Text;
            tCantidad.Text = fila.Cells[3].Text;

            ddlTipos.SelectedValue = fila.Cells[4].Text;
            ddlBodegas.SelectedValue = fila.Cells[5].Text;
        }

        // =============================
        // LIMPIAR
        // =============================
        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            Limpiar();
        }

        public void Limpiar()
        {
            tCodigo.Text = "";
            tDescripcion.Text = "";
            tPrecio.Text = "";
            tCantidad.Text = "";
            ddlTipos.SelectedIndex = 0;
            ddlBodegas.SelectedIndex = 0;
        }
    }
}
