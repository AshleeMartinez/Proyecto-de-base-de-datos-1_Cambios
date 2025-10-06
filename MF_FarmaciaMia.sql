CREATE DATABASE Farmacia_MIA;
GO

USE Farmacia_MIA;
GO


--Proveedor
CREATE TABLE Proveedor (
    ID_Proveedor INT PRIMARY KEY IDENTITY(1,1),
    Nombre VARCHAR(30) NOT NULL,
    Direccion VARCHAR(250),
    Telefono VARCHAR(100),
    Email VARCHAR(150) NOT NULL
);

SELECT * FROM Usuario
--Usuario 
CREATE TABLE Usuario(
	 ID_Usuario INT PRIMARY KEY IDENTITY(1,1),
	 Correo VARCHAR(100) NOT NULL,
	 Clave_Hash VARBINARY(64) NOT NULL

);
-- Usuario debe tener una restricción de unicidad (UNIQUE) para que dos usuarios no se puedan registrar con el mismo correo.
ALTER TABLE Usuario
ADD CONSTRAINT UQ_Usuario_Correo UNIQUE (Correo);

CREATE TABLE Rol (
    ID_Rol INT PRIMARY KEY IDENTITY(1,1),
    NombreRol VARCHAR(50) NOT NULL UNIQUE
);

ALTER TABLE Usuario
ADD ID_Rol INT;

ALTER TABLE Usuario
ADD CONSTRAINT FK_Usuario_Rol FOREIGN KEY (ID_Rol)
    REFERENCES Rol(ID_Rol);


--Cliente
CREATE TABLE Cliente(
	ID_Cliente INT PRIMARY KEY IDENTITY(1,1),
	Nombre VARCHAR(30) NOT NULL,
    Direccion VARCHAR(250),
    Telefono VARCHAR(100)
);


--Promocion
CREATE TABLE Promocion(
	ID_Promocion INT PRIMARY KEY IDENTITY(1,1),
	Descripcion VARCHAR(250),
    Fecha_Inicio DATE NOT NULL,
    Fecha_Fin DATE NOT NULL,
    Descuento DECIMAL(5,2) NOT NULL DEFAULT(0), -- porcentaje 0.00 - 100.00
    CONSTRAINT CK_Promocion_Descuento CHECK(Descuento >= 0 AND Descuento <= 100),
    CONSTRAINT CK_Promocion_Fechas CHECK (Fecha_Fin >= Fecha_Inicio)
);

--Medicamento	Sin stock
CREATE TABLE Medicamento (
    ID_Medicamento INT PRIMARY KEY IDENTITY(1,1),
    ID_Proveedor INT NOT NULL,
    Nombre VARCHAR(30) NOT NULL,
    Descripcion VARCHAR(500),
    Precio DECIMAL(10,2) NOT NULL CHECK (Precio >= 0),

    CONSTRAINT FK_Medicamento_Proveedor FOREIGN KEY (ID_Proveedor)
        REFERENCES Proveedor(ID_Proveedor)
        ON UPDATE NO ACTION --No poder cambiar el ID del Proveedor si está en uso
        ON DELETE NO ACTION--No poder borrar un proveedor si todavía tiene medicamentos asociados.
);


--Inventario (registro actual por medicamento)  Stock actual


CREATE TABLE Inventario (
    ID_Inventario INT PRIMARY KEY IDENTITY(1,1),
    ID_Medicamento INT NOT NULL UNIQUE,
    Cantidad_Disponible INT NOT NULL DEFAULT(0) CHECK (Cantidad_Disponible >= 0),
    Punto_Reposicion INT NOT NULL DEFAULT(0) CHECK (Punto_Reposicion >= 0),
    Estante VARCHAR(50) NULL,
    TipoConsumo VARCHAR(20) NULL,

    CONSTRAINT FK_Inventario_Medicamento FOREIGN KEY (ID_Medicamento)
        REFERENCES Medicamento(ID_Medicamento)
        ON DELETE CASCADE
);

--InventarioHistorico (movimientos) 
CREATE TABLE InventarioHistorico (
    ID_Inventario_Historico INT PRIMARY KEY IDENTITY(1,1),
    ID_Usuario INT NOT NULL,
    ID_Medicamento INT NOT NULL,
    Fecha_Movimiento DATETIME NOT NULL DEFAULT(GETDATE()),
    Tipo_Movimiento VARCHAR(20) NOT NULL DEFAULT('Entrada'), -- 'Entrada','Salida','Ajuste'
    Cantidad INT NOT NULL CHECK (Cantidad >= 0),
    CONSTRAINT CK_TipoMovimiento CHECK (Tipo_Movimiento IN ('Entrada','Salida','Ajuste')),

    CONSTRAINT FK_InventarioHistorico_Usuario FOREIGN KEY (ID_Usuario)
        REFERENCES Usuario(ID_Usuario)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,

    CONSTRAINT FK_InventarioHistorico_Medicamento FOREIGN KEY (ID_Medicamento)
        REFERENCES Medicamento(ID_Medicamento)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);


--Factura (se crea primero)
CREATE TABLE Factura (
    ID_Factura INT IDENTITY(1,1) PRIMARY KEY,
    Numero_Factura VARCHAR(50) UNIQUE NOT NULL,
    Fecha DATETIME NOT NULL DEFAULT(GETDATE()),
    Monto_Total DECIMAL(12,2) NOT NULL CHECK (Monto_Total >= 0)
);


--Venta (con FK hacia Factura) 
CREATE TABLE Venta (
    ID_Venta INT PRIMARY KEY IDENTITY(1,1),
    ID_Cliente INT NULL,
    ID_Usuario INT NOT NULL,     -- quien registró la venta
    ID_Factura INT UNIQUE,       -- 1:1 con Factura
    Fecha DATETIME NOT NULL DEFAULT(GETDATE()),
    IVA DECIMAL(5,2) NOT NULL DEFAULT(0),

    CONSTRAINT FK_Venta_Cliente FOREIGN KEY (ID_Cliente)
        REFERENCES Cliente(ID_Cliente)
        ON UPDATE NO ACTION
        ON DELETE SET NULL,

    CONSTRAINT FK_Venta_Usuario FOREIGN KEY (ID_Usuario)
        REFERENCES Usuario(ID_Usuario)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,

    CONSTRAINT FK_Venta_Factura FOREIGN KEY (ID_Factura)
        REFERENCES Factura(ID_Factura)
        ON UPDATE NO ACTION
        ON DELETE CASCADE --Si borramos una factura → también se borra la venta
);


--Detalle_Venta: PK compuesta ID_Venta + ID_Medicamento 
CREATE TABLE Detalle_Venta (
    ID_Venta INT NOT NULL,
    ID_Medicamento INT NOT NULL,
    Cantidad INT NOT NULL CHECK (Cantidad > 0),
    PrecioUnitario DECIMAL(10,2) NOT NULL CHECK (PrecioUnitario >= 0),
    ID_Promocion INT NULL,  -- si aplica promoción
    CONSTRAINT PK_DetalleVenta PRIMARY KEY (ID_Venta, ID_Medicamento),

    CONSTRAINT FK_DetalleVenta_Venta FOREIGN KEY (ID_Venta)
        REFERENCES Venta(ID_Venta)
        ON UPDATE NO ACTION
        ON DELETE CASCADE,

    CONSTRAINT FK_DetalleVenta_Medicamento FOREIGN KEY (ID_Medicamento)
        REFERENCES Medicamento(ID_Medicamento)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,

    CONSTRAINT FK_DetalleVenta_Promocion FOREIGN KEY (ID_Promocion)
        REFERENCES Promocion(ID_Promocion)
        ON UPDATE NO ACTION
        ON DELETE SET NULL
);

CREATE TABLE MedicamentoPromocion(
    ID_Medicamento INT NOT NULL,
    ID_Promocion INT NOT NULL,
    CONSTRAINT PK_MedicamentoPromocion PRIMARY KEY (ID_Medicamento, ID_Promocion),
    FOREIGN KEY (ID_Medicamento) REFERENCES Medicamento(ID_Medicamento),
    FOREIGN KEY (ID_Promocion) REFERENCES Promocion(ID_Promocion)
);

--Devolucion
CREATE TABLE Devolucion (
    ID_Devolucion INT PRIMARY KEY IDENTITY(1,1),
    ID_Medicamento INT NOT NULL,
    ID_Venta INT NOT NULL,
    ID_Usuario INT NOT NULL,    -- quien procesó la devolución
    Fecha DATETIME NOT NULL DEFAULT(GETDATE()),
    Motivo VARCHAR(300),
    Cantidad INT NOT NULL CHECK (Cantidad > 0),

    CONSTRAINT FK_Devolucion_Medicamento FOREIGN KEY (ID_Medicamento)
        REFERENCES Medicamento(ID_Medicamento)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION,

    CONSTRAINT FK_Devolucion_Venta FOREIGN KEY (ID_Venta)
        REFERENCES Venta(ID_Venta)
        ON UPDATE NO ACTION
        ON DELETE CASCADE,

    CONSTRAINT FK_Devolucion_Usuario FOREIGN KEY (ID_Usuario)
        REFERENCES Usuario(ID_Usuario)
        ON UPDATE NO ACTION
        ON DELETE NO ACTION
);

--Procedimientos almacenados
CREATE PROC sp_RegistrarUsuario (
    @Correo VARCHAR(100),
    @Clave_Hash VARBINARY(64),
    @ID_Rol INT,
    @Registrado BIT OUTPUT,
    @Mensaje VARCHAR(100) OUTPUT
)
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Usuario WHERE Correo = @Correo)
    BEGIN
        INSERT INTO Usuario(Correo, Clave_Hash, ID_Rol) 
        VALUES(@Correo, @Clave_Hash, @ID_Rol);

        SET @Registrado = 1;
        SET @Mensaje = 'Usuario registrado correctamente';
    END
    ELSE
    BEGIN
        SET @Registrado = 0;
        SET @Mensaje = 'El correo ya está registrado';
    END
END;
GO

-- Validar Usuario
CREATE PROC sp_ValidarUsuario (
    @Correo VARCHAR(100),
    @Clave_Hash VARBINARY(64)
)
AS
BEGIN
    IF EXISTS (SELECT 1 FROM Usuario WHERE Correo = @Correo AND Clave_Hash = @Clave_Hash)
        SELECT ID_Usuario, ID_Rol FROM Usuario WHERE Correo = @Correo AND Clave_Hash = @Clave_Hash;
    ELSE
        SELECT 0 AS ID_Usuario, NULL AS ID_Rol;
END;
GO


----------------------------------------------------------------------------------------------------------
CREATE PROC sp_listar_medicamentos
    @cBusqueda VARCHAR(50)
AS
BEGIN
    SELECT 
        m.ID_Medicamento AS Id,
        m.Nombre,
        m.Descripcion,
        m.Precio,
        i.Cantidad_Disponible AS Stock,
        m.ID_Proveedor
    FROM Medicamento m
    INNER JOIN Inventario i ON m.ID_Medicamento = i.ID_Medicamento
    WHERE m.Nombre LIKE '%' + @cBusqueda + '%'
       OR m.Descripcion LIKE '%' + @cBusqueda + '%'
    ORDER BY m.Nombre;
END;
GO
-----------------------------------------------------------------------------------------------------------
ALTER TABLE Medicamento
ADD Estante VARCHAR(50) NULL,
    TipoConsumo VARCHAR(20) NULL;
GO

---
CREATE PROC sp_Guardar_Medicamentos
    @cNombre VARCHAR(30),
    @cDescripcion VARCHAR(500),
    @cPrecio DECIMAL(10,2),
    @cStock INT,
    @cEstante VARCHAR(50),
    @cTipoConsumo VARCHAR(20)
AS
BEGIN
    INSERT INTO Medicamento (ID_Proveedor, Nombre, Descripcion, Precio)
    VALUES (1, @cNombre, @cDescripcion, @cPrecio);

    DECLARE @IdMedicamento INT = SCOPE_IDENTITY();
    
    INSERT INTO Inventario (ID_Medicamento, Cantidad_Disponible, Punto_Reposicion, Estante, TipoConsumo)
    VALUES (@IdMedicamento, @cStock, 5, @cEstante, @cTipoConsumo);
END;
GO
--------------------------------------------------------------------------------------------------------------
CREATE PROC sp_Actualizar_Medicamentos
    @nIdMedicamento INT,
    @cNombre VARCHAR(30),
    @cDescripcion VARCHAR(500),
    @cPrecio DECIMAL(10,2),
    @cStock INT,
    @cEstante VARCHAR(50),
    @cTipoConsumo VARCHAR(20)
AS
BEGIN
    UPDATE Medicamento
    SET Nombre = @cNombre,
        Descripcion = @cDescripcion,
        Precio = @cPrecio
    WHERE ID_Medicamento = @nIdMedicamento;

    UPDATE Inventario
    SET Cantidad_Disponible = @cStock,
        Estante = @cEstante,
        TipoConsumo = @cTipoConsumo
    WHERE ID_Medicamento = @nIdMedicamento;
END;
GO
---------------------------------------------------------------------------------------------------------------
CREATE PROC sp_Eliminar_Medicamento
    @nIdMedicamento INT
AS
BEGIN
    DELETE FROM Inventario WHERE ID_Medicamento = @nIdMedicamento;
    DELETE FROM Medicamento WHERE ID_Medicamento = @nIdMedicamento;
END;
GO
-------------------------------------------------------------------------------------------------------------

CREATE PROC sp_Listar_Ventas
    @cNombre VARCHAR(100),
    @cCantidad INT,
    @cPrecio_Unitario DECIMAL(10,2),
    @cTotal DECIMAL(12,2),
    @cFecha DATETIME
AS
BEGIN
    -- Crear factura simple
    INSERT INTO Factura (Numero_Factura, Fecha, Monto_Total)
    VALUES (CONCAT('FAC-', FORMAT(GETDATE(), 'yyyyMMddHHmmss')), @cFecha, @cTotal);

    DECLARE @IdFactura INT = SCOPE_IDENTITY();

    -- Crear venta
    INSERT INTO Venta (ID_Usuario, ID_Factura, Fecha, IVA)
    VALUES (1, @IdFactura, @cFecha, 0);

    DECLARE @IdVenta INT = SCOPE_IDENTITY();

    -- Insertar detalle
    DECLARE @IdMedicamento INT;
    SELECT @IdMedicamento = ID_Medicamento FROM Medicamento WHERE Nombre = @cNombre;

    INSERT INTO Detalle_Venta (ID_Venta, ID_Medicamento, Cantidad, PrecioUnitario)
    VALUES (@IdVenta, @IdMedicamento, @cCantidad, @cPrecio_Unitario);

    -- Actualizar stock
    UPDATE Inventario
    SET Cantidad_Disponible = Cantidad_Disponible - @cCantidad
    WHERE ID_Medicamento = @IdMedicamento;
END;
GO








