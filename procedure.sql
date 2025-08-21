-- Procedimiento almacenado para gestionar ventas con transacciones.

-- 1️⃣ Un procedimiento almacenado para registrar una venta.

CREATE OR REPLACE PROCEDURE create_venta(
    ctv_id_venta INT,
    ctv_id_cliente VARCHAR(20),
    ctv_fecha DATE,
    ctv_medio_pago CHAR(1),
    ctv_comentario VARCHAR(300),
    ctv_estado CHAR(1),
    ctv_cantidad INT
)
LANGUAGE plpgsql
AS $$
DECLARE
    new_order_id INTEGER;
BEGIN
    -- Insertar la orden
    INSERT INTO venta (id_venta, id_cliente,fecha,medio_pago,comentario,estado,cantidad)
    VALUES (ctv_id_venta, ctv_id_cliente,ctv_fecha,ctv_medio_pago,ctv_comentario,ctv_estado,ctv_cantidad)
    RETURNING id INTO new_order_id;

    RAISE NOTICE 'Venta creada con ID: %', new_order_id;
END;
$$;

-- 2️⃣ Validar que el cliente exista.

CREATE OR REPLACE PROCEDURE create_cliente(
    ctc_id INT,
    ctc_nombre VARCHAR(40),
    ctc_apellidos VARCHAR(100),
    ctc_celular DECIMAL(10,0),
    ctc_direccion VARCHAR(80),
    ctc_correo_electronico VARCHAR(70)
)
LANGUAGE plpgsql
AS $$
DECLARE
    new_cliente_id INTEGER;
BEGIN
    -- Insertar la orden
    INSERT INTO venta (id,nombre,apellidos,celular,direccion,correo_electronico)
    VALUES (ctc_id, ctc_nombre,ctc_apellidos,ctc_celular,ctc_direccion,ctc_correo_electronico)
    RETURNING id INTO new_cliente_id;

    RAISE NOTICE 'Cliente creado con ID: %', new_cliente_id;
END;
$$;

-- 3️⃣ Verificar que el stock sea suficiente antes de procesar la venta.