

-- Create table Ventas
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Ventas' and xtype='U')
BEGIN
    CREATE TABLE Ventas (
        ID_Venta INT IDENTITY(1,1) PRIMARY KEY, -- Folio de Venta
        Fecha_Venta DATETIME NOT NULL DEFAULT GETDATE(),
        Metodo_Pago VARCHAR(50) NOT NULL,
        Total_Productos_Vendidos INT NOT NULL,
        Total_Venta DECIMAL(10, 2) NOT NULL
    );
END
GO

-- Create table Detalles_Ventas
IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Detalles_Ventas' and xtype='U')
BEGIN
    CREATE TABLE Detalles_Ventas (
        ID_Detalle_Venta INT IDENTITY(1,1) PRIMARY KEY,
        ID_Venta INT NOT NULL,
        ID_Producto INT NOT NULL,
        Precio_Unitario DECIMAL(10, 2) NOT NULL,
        Cantidad_Productos INT NOT NULL,
        Total_Detalle DECIMAL(10, 2) NOT NULL,
        FOREIGN KEY (ID_Venta) REFERENCES Ventas(ID_Venta),
        FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
    );
END
GO