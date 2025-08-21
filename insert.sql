-- Insertar datos de prueba en la base de datos.

-- 1. Categorias
INSERT INTO categorias (id, descripcion, estado) VALUES
(1, 'Bebidas', 1),
(2, 'Snacks', 1),
(3, 'Aseo', 1),
(4, 'Lácteos', 1),
(5, 'Panadería', 1),
(6, 'Cereales', 1),
(7, 'Enlatados', 1),
(8, 'Confitería', 1),
(9, 'Granos', 1),
(10, 'Frutas', 1);

-- 2. Clientes
INSERT INTO cliente (id, nombre, apellidos, celular, direccion, correo_electronico) VALUES
('CC1001', 'Juan', 'Pérez Gómez', 3001234567, 'Cra 10 #12-34', 'juan.perez@mail.com'),
('CC1002', 'María', 'López Ríos', 3012345678, 'Cl 20 #5-67', 'maria.lopez@mail.com'),
('CC1003', 'Carlos', 'Martínez Ruiz', 3023456789, 'Av 15 #45-21', 'carlos.martinez@mail.com'),
('CC1004', 'Ana', 'García Torres', 3034567890, 'Cra 7 #89-12', 'ana.garcia@mail.com'),
('CC1005', 'Pedro', 'Ramírez Díaz', 3045678901, 'Cl 50 #12-56', 'pedro.ramirez@mail.com'),
('CC1006', 'Laura', 'Suárez Peña', 3056789012, 'Cra 15 #33-44', 'laura.suarez@mail.com'),
('CC1007', 'Andrés', 'Castro Mejía', 3067890123, 'Cl 8 #21-11', 'andres.castro@mail.com'),
('CC1008', 'Valentina', 'Morales Cárdenas', 3078901234, 'Av 30 #10-20', 'valentina.morales@mail.com'),
('CC1009', 'Santiago', 'Ortega Parra', 3089012345, 'Cra 22 #5-99', 'santiago.ortega@mail.com'),
('CC1010', 'Daniela', 'Rincón Vargas', 3090123456, 'Cl 12 #8-66', 'daniela.rincon@mail.com');

-- 3. Proveedor
INSERT INTO proveedor (nombre, apellidos, celular, direccion, correo_electronico) VALUES
('Nico', 'Pérez Gómez', 3001234567, 'Cra 10 #12-34', 'nico.perez@mail.com'),
('Dani', 'López Ríos', 3012345678, 'Cl 20 #5-67', 'dani.lopez@mail.com'),
('Perez', 'Martínez Ruiz', 3023456789, 'Av 15 #45-21', 'perez.martinez@mail.com'),
('ELpepe', 'García Torres', 3034567890, 'Cra 7 #89-12', 'elpepe.garcia@mail.com'),
('ALO', 'Ramírez Díaz', 3045678901, 'Cl 50 #12-56', 'alo.ramirez@mail.com'),
('eli', 'Suárez Peña', 3056789012, 'Cra 15 #33-44', 'eli.suarez@mail.com'),
('Andew', 'Castro Mejía', 3067890123, 'Cl 8 #21-11', 'andrew.castro@mail.com'),
('Valen', 'Morales Cárdenas', 3078901234, 'Av 30 #10-20', 'valen.morales@mail.com'),
('Santi', 'Ortega Parra', 3089012345, 'Cra 22 #5-99', 'santi.ortega@mail.com'),
('Danila', 'Rincón Vargas', 3090123456, 'Cl 12 #8-66', 'danila.rincon@mail.com');

-- 4. Productos

INSERT INTO producto (id_producto, id_categoria, id_proveedor, nombre, codigo_barras, precio_venta, cantidad_stock, estado) VALUES
(101, 1, 1,  'Coca Cola 1.5L', '7701234567890', 5500, 50, 1),
(102, 2, 2,  'Papas Margarita 200g', '7700987654321', 3500, 100, 1),
(103, 3, 3,  'Jabón Rey 300g', '7701122334455', 2500, 80, 1),
(104, 4, 4,  'Leche Alpina 1L', '7705566778899', 4200, 60, 1),
(105, 5, 5,  'Pan Bimbo Grande', '7706677889900', 4800, 1, 1),
(106, 6, 6,  'Corn Flakes 500g', '7707788990011', 5200, 5, 1),
(107, 7, 7,  'Atún Van Camps 160g', '7708899001122', 6300, 70, 1),
(108, 8, 8,  'Chocoramo Individual', '7709900112233', 2500, 120, 1),
(109, 9, 9,  'Arroz Diana 1kg', '7701111222333', 3800, 200, 1),
(110, 10, 10,'Manzana Roja Unidad', '7702222333444', 1200, 150, 1)
(111, 10, 10,  'Pan Bimbo Grande', '7706677889900', 4800, 1, 1),
(112, 10, 10,  'Corn Flakes 500g', '7707788990011', 5200, 5, 1);
-- 5. Venta

INSERT INTO venta (id_venta, id_cliente, fecha, medio_pago, comentario, estado, cantidad) VALUES
(1, 'CC1001', '2025-08-01', 'E', 'Compra en efectivo', 'A', 10),
(2, 'CC1002', '2025-08-02', 'T', 'Compra con tarjeta', 'A', 20),
(3, 'CC1003', '2025-08-03', 'E', 'Compra de rutina', 'A', 2),
(4, 'CC1004', '2025-08-04', 'T', 'Compra mensual', 'A', 9),
(5, 'CC1005', '2025-08-05', 'E', 'Compra grande', 'A', 12),
(6, 'CC1006', '2025-08-06', 'T', 'Compra semanal', 'A', 82),
(7, 'CC1007', '2025-08-07', 'E', 'Compra ocasional', 'A', 1),
(8, 'CC1008', '2025-08-08', 'T', 'Compra variada', 'A', 3),
(9, 'CC1009', '2025-08-09', 'E', 'Compra de prueba', 'A', 30),
(10, 'CC1010', '2025-08-10', 'T', 'Compra de emergencia', 'A', 17);

-- 6. Venta Producto

INSERT INTO venta_producto (id_venta, id_producto, cantidad, total, estado) VALUES
(1, 101, 2, 11000, 1),
(1, 102, 3, 10500, 1),
(2, 103, 4, 10000, 1),
(3, 104, 1, 4200, 1),
(4, 105, 5, 24000, 1),
(5, 106, 2, 10400, 1),
(6, 107, 3, 18900, 1),
(7, 108, 6, 15000, 1),
(8, 109, 1, 3800, 1),
(9, 110, 4, 4800, 1);