<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Inicio.aspx.cs" Inherits="Inventario.Inicio" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <title>Inventario - Inicio</title>
    <link rel="stylesheet" href="CSS/estilo.css" />
</head>
<body>
    <nav>
      <ul>
        <li><a href="Inicio.aspx">Inicio</a></li>
        <li><a href="TiposArticulos.aspx">Tipos</a></li>
        <li><a href="Bodegas.aspx">Bodegas</a></li>
        <li><a href="Articulos.aspx">Artículos</a></li>
      </ul>
    </nav>

    <div class="container">
        <h2 class="header-title">Bienvenido al Sistema de Inventario</h2>
        <p>Este proyecto fue generado siguiendo las instrucciones del profesor Benjamin Curling Alexander.</p>
        <ul>
          <li>Use las páginas de <a href="Bodegas.aspx">Bodegas</a>, <a href="TiposArticulos.aspx">Tipos de Artículos</a> y <a href="Articulos.aspx">Artículos</a> para administrar los datos.</li>
          <li>El connection string está configurado en Web.config con el servidor proporcionado.</li>
        </ul>
    </div>
</body>
</html>
