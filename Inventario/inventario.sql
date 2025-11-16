/* ---------------------------------------------------------
   ELIMINAR TABLAS SI EXISTEN
--------------------------------------------------------- */

IF OBJECT_ID('articulos', 'U') IS NOT NULL DROP TABLE articulos;
IF OBJECT_ID('tipos_articulos', 'U') IS NOT NULL DROP TABLE tipos_articulos;
IF OBJECT_ID('bodegas', 'U') IS NOT NULL DROP TABLE bodegas;
GO


/* ---------------------------------------------------------
   CREAR TABLAS
--------------------------------------------------------- */

CREATE TABLE bodegas (
    codigo INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(50) NOT NULL,
    ubicacion VARCHAR(100) NULL
);
GO

CREATE TABLE tipos_articulos (
    codigo INT PRIMARY KEY IDENTITY(100,10),
    descripcion VARCHAR(50) NOT NULL
);
GO

CREATE TABLE articulos (
    codigo INT PRIMARY KEY IDENTITY(1000,100),
    descripcion VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL DEFAULT 0,
    cantidad FLOAT NOT NULL DEFAULT 0,

    tipoarticulos INT NOT NULL,
    bodega1 INT NOT NULL,

    CONSTRAINT FK_articulo_tipo
        FOREIGN KEY (tipoarticulos)
        REFERENCES tipos_articulos(codigo),

    CONSTRAINT FK_articulo_bodega
        FOREIGN KEY (bodega1)
        REFERENCES bodegas(codigo)
);
GO


/* ---------------------------------------------------------
   INSERTS
--------------------------------------------------------- */

INSERT INTO bodegas (nombre, ubicacion) VALUES
('Bodega Central', 'San José'),
('Bodega Norte', 'Heredia'),
('Bodega Sur', 'Cartago');
GO

INSERT INTO tipos_articulos (descripcion) VALUES
('Comestible'),
('Electrónico'),
('Desechable'),
('Limpieza');
GO

INSERT INTO articulos (descripcion, precio, cantidad, tipoarticulos, bodega1) VALUES
('Arroz 1kg', 850.00, 120, 100, 1),
('Cargador USB', 4500.00, 40, 110, 2),
('Vasos plásticos', 900.00, 200, 120, 1),
('Detergente líquido', 3500.00, 65, 130, 3);
GO


/* ---------------------------------------------------------
   CONSULTA JOIN
--------------------------------------------------------- */

SELECT 
    A.codigo AS Codigo_Articulo,
    A.descripcion AS Articulo,
    A.precio,
    A.cantidad,
    T.descripcion AS Tipo,
    B.nombre AS Bodega,
    B.ubicacion
FROM articulos A
INNER JOIN tipos_articulos T ON A.tipoarticulos = T.codigo
INNER JOIN bodegas B ON A.bodega1 = B.codigo;
GO


/* ---------------------------------------------------------
   UPDATE
--------------------------------------------------------- */

UPDATE articulos
SET precio = 900.00,
    cantidad = 140
WHERE descripcion = 'Arroz 1kg';
GO


/* ---------------------------------------------------------
   DELETE
--------------------------------------------------------- */

DELETE FROM articulos
WHERE codigo = 1000;
GO


/* ---------------------------------------------------------
   CREAR VISTA
--------------------------------------------------------- */

IF OBJECT_ID('vw_inventario_completo', 'V') IS NOT NULL
    DROP VIEW vw_inventario_completo;
GO

CREATE VIEW vw_inventario_completo AS
SELECT 
    A.codigo,
    A.descripcion,
    A.precio,
    A.cantidad,
    T.descripcion AS Tipo,
    B.nombre AS Bodega
FROM articulos A
INNER JOIN tipos_articulos T ON A.tipoarticulos = T.codigo
INNER JOIN bodegas B ON A.bodega1 = B.codigo;
GO
