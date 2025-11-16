IF DB_ID('inventario') IS NULL
BEGIN
    CREATE DATABASE inventario;
END
GO

USE inventario;
GO

IF OBJECT_ID('articulos', 'U') IS NOT NULL DROP TABLE articulos;
IF OBJECT_ID('tipos_articulos', 'U') IS NOT NULL DROP TABLE tipos_articulos;
IF OBJECT_ID('bodegas', 'U') IS NOT NULL DROP TABLE bodegas;
GO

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
    tipoarticulos INT NULL,
    bodega1 INT NULL,
    CONSTRAINT FK_articulo_tipo FOREIGN KEY (tipoarticulos) REFERENCES tipos_articulos(codigo),
    CONSTRAINT FK_articulo_bodega FOREIGN KEY (bodega1) REFERENCES bodegas(codigo)
);
GO

INSERT INTO bodegas (nombre, ubicacion) VALUES ('Bodega Central', 'San José'), ('Bodega Norte', 'Heredia'), ('Bodega Sur', 'Cartago');
GO
INSERT INTO tipos_articulos (descripcion) VALUES ('Comestible'), ('Electrónico'), ('Desechable'), ('Limpieza');
GO
INSERT INTO articulos (descripcion, precio, cantidad, tipoarticulos, bodega1) VALUES
('Arroz 1kg', 850.00, 120, 100, 1),
('Cargador USB', 4500.00, 40, 110, 2),
('Vasos plásticos', 900.00, 200, 120, 1),
('Detergente líquido', 3500.00, 65, 130, 3);
GO
