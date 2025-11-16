<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Bodegas.aspx.cs" Inherits="Inventario.Bodegas" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <title>Bodegas</title>
    <link rel="stylesheet" href="CSS/estilo.css" />
</head>
<body>

    <!-- FORMULARIO OBLIGATORIO -->
    <form id="form1" runat="server">

    <nav>
      <ul>
        <li><a href="Inicio.aspx">Inicio</a></li>
        <li><a href="TiposArticulos.aspx">Tipos</a></li>
        <li><a href="Bodegas.aspx">Bodegas</a></li>
        <li><a href="Articulos.aspx">Artículos</a></li>
      </ul>
    </nav>

    <div class="container">
        <h2 class="header-title">Catálogo de Bodegas</h2>

        <div class="form-row">
            <label>Código</label>
            <asp:TextBox ID="tCodigo" runat="server" ReadOnly="true"></asp:TextBox>
        </div>

        <div class="form-row">
            <label>Nombre</label>
            <asp:TextBox ID="tDescripcion" runat="server"></asp:TextBox>
        </div>

        <div class="form-row">
            <label>Ubicación</label>
            <asp:TextBox ID="tUbicacion" runat="server"></asp:TextBox>
        </div>

        <div class="button-row">
            <asp:Button ID="btnGuardar" runat="server" Text="Guardar" OnClick="btnGuardar_Click" />
            <asp:Button ID="btnModificar" runat="server" CssClass="secondary" Text="Modificar" OnClick="btnModificar_Click" />
            <asp:Button ID="btnEliminar" runat="server" CssClass="secondary" Text="Eliminar" OnClick="btnEliminar_Click" />
            <asp:Button ID="btnLimpiar" runat="server" CssClass="secondary" Text="Limpiar" OnClick="btnLimpiar_Click" />
        </div>

        <div class="grid-wrap">
            <asp:GridView ID="GridViewBodegas" runat="server" AutoGenerateColumns="false" OnSelectedIndexChanged="GridViewBodegas_SelectedIndexChanged">
                <Columns>
                    <asp:BoundField DataField="codigo" HeaderText="Código" />
                    <asp:BoundField DataField="nombre" HeaderText="Nombre" />
                    <asp:BoundField DataField="ubicacion" HeaderText="Ubicación" />
                </Columns>
            </asp:GridView>
        </div>
    </div>

    </form>
</body>
</html>
