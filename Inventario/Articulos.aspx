<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Articulos.aspx.cs" Inherits="Inventario.Articulos" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <title>Artículos</title>
    <link rel="stylesheet" href="CSS/estilo.css" />
</head>
<body>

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
        <h2 class="header-title">Catálogo de Artículos</h2>

        <div class="form-row">
            <label>Código</label>
            <asp:TextBox ID="tCodigo" runat="server" ReadOnly="true"></asp:TextBox>
        </div>

        <div class="form-row">
            <label>Descripción</label>
            <asp:TextBox ID="tDescripcion" runat="server"></asp:TextBox>
        </div>

        <div class="form-row">
            <label>Precio</label>
            <asp:TextBox ID="tPrecio" runat="server"></asp:TextBox>
        </div>

        <div class="form-row">
            <label>Cantidad</label>
            <asp:TextBox ID="tCantidad" runat="server"></asp:TextBox>
        </div>

        <div class="form-row">
            <label>Tipo</label>
            <asp:DropDownList ID="ddlTipos" runat="server"></asp:DropDownList>
        </div>

        <div class="form-row">
            <label>Bodega</label>
            <asp:DropDownList ID="ddlBodegas" runat="server"></asp:DropDownList>
        </div>

        <div class="button-row">
            <asp:Button ID="btnGuardar" runat="server" Text="Guardar" OnClick="btnGuardar_Click" />
            <asp:Button ID="btnModificar" runat="server" CssClass="secondary" Text="Modificar" OnClick="btnModificar_Click" />
            <asp:Button ID="btnEliminar" runat="server" CssClass="secondary" Text="Eliminar" OnClick="btnEliminar_Click" />
            <asp:Button ID="btnLimpiar" runat="server" CssClass="secondary" Text="Limpiar" OnClick="btnLimpiar_Click" />
        </div>

        <div class="grid-wrap">
            <asp:GridView ID="GridViewArticulos" runat="server" AutoGenerateColumns="false" OnSelectedIndexChanged="GridViewArticulos_SelectedIndexChanged">
                <Columns>
                    <asp:BoundField DataField="codigo" HeaderText="Código" />
                    <asp:BoundField DataField="descripcion" HeaderText="Descripción" />
                    <asp:BoundField DataField="precio" HeaderText="Precio" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="cantidad" HeaderText="Cantidad" />
                    <asp:BoundField DataField="tipoarticulos" HeaderText="Tipo (ID)" />
                    <asp:BoundField DataField="bodega1" HeaderText="Bodega (ID)" />
                </Columns>
            </asp:GridView>
        </div>
    </div>

    </form>

</body>
</html>
