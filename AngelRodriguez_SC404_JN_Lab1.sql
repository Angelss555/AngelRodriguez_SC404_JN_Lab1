-- 𝓗𝓮𝓬𝓱𝓸 𝓹𝓸𝓻: Ángel Felipe Rodríguez Vargas
    CREATE DATABASE SuComputadoraAlaMedida;

    USE SuComputadoraAlaMedida;

-- =============================================
-- PASO 2 Y 3:Creé las Tablas y definí Llaves
-- =============================================

    CREATE TABLE Marcas (  
        Cod_Marca INT PRIMARY KEY,
        Descripcion VARCHAR(100)
    );

    CREATE TABLE Clientes (
        Cedula VARCHAR(20) PRIMARY KEY,
        Nombre VARCHAR(100),
        Direccion VARCHAR(255),
        Tipo_Cliente VARCHAR(50)
    );

    CREATE TABLE Telefonos_Cliente (
        Ced_Cliente VARCHAR(20),
        Telefono VARCHAR(20),
        PRIMARY KEY (Ced_Cliente, Telefono),
        FOREIGN KEY (Ced_Cliente) REFERENCES Clientes(Cedula) ON DELETE CASCADE
    );

    CREATE TABLE Puestos (
        Codigo INT PRIMARY KEY,
        Puesto VARCHAR(100)
    );

    CREATE TABLE Empleados (
        Cedula VARCHAR(20) PRIMARY KEY,
        Nombre VARCHAR(100),
        Cod_Puesto INT,
        FOREIGN KEY (Cod_Puesto) REFERENCES Puestos(Codigo)
    );

    CREATE TABLE Computadoras (
        Num_Serie VARCHAR(50) PRIMARY KEY,
        Modelo VARCHAR(100),
        Cod_Marca INT,
        Caracteristicas TEXT,
        Stock INT,
        Precio DECIMAL(10,2),
        FOREIGN KEY (Cod_Marca) REFERENCES Marcas(Cod_Marca) -- Coincide con la tabla arriba
    );

    CREATE TABLE Componentes (
        Codigo INT PRIMARY KEY,
        Descripcion VARCHAR(100),
        Stock INT,
        Precio DECIMAL(10,2)
    );

    CREATE TABLE Incidentes (
        Num_Incidente INT PRIMARY KEY,
        Fecha DATE,
        Cod_Cliente VARCHAR(20),
        Serie_Computadora VARCHAR(50),
        Tipo_Atencion VARCHAR(50),
        Registrado_Por VARCHAR(20),
        Tecnico_Asignado VARCHAR(20),
        Estado VARCHAR(50),
        FOREIGN KEY (Cod_Cliente) REFERENCES Clientes(Cedula),
        FOREIGN KEY (Serie_Computadora) REFERENCES Computadoras(Num_Serie),
        FOREIGN KEY (Registrado_Por) REFERENCES Empleados(Cedula),
        FOREIGN KEY (Tecnico_Asignado) REFERENCES Empleados(Cedula)
    );

    CREATE TABLE Atencion_Incidente (
        Num_Incidente INT,
        Consecutivo INT,
        Fecha_Hora DATETIME,
        Cod_Empleado VARCHAR(20),
        Detalle TEXT,
        PRIMARY KEY (Num_Incidente, Consecutivo),
        FOREIGN KEY (Num_Incidente) REFERENCES Incidentes(Num_Incidente) ON DELETE CASCADE,
        FOREIGN KEY (Cod_Empleado) REFERENCES Empleados(Cedula)
    );

    CREATE TABLE Factura (
        Num_Factura INT PRIMARY KEY,
        Fecha DATE,
        Num_Incidente INT,
        Total DECIMAL(10,2),
        FOREIGN KEY (Num_Incidente) REFERENCES Incidentes(Num_Incidente)
    );

    CREATE TABLE Detalle_Factura (
        Num_Factura INT,
        Cod_Componente INT,
        Cantidad INT,
        Precio_Unitario DECIMAL(10,2),
        Precio_Total DECIMAL(10,2),
        PRIMARY KEY (Num_Factura, Cod_Componente),
        FOREIGN KEY (Num_Factura) REFERENCES Factura(Num_Factura) ON DELETE CASCADE,
        FOREIGN KEY (Cod_Componente) REFERENCES Componentes(Codigo)
    );

-- =============================================
-- PASO 4:Inserté los 10 registros por tabla
-- =============================================

--Inserté tablas fuertes
    INSERT INTO Marcas (Cod_Marca, Descripcion) VALUES 
    (1, 'Dell'), (2, 'HP'), (3, 'Lenovo'), (4, 'Asus'), (5, 'Acer'), 
    (6, 'Apple'), (7, 'MSI'), (8, 'Toshiba'), (9, 'Samsung'), (10, 'Sony');

    INSERT INTO Puestos (Codigo, Puesto) VALUES 
    (1, 'Gerente'), (2, 'Recepcionista'), (3, 'Técnico Hardware'), (4, 'Técnico Software'), (5, 'Contador'),
    (6, 'Vendedor'), (7, 'Bodeguero'), (8, 'Soporte Remoto'), (9, 'Administrador BD'), (10, 'Mensajero');

    INSERT INTO Clientes (Cedula, Nombre, Direccion, Tipo_Cliente) VALUES 
    ('1-1111-1111', 'Carlos Rojas', 'San José, Centro', 'Particular'),
    ('2-2222-2222', 'María Solís', 'Alajuela, Centro', 'Empresa'),
    ('3-3333-3333', 'Jorge Brenes', 'Heredia, Centro', 'Particular'),
    ('4-4444-4444', 'Ana Valverde', 'Cartago, Centro', 'Particular'),
    ('5-5555-5555', 'Tech Solutions CR', 'Escazú, San José', 'Empresa'),
    ('6-6666-6666', 'Pedro Castro', 'Puntarenas, Centro', 'Particular'),
    ('7-7777-7777', 'Rodrigo Herrera', 'Liberia, Guanacaste', 'Particular'),
    ('8-8888-8888', 'Diseños Web SA', 'San Pedro, San José', 'Empresa'),
    ('9-9999-9999', 'Angel Vargas', 'Limón, Centro', 'Particular'),
    ('1-0000-0000', 'Michelle Rojas', 'Santa Ana, San José', 'Particular');

    INSERT INTO Componentes (Codigo, Descripcion, Stock, Precio) VALUES 
    (1, 'Disco Duro SSD 1TB', 50, 65.00), (2, 'Memoria RAM 16GB DDR4', 100, 45.00), (3, 'Fuente de Poder 600W', 30, 55.00),
    (4, 'Tarjeta Madre ATX', 20, 120.00), (5, 'Procesador Intel Core i7', 15, 300.00), (6, 'Procesador AMD Ryzen 5', 25, 200.00),
    (7, 'Tarjeta de Video RTX 3060', 10, 400.00), (8, 'Pasta Térmica', 200, 10.00), (9, 'Ventilador Cooler Master', 40, 25.00),
    (10, 'Teclado Mecánico', 35, 80.00);

-- Tablas con dependencias simples
    INSERT INTO Empleados (Cedula, Nombre, Cod_Puesto) VALUES 
    ('E-001', 'Juan Pérez', 1), ('E-002', 'Laura Gómez', 2), ('E-003', 'Andrés Salas', 2), ('E-004', 'Diego Ruiz', 3),
    ('E-005', 'Elena Mora', 3), ('E-006', 'Luis Vega', 4), ('E-007', 'Carmen Díaz', 4), ('E-008', 'Arturo Elías', 5),
    ('E-009', 'Paola Luna', 6), ('E-010', 'Daniel Cruz', 7);

    INSERT INTO Computadoras (Num_Serie, Modelo, Cod_Marca, Caracteristicas, Stock, Precio) VALUES 
    ('SN-1001', 'Inspiron 15', 1, 'Laptop 15.6", 8GB RAM', 10, 600.00), ('SN-1002', 'Pavilion x360', 2, 'Laptop 14" táctil', 8, 750.00),
    ('SN-1003', 'ThinkPad T14', 3, 'Laptop Empresarial', 15, 1200.00), ('SN-1004', 'ROG Strix G15', 4, 'Laptop Gaming', 5, 1500.00),
    ('SN-1005', 'Aspire 5', 5, 'Laptop 15.6", AMD', 20, 550.00), ('SN-1006', 'MacBook Air M2', 6, 'Chip M2, 8GB', 12, 1100.00),
    ('SN-1007', 'Katana GF66', 7, 'Laptop Gaming', 7, 950.00), ('SN-1008', 'Portégé X30', 8, 'Ultraligera', 4, 1300.00),
    ('SN-1009', 'Galaxy Book2', 9, 'Intel i5', 9, 800.00), ('SN-1010', 'Vaio Z', 10, 'Carbon Fiber', 2, 2000.00);

-- Tablas débiles 
    INSERT INTO Incidentes (Num_Incidente, Fecha, Cod_Cliente, Serie_Computadora, Tipo_Atencion, Registrado_Por, Tecnico_Asignado, Estado) VALUES 
    (1, '2023-10-01', '1-1111-1111', 'SN-1001', 'Reparación', 'E-002', 'E-004', 'Resuelto'),
    (2, '2023-10-02', '2-2222-2222', 'SN-1002', 'Mantenimiento', 'E-002', 'E-005', 'Resuelto'),
    (3, '2023-10-03', '3-3333-3333', 'SN-1003', 'Software', 'E-003', 'E-006', 'Resuelto'),
    (4, '2023-10-04', '4-4444-4444', 'SN-1004', 'Pantalla', 'E-003', 'E-004', 'Resuelto'),
    (5, '2023-10-05', '5-5555-5555', 'SN-1005', 'Actualización', 'E-002', 'E-007', 'Resuelto'),
    (6, '2023-10-06', '6-6666-6666', 'SN-1006', 'Limpieza', 'E-002', 'E-005', 'En Proceso'),
    (7, '2023-10-07', '7-7777-7777', 'SN-1007', 'Datos', 'E-003', 'E-006', 'En Proceso'),
    (8, '2023-10-08', '8-8888-8888', 'SN-1008', 'Teclado', 'E-003', 'E-004', 'Abierto'),
    (9, '2023-10-09', '9-9999-9999', 'SN-1009', 'Revisión', 'E-002', 'E-005', 'Abierto'),
    (10, '2023-10-10', '1-0000-0000', 'SN-1010', 'Encendido', 'E-003', 'E-007', 'Espera');

-- =============================================
-- PASO 5:Actualizacé 2 registros
-- =============================================
    UPDATE Puestos SET Puesto = 'Gerente General' WHERE Codigo = 1;
    UPDATE Marcas SET Descripcion = 'Dell Technologies' WHERE Cod_Marca = 1;

-- =============================================
-- PASO 6:Realicé los registros adicionales
-- =============================================
    INSERT INTO Factura (Num_Factura, Fecha, Num_Incidente, Total) VALUES
    (1001, '2023-10-15', 1, 165.00), (1002, '2023-10-16', 2, 200.00),
    (1003, '2023-10-17', 3, 100.00), (1004, '2023-10-18', 4, 335.00), (1005, '2023-10-19', 5, 80.00);

    INSERT INTO Detalle_Factura (Num_Factura, Cod_Componente, Cantidad, Precio_Unitario, Precio_Total) VALUES 
    (1001, 1, 1, 65.00, 65.00), (1001, 2, 2, 45.00, 90.00), (1001, 8, 1, 10.00, 10.00),
    (1002, 3, 1, 55.00, 55.00), (1002, 4, 1, 120.00, 120.00), (1002, 9, 1, 25.00, 25.00),
    (1003, 1, 1, 65.00, 65.00), (1003, 8, 1, 10.00, 10.00), (1003, 9, 1, 25.00, 25.00),
    (1004, 5, 1, 300.00, 300.00), (1004, 8, 1, 10.00, 10.00), (1004, 9, 1, 25.00, 25.00),
    (1005, 2, 1, 45.00, 45.00), (1005, 8, 1, 10.00, 10.00), (1005, 9, 1, 25.00, 25.00);

-- =============================================
-- PASO 7:Eliminé registros insertados
-- =============================================
DELETE FROM Detalle_Factura WHERE Num_Factura = 1001 AND Cod_Componente IN (1, 2);
UPDATE Factura SET Total = Total - 155.00 WHERE Num_Factura = 1001;

-- =============================================
-- PASO 8:Hice un cierre para validar que funciona unando print
-- =============================================

PRINT CHAR(10); -- Salto de línea inicial
PRINT '¡Bienvenid@ a la base de datos de la empresa: Su Computadora a la Medida!';
PRINT CHAR(13) + CHAR(13); -- Doble salto de línea
PRINT '                   ======== Version 0.5 ========';
PRINT CHAR(13) + CHAR(13); 