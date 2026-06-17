USE AgroConecta;

-- =====================================================
-- CAPA 3: INTERSECCIÓN Y TABLAS TRANSACCIONALES
-- =====================================================

CREATE TABLE PROVEEDOR_PRODUCTOS (
    id_proveedor INT NOT NULL,
    id_producto_base INT NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (id_proveedor, id_producto_base),
    FOREIGN KEY (id_proveedor) REFERENCES PROVEEDOR(id_proveedor),
    FOREIGN KEY (id_producto_base) REFERENCES PRODUCTO_BASE(id_producto_base),
    CONSTRAINT chk_prov_prod_precio_positivo CHECK (precio > 0.00)
);

CREATE TABLE PEDIDO (
    id_pedido INT NOT NULL AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_direccion INT NOT NULL,
    fecha_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_pedido),
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente),
    FOREIGN KEY (id_direccion) REFERENCES DIRECCIÓN_CLIENTE(id_direccion),
    CONSTRAINT chk_pedido_estados_fijos CHECK (estado IN ('Recibido', 'Preparación', 'Ruta', 'Entregado'))
);

CREATE TABLE DETALLE_PEDIDO (
    id_detalle INT NOT NULL AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    id_proveedor INT NOT NULL,
    id_producto_base INT NOT NULL,
    cantidad DECIMAL(10, 2) NOT NULL,
    precio_historico DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (id_detalle),
    FOREIGN KEY (id_pedido) REFERENCES PEDIDO(id_pedido),
    FOREIGN KEY (id_proveedor, id_producto_base) REFERENCES PROVEEDOR_PRODUCTOS(id_proveedor, id_producto_base),
    CONSTRAINT chk_detalle_cantidad_positiva CHECK (cantidad > 0.00),
    CONSTRAINT chk_detalle_precio_hist_positivo CHECK (precio_historico > 0.00)
);