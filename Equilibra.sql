CREATE DATABASE IF NOT EXISTS equilibra_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE equilibra_db;

-- =========================================================
-- 1. SEGURIDAD Y USUARIOS
-- =========================================================

CREATE TABLE roles (
    id_rol INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(255),
    estado TINYINT(1) NOT NULL DEFAULT 1,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE sucursales (
    id_sucursal INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    telefono VARCHAR(20),
    correo VARCHAR(100),
    estado TINYINT(1) NOT NULL DEFAULT 1,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE categorias_producto (
    id_categoria INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255),
    estado TINYINT(1) NOT NULL DEFAULT 1,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE clientes (
    id_cliente INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    tipo_cliente ENUM('PERSONA', 'EMPRESA') NOT NULL DEFAULT 'PERSONA',
    nombres_razon_social VARCHAR(150) NOT NULL,
    ci_nit VARCHAR(30),
    celular VARCHAR(20) NOT NULL UNIQUE,
    correo VARCHAR(100),
    origen_registro ENUM('WEB', 'WHATSAPP', 'LLAMADA', 'PRESENCIAL', 'RED_SOCIAL')
        NOT NULL DEFAULT 'WEB',
    estado TINYINT(1) NOT NULL DEFAULT 1,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE cliente_direcciones (
    id_direccion INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT UNSIGNED NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    zona VARCHAR(100),
    referencia VARCHAR(255),
    latitud DECIMAL(10,7),
    longitud DECIMAL(10,7),
    es_principal TINYINT(1) NOT NULL DEFAULT 0,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_direccion_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
) ENGINE=InnoDB;

CREATE TABLE empleados (
    id_empleado INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_sucursal INT UNSIGNED NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    ci VARCHAR(30) NOT NULL UNIQUE,
    celular VARCHAR(20),
    correo VARCHAR(100),
    cargo VARCHAR(100) NOT NULL,
    fecha_ingreso DATE NOT NULL,
    estado TINYINT(1) NOT NULL DEFAULT 1,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_empleado_sucursal
        FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal)
) ENGINE=InnoDB;

CREATE TABLE usuarios (
    id_usuario INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT UNSIGNED NULL,
    id_empleado INT UNSIGNED NULL,
    nombre_usuario VARCHAR(60) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    ultimo_acceso DATETIME NULL,
    estado TINYINT(1) NOT NULL DEFAULT 1,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_usuario_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),

    CONSTRAINT fk_usuario_empleado
        FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado),

    CONSTRAINT uq_usuario_cliente UNIQUE (id_cliente),
    CONSTRAINT uq_usuario_empleado UNIQUE (id_empleado)
) ENGINE=InnoDB;

CREATE TABLE usuario_roles (
    id_usuario INT UNSIGNED NOT NULL,
    id_rol INT UNSIGNED NOT NULL,

    PRIMARY KEY (id_usuario, id_rol),

    CONSTRAINT fk_usuario_rol_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),

    CONSTRAINT fk_usuario_rol_rol
        FOREIGN KEY (id_rol) REFERENCES roles(id_rol)
) ENGINE=InnoDB;

CREATE TABLE bitacora (
    id_bitacora BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT UNSIGNED NULL,
    modulo VARCHAR(100) NOT NULL,
    accion VARCHAR(100) NOT NULL,
    descripcion TEXT,
    ip VARCHAR(45),
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_bitacora_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
) ENGINE=InnoDB;

-- =========================================================
-- 2. LOGÍSTICA, PRODUCTOS E INVENTARIO
-- =========================================================

CREATE TABLE vehiculos (
    id_vehiculo INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_sucursal INT UNSIGNED NOT NULL,
    placa VARCHAR(20) NOT NULL UNIQUE,
    tipo VARCHAR(50) NOT NULL,
    marca VARCHAR(80),
    modelo VARCHAR(80),
    capacidad_descripcion VARCHAR(100),
    estado ENUM('DISPONIBLE', 'EN_RUTA', 'MANTENIMIENTO', 'INACTIVO')
        NOT NULL DEFAULT 'DISPONIBLE',
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_vehiculo_sucursal
        FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal)
) ENGINE=InnoDB;

CREATE TABLE productos (
    id_producto INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT UNSIGNED NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio_base DECIMAL(10,2) NOT NULL,
    ruta_imagen VARCHAR(255) NULL,
    unidad_medida VARCHAR(30) NOT NULL DEFAULT 'UNIDAD',
    requiere_preparacion TINYINT(1) NOT NULL DEFAULT 1,
    estado TINYINT(1) NOT NULL DEFAULT 1,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_producto_categoria
        FOREIGN KEY (id_categoria) REFERENCES categorias_producto(id_categoria)
) ENGINE=InnoDB;

CREATE TABLE producto_sucursal (
    id_producto_sucursal INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_producto INT UNSIGNED NOT NULL,
    id_sucursal INT UNSIGNED NOT NULL,
    precio_venta DECIMAL(10,2) NOT NULL,
    stock_actual DECIMAL(12,3) NOT NULL DEFAULT 0,
    stock_reservado DECIMAL(12,3) NOT NULL DEFAULT 0,
    stock_minimo DECIMAL(12,3) NOT NULL DEFAULT 0,
    disponible TINYINT(1) NOT NULL DEFAULT 1,

    CONSTRAINT uq_producto_sucursal UNIQUE (id_producto, id_sucursal),

    CONSTRAINT fk_producto_sucursal_producto
        FOREIGN KEY (id_producto) REFERENCES productos(id_producto),

    CONSTRAINT fk_producto_sucursal_sucursal
        FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal)
) ENGINE=InnoDB;

CREATE TABLE proveedores (
    id_proveedor INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    razon_social VARCHAR(150) NOT NULL,
    nit VARCHAR(30),
    contacto VARCHAR(150),
    telefono VARCHAR(20),
    correo VARCHAR(100),
    direccion VARCHAR(255),
    estado TINYINT(1) NOT NULL DEFAULT 1,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE compras (
    id_compra INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_proveedor INT UNSIGNED NOT NULL,
    id_sucursal INT UNSIGNED NOT NULL,
    id_usuario INT UNSIGNED NOT NULL,
    numero_documento VARCHAR(50),
    fecha_compra DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(12,2) NOT NULL DEFAULT 0,
    estado ENUM('BORRADOR', 'PENDIENTE', 'RECIBIDA', 'ANULADA')
        NOT NULL DEFAULT 'BORRADOR',
    observacion VARCHAR(255),

    CONSTRAINT fk_compra_proveedor
        FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor),

    CONSTRAINT fk_compra_sucursal
        FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal),

    CONSTRAINT fk_compra_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
) ENGINE=InnoDB;

CREATE TABLE compra_detalle (
    id_compra_detalle INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_compra INT UNSIGNED NOT NULL,
    id_producto_sucursal INT UNSIGNED NOT NULL,
    cantidad DECIMAL(12,3) NOT NULL,
    costo_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,

    CONSTRAINT fk_compra_detalle_compra
        FOREIGN KEY (id_compra) REFERENCES compras(id_compra),

    CONSTRAINT fk_compra_detalle_producto_sucursal
        FOREIGN KEY (id_producto_sucursal)
        REFERENCES producto_sucursal(id_producto_sucursal)
) ENGINE=InnoDB;

CREATE TABLE movimientos_inventario (
    id_movimiento BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_producto_sucursal INT UNSIGNED NOT NULL,
    id_usuario INT UNSIGNED NULL,
    tipo ENUM(
        'ENTRADA_COMPRA',
        'SALIDA_VENTA',
        'RESERVA',
        'LIBERACION_RESERVA',
        'AJUSTE_ENTRADA',
        'AJUSTE_SALIDA',
        'MERMA',
        'DEVOLUCION'
    ) NOT NULL,
    cantidad DECIMAL(12,3) NOT NULL,
    stock_anterior DECIMAL(12,3) NOT NULL,
    stock_resultante DECIMAL(12,3) NOT NULL,
    referencia_tipo VARCHAR(30),
    referencia_id INT UNSIGNED NULL,
    motivo VARCHAR(255),
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_movimiento_producto_sucursal
        FOREIGN KEY (id_producto_sucursal)
        REFERENCES producto_sucursal(id_producto_sucursal),

    CONSTRAINT fk_movimiento_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
) ENGINE=InnoDB;

-- =========================================================
-- 3. PROMOCIONES Y OFERTAS
-- =========================================================

CREATE TABLE promociones (
    id_promocion INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion VARCHAR(255),
    tipo_descuento ENUM('PORCENTAJE', 'MONTO_FIJO') NOT NULL,
    valor_descuento DECIMAL(10,2) NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    estado TINYINT(1) NOT NULL DEFAULT 1,
    creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE promocion_productos (
    id_promocion INT UNSIGNED NOT NULL,
    id_producto_sucursal INT UNSIGNED NOT NULL,
    cantidad_minima DECIMAL(12,3) NOT NULL DEFAULT 1,

    PRIMARY KEY (id_promocion, id_producto_sucursal),

    CONSTRAINT fk_promocion_producto_promocion
        FOREIGN KEY (id_promocion) REFERENCES promociones(id_promocion),

    CONSTRAINT fk_promocion_producto_producto_sucursal
        FOREIGN KEY (id_producto_sucursal)
        REFERENCES producto_sucursal(id_producto_sucursal)
) ENGINE=InnoDB;

-- =========================================================
-- 4. VENTAS, FACTURACIÓN Y ENTREGAS
-- =========================================================

CREATE TABLE ventas (
    id_venta INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT UNSIGNED NOT NULL,
    id_sucursal INT UNSIGNED NOT NULL,
    id_direccion INT UNSIGNED NULL,
    id_usuario_cliente INT UNSIGNED NULL,
    id_usuario_registro INT UNSIGNED NULL,

    canal_venta ENUM('WEB', 'WHATSAPP', 'LLAMADA', 'PRESENCIAL', 'RED_SOCIAL')
        NOT NULL DEFAULT 'WEB',

    tipo_entrega ENUM('DELIVERY', 'RECOJO_EN_SUCURSAL')
        NOT NULL DEFAULT 'DELIVERY',

    fecha_venta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_programada DATETIME NULL,

    subtotal DECIMAL(12,2) NOT NULL DEFAULT 0,
    descuento DECIMAL(12,2) NOT NULL DEFAULT 0,
    costo_envio DECIMAL(12,2) NOT NULL DEFAULT 0,
    total DECIMAL(12,2) NOT NULL DEFAULT 0,

    estado_pago ENUM('PENDIENTE', 'PAGADO', 'PARCIAL', 'RECHAZADO')
        NOT NULL DEFAULT 'PENDIENTE',

    estado ENUM(
        'PENDIENTE',
        'RESERVADO',
        'EN_PREPARACION',
        'EN_CAMINO',
        'ENTREGADO',
        'CANCELADO'
    ) NOT NULL DEFAULT 'PENDIENTE',

    observacion_cliente VARCHAR(500),
    comprobante_pago VARCHAR(255) NULL,

    CONSTRAINT fk_venta_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),

    CONSTRAINT fk_venta_sucursal
        FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal),

    CONSTRAINT fk_venta_direccion
        FOREIGN KEY (id_direccion) REFERENCES cliente_direcciones(id_direccion),

    CONSTRAINT fk_venta_usuario_cliente
        FOREIGN KEY (id_usuario_cliente) REFERENCES usuarios(id_usuario),

    CONSTRAINT fk_venta_usuario_registro
        FOREIGN KEY (id_usuario_registro) REFERENCES usuarios(id_usuario)
) ENGINE=InnoDB;

CREATE TABLE venta_detalle (
    id_venta_detalle INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_venta INT UNSIGNED NOT NULL,
    id_producto_sucursal INT UNSIGNED NOT NULL,
    cantidad DECIMAL(12,3) NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    descuento DECIMAL(10,2) NOT NULL DEFAULT 0,
    subtotal DECIMAL(12,2) NOT NULL,

    CONSTRAINT fk_venta_detalle_venta
        FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),

    CONSTRAINT fk_venta_detalle_producto_sucursal
        FOREIGN KEY (id_producto_sucursal)
        REFERENCES producto_sucursal(id_producto_sucursal)
) ENGINE=InnoDB;

CREATE TABLE facturas (
    id_factura INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_venta INT UNSIGNED NOT NULL,
    numero_factura VARCHAR(50) NOT NULL UNIQUE,
    fecha_emision DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    nit_ci VARCHAR(30),
    razon_social VARCHAR(150),
    metodo_pago ENUM('EFECTIVO', 'QR', 'TRANSFERENCIA', 'TARJETA')
        NOT NULL,
    monto_pagado DECIMAL(12,2) NOT NULL,
    cambio DECIMAL(12,2) NOT NULL DEFAULT 0,
    estado ENUM('EMITIDA', 'ANULADA') NOT NULL DEFAULT 'EMITIDA',

    CONSTRAINT uq_factura_venta UNIQUE (id_venta),

    CONSTRAINT fk_factura_venta
        FOREIGN KEY (id_venta) REFERENCES ventas(id_venta)
) ENGINE=InnoDB;

CREATE TABLE entregas (
    id_entrega INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_venta INT UNSIGNED NOT NULL,
    id_empleado_repartidor INT UNSIGNED NOT NULL,
    id_vehiculo INT UNSIGNED NULL,
    fecha_programada DATETIME NOT NULL,
    fecha_salida DATETIME NULL,
    fecha_entregada DATETIME NULL,
    estado ENUM('ASIGNADA', 'EN_CAMINO', 'ENTREGADO', 'FALLIDO')
        NOT NULL DEFAULT 'ASIGNADA',
    observacion VARCHAR(500),

    CONSTRAINT uq_entrega_venta UNIQUE (id_venta),

    CONSTRAINT fk_entrega_venta
        FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),

    CONSTRAINT fk_entrega_repartidor
        FOREIGN KEY (id_empleado_repartidor) REFERENCES empleados(id_empleado),

    CONSTRAINT fk_entrega_vehiculo
        FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo)
) ENGINE=InnoDB;

-- =========================================================
-- ÍNDICES
-- =========================================================

CREATE INDEX idx_ventas_estado ON ventas(estado);
CREATE INDEX idx_ventas_fecha ON ventas(fecha_venta);
CREATE INDEX idx_productos_nombre ON productos(nombre);
CREATE INDEX idx_movimientos_fecha ON movimientos_inventario(creado_en);
CREATE INDEX idx_entregas_estado ON entregas(estado);

-- =========================================================
-- DATOS INICIALES
-- =========================================================

INSERT INTO roles (nombre, descripcion) VALUES
('ADMINISTRADOR', 'Control total del sistema'),
('VENTAS', 'Registra clientes, pedidos y ventas'),
('ALMACEN', 'Gestiona productos, compras e inventario'),
('REPARTIDOR', 'Consulta y actualiza entregas asignadas'),
('CLIENTE', 'Realiza pedidos desde la página pública');

INSERT INTO sucursales (nombre, direccion, telefono, correo)
VALUES ('Sucursal Principal', 'Santa Cruz de la Sierra, Bolivia', NULL, NULL);

-- =========================================================
-- TRIGGERS
-- =========================================================

DELIMITER $$

-- No permite modificar el detalle cuando una venta ya fue reservada.
CREATE TRIGGER bi_venta_detalle_solo_pendiente
BEFORE INSERT ON venta_detalle
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    SELECT estado INTO v_estado
    FROM ventas
    WHERE id_venta = NEW.id_venta;

    IF v_estado <> 'PENDIENTE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Solo se pueden agregar productos a una venta pendiente';
    END IF;
END$$

CREATE TRIGGER bu_venta_detalle_solo_pendiente
BEFORE UPDATE ON venta_detalle
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    SELECT estado INTO v_estado
    FROM ventas
    WHERE id_venta = OLD.id_venta;

    IF v_estado <> 'PENDIENTE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede modificar una venta que ya fue reservada';
    END IF;
END$$

CREATE TRIGGER bd_venta_detalle_solo_pendiente
BEFORE DELETE ON venta_detalle
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(30);

    SELECT estado INTO v_estado
    FROM ventas
    WHERE id_venta = OLD.id_venta;

    IF v_estado <> 'PENDIENTE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede eliminar detalle de una venta reservada';
    END IF;
END$$

-- Valida el flujo de estados y el stock disponible antes de reservar.
CREATE TRIGGER bu_ventas_validar_estado
BEFORE UPDATE ON ventas
FOR EACH ROW
BEGIN
    DECLARE v_sin_stock INT DEFAULT 0;
    DECLARE v_lineas INT DEFAULT 0;

    IF NEW.estado <> OLD.estado THEN

        IF NOT (
            (OLD.estado = 'PENDIENTE' AND NEW.estado IN ('RESERVADO', 'CANCELADO'))
            OR (OLD.estado = 'RESERVADO' AND NEW.estado IN ('EN_PREPARACION', 'CANCELADO'))
            OR (OLD.estado = 'EN_PREPARACION' AND NEW.estado IN ('EN_CAMINO', 'CANCELADO'))
            OR (OLD.estado = 'EN_CAMINO' AND NEW.estado IN ('ENTREGADO', 'CANCELADO'))
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Transición de estado de venta no permitida';
        END IF;

        IF NEW.estado = 'RESERVADO' THEN
            SELECT COUNT(*) INTO v_lineas
            FROM venta_detalle
            WHERE id_venta = NEW.id_venta;

            IF v_lineas = 0 THEN
                SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'No se puede reservar una venta sin productos';
            END IF;

            SELECT COUNT(*) INTO v_sin_stock
            FROM venta_detalle vd
            INNER JOIN producto_sucursal ps
                ON ps.id_producto_sucursal = vd.id_producto_sucursal
            WHERE vd.id_venta = NEW.id_venta
              AND (ps.stock_actual - ps.stock_reservado) < vd.cantidad;

            IF v_sin_stock > 0 THEN
                SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Stock insuficiente para reservar el pedido';
            END IF;
        END IF;

    END IF;
END$$

-- Reserva los productos al confirmar la venta.
CREATE TRIGGER au_ventas_reservar_stock
AFTER UPDATE ON ventas
FOR EACH ROW
BEGIN
    IF OLD.estado = 'PENDIENTE' AND NEW.estado = 'RESERVADO' THEN

        UPDATE producto_sucursal ps
        INNER JOIN venta_detalle vd
            ON vd.id_producto_sucursal = ps.id_producto_sucursal
        SET ps.stock_reservado = ps.stock_reservado + vd.cantidad
        WHERE vd.id_venta = NEW.id_venta;

        INSERT INTO movimientos_inventario (
            id_producto_sucursal,
            tipo,
            cantidad,
            stock_anterior,
            stock_resultante,
            referencia_tipo,
            referencia_id,
            motivo
        )
        SELECT
            vd.id_producto_sucursal,
            'RESERVA',
            vd.cantidad,
            ps.stock_actual,
            ps.stock_actual,
            'VENTA',
            NEW.id_venta,
            'Stock reservado para pedido'
        FROM venta_detalle vd
        INNER JOIN producto_sucursal ps
            ON ps.id_producto_sucursal = vd.id_producto_sucursal
        WHERE vd.id_venta = NEW.id_venta;

    END IF;
END$$

-- Libera la reserva cuando se cancela una venta.
CREATE TRIGGER au_ventas_liberar_reserva
AFTER UPDATE ON ventas
FOR EACH ROW
BEGIN
    IF NEW.estado = 'CANCELADO'
       AND OLD.estado IN ('RESERVADO', 'EN_PREPARACION', 'EN_CAMINO') THEN

        UPDATE producto_sucursal ps
        INNER JOIN venta_detalle vd
            ON vd.id_producto_sucursal = ps.id_producto_sucursal
        SET ps.stock_reservado = ps.stock_reservado - vd.cantidad
        WHERE vd.id_venta = NEW.id_venta;

        INSERT INTO movimientos_inventario (
            id_producto_sucursal,
            tipo,
            cantidad,
            stock_anterior,
            stock_resultante,
            referencia_tipo,
            referencia_id,
            motivo
        )
        SELECT
            vd.id_producto_sucursal,
            'LIBERACION_RESERVA',
            vd.cantidad,
            ps.stock_actual,
            ps.stock_actual,
            'VENTA',
            NEW.id_venta,
            'Reserva liberada por cancelación'
        FROM venta_detalle vd
        INNER JOIN producto_sucursal ps
            ON ps.id_producto_sucursal = vd.id_producto_sucursal
        WHERE vd.id_venta = NEW.id_venta;

    END IF;
END$$

-- Descuenta stock físico solamente al entregar la venta.
CREATE TRIGGER au_ventas_descontar_stock_entrega
AFTER UPDATE ON ventas
FOR EACH ROW
BEGIN
    IF OLD.estado = 'EN_CAMINO' AND NEW.estado = 'ENTREGADO' THEN

        UPDATE producto_sucursal ps
        INNER JOIN venta_detalle vd
            ON vd.id_producto_sucursal = ps.id_producto_sucursal
        SET
            ps.stock_actual = ps.stock_actual - vd.cantidad,
            ps.stock_reservado = ps.stock_reservado - vd.cantidad
        WHERE vd.id_venta = NEW.id_venta;

        INSERT INTO movimientos_inventario (
            id_producto_sucursal,
            tipo,
            cantidad,
            stock_anterior,
            stock_resultante,
            referencia_tipo,
            referencia_id,
            motivo
        )
        SELECT
            vd.id_producto_sucursal,
            'SALIDA_VENTA',
            vd.cantidad,
            ps.stock_actual + vd.cantidad,
            ps.stock_actual,
            'VENTA',
            NEW.id_venta,
            'Salida de inventario por entrega completada'
        FROM venta_detalle vd
        INNER JOIN producto_sucursal ps
            ON ps.id_producto_sucursal = vd.id_producto_sucursal
        WHERE vd.id_venta = NEW.id_venta;

    END IF;
END$$

-- Impide modificar una compra ya recibida.
CREATE TRIGGER bi_compra_detalle_solo_borrador
BEFORE INSERT ON compra_detalle
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(20);

    SELECT estado INTO v_estado
    FROM compras
    WHERE id_compra = NEW.id_compra;

    IF v_estado NOT IN ('BORRADOR', 'PENDIENTE') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede modificar el detalle de una compra recibida o anulada';
    END IF;
END$$

-- Al recibir la compra aumenta el stock físico.
CREATE TRIGGER au_compras_recibir_stock
AFTER UPDATE ON compras
FOR EACH ROW
BEGIN
    IF OLD.estado <> 'RECIBIDA' AND NEW.estado = 'RECIBIDA' THEN

        UPDATE producto_sucursal ps
        INNER JOIN compra_detalle cd
            ON cd.id_producto_sucursal = ps.id_producto_sucursal
        SET ps.stock_actual = ps.stock_actual + cd.cantidad
        WHERE cd.id_compra = NEW.id_compra;

        INSERT INTO movimientos_inventario (
            id_producto_sucursal,
            id_usuario,
            tipo,
            cantidad,
            stock_anterior,
            stock_resultante,
            referencia_tipo,
            referencia_id,
            motivo
        )
        SELECT
            cd.id_producto_sucursal,
            NEW.id_usuario,
            'ENTRADA_COMPRA',
            cd.cantidad,
            ps.stock_actual - cd.cantidad,
            ps.stock_actual,
            'COMPRA',
            NEW.id_compra,
            'Ingreso de inventario por compra recibida'
        FROM compra_detalle cd
        INNER JOIN producto_sucursal ps
            ON ps.id_producto_sucursal = cd.id_producto_sucursal
        WHERE cd.id_compra = NEW.id_compra;

    END IF;
END$$

DELIMITER ;

-- Vista útil para mostrar stock disponible en el panel.
CREATE OR REPLACE VIEW vw_stock_disponible AS
SELECT
    ps.id_producto_sucursal,
    p.nombre AS producto,
    s.nombre AS sucursal,
    ps.stock_actual,
    ps.stock_reservado,
    (ps.stock_actual - ps.stock_reservado) AS stock_disponible,
    ps.stock_minimo,
    ps.disponible
FROM producto_sucursal ps
INNER JOIN productos p ON p.id_producto = ps.id_producto
INNER JOIN sucursales s ON s.id_sucursal = ps.id_sucursal;