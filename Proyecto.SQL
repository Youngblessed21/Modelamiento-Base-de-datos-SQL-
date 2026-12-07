CREATE TABLE CIERRE_DIARIO 
    ( 
     id_cierre     NUMBER (6)  NOT NULL , 
     id_empleado   NUMBER (6)  NOT NULL , 
     fecha         DATE , 
     total_ventas  NUMBER (10,2) , 
     total_compras NUMBER (10,2) , 
     ganancia_neta NUMBER (10,2) , 
     observaciones VARCHAR2 (150) 
    ) 
;

ALTER TABLE CIERRE_DIARIO 
    ADD CONSTRAINT CIERRE_DIARIO_PK PRIMARY KEY ( id_cierre ) ;

CREATE TABLE CLIENTE 
    ( 
     id_cliente     NUMBER (8)  NOT NULL , 
     id_empleado    NUMBER (6)  NOT NULL , 
     nombres        VARCHAR2 (60) , 
     apellidos      VARCHAR2 (60) , 
     dni_ruc        VARCHAR2 (11) , 
     telefono       VARCHAR2 (15) , 
     correo         VARCHAR2 (80) , 
     fecha_registro DATE 
    ) 
;

ALTER TABLE CLIENTE 
    ADD CONSTRAINT CLIENTE_PK PRIMARY KEY ( id_cliente ) ;

CREATE TABLE DETALLE_ORDEN_COMPRA 
    ( 
     id_orden        NUMBER (8)  NOT NULL , 
     id_insumo       NUMBER (6)  NOT NULL , 
     cantidad        NUMBER (10,2) , 
     precio_unitario NUMBER (10,2) , 
     subtotal        NUMBER (10,2) 
    ) 
;

ALTER TABLE DETALLE_ORDEN_COMPRA 
    ADD CONSTRAINT DETALLE_ORDEN_COMPRA_PK PRIMARY KEY ( id_orden, id_insumo ) ;

CREATE TABLE DETALLE_PEDIDO 
    ( 
     id_pedido       NUMBER (10)  NOT NULL , 
     id_plato        NUMBER (6)  NOT NULL , 
     cantidad        NUMBER (4) , 
     precio_unitario NUMBER (8,2) , 
     subtotal        NUMBER (10,2) , 
     observaciones   VARCHAR2 (150) 
    ) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PK PRIMARY KEY ( id_pedido, id_plato ) ;

CREATE TABLE EMPLEADO 
    ( 
     id_empleado     NUMBER (6)  NOT NULL , 
     id_rol          NUMBER (2)  NOT NULL , 
     dni             CHAR (8) , 
     nombres         VARCHAR2 (60) , 
     apellidos       VARCHAR2 (60) , 
     telefono        VARCHAR2 (15) , 
     correo          VARCHAR2 (80) , 
     usuario         VARCHAR2 (30) , 
     contrasena_hash VARCHAR2 (255) , 
     estado          VARCHAR2 (10) , 
     fecha_ingreso   DATE 
    ) 
;

ALTER TABLE EMPLEADO 
    ADD CONSTRAINT EMPLEADO_PK PRIMARY KEY ( id_empleado ) ;

CREATE TABLE ENTREGA 
    ( 
     id_pedido         NUMBER (10)  NOT NULL , 
     direccion_entrega VARCHAR2 (150) , 
     hora_salida       TIMESTAMP , 
     hora_llegada      TIMESTAMP , 
     costo_envio       NUMBER (6,2) 
    ) 
;

ALTER TABLE ENTREGA 
    ADD CONSTRAINT ENTREGA_PK PRIMARY KEY ( id_pedido ) ;

CREATE TABLE INSUMO 
    ( 
     id_insumo     NUMBER (6)  NOT NULL , 
     nombre        VARCHAR2 (60) , 
     unidad_medida VARCHAR2 (15) , 
     stock_actual  NUMBER (10,2) , 
     stock_minimo  NUMBER (10,2) 
    ) 
;

ALTER TABLE INSUMO 
    ADD CONSTRAINT INSUMO_PK PRIMARY KEY ( id_insumo ) ;

CREATE TABLE ORDEN_COMPRA 
    ( 
     id_orden     NUMBER (8)  NOT NULL , 
     id_empleado  NUMBER (6)  NOT NULL , 
     id_proveedor NUMBER (6)  NOT NULL , 
     fecha        DATE , 
     estado       VARCHAR2 (15) , 
     total        NUMBER (10,2) 
    ) 
;

ALTER TABLE ORDEN_COMPRA 
    ADD CONSTRAINT ORDEN_COMPRA_PK PRIMARY KEY ( id_orden ) ;

CREATE TABLE PEDIDO 
    ( 
     id_pedido   NUMBER (10)  NOT NULL , 
     id_cliente  NUMBER (8)  NOT NULL , 
     id_empleado NUMBER (6)  NOT NULL , 
     fecha_hora  TIMESTAMP , 
     tipo_pedido VARCHAR2 (10) , 
     mesa        NUMBER (3) , 
     estado      VARCHAR2 (15) , 
     total       NUMBER (10,2) 
    ) 
;

ALTER TABLE PEDIDO 
    ADD CONSTRAINT PEDIDO_PK PRIMARY KEY ( id_pedido ) ;

CREATE TABLE PLATO 
    ( 
     id_plato    NUMBER (6)  NOT NULL , 
     id_empleado NUMBER (6)  NOT NULL , 
     nombre      VARCHAR2 (60) , 
     descripcion VARCHAR2 (150) , 
     categoria   VARCHAR2 (30) , 
     precio      NUMBER (8,2) , 
     stock       NUMBER (4) , 
     disponible  CHAR (1) 
    ) 
;

ALTER TABLE PLATO 
    ADD CONSTRAINT PLATO_PK PRIMARY KEY ( id_plato ) ;

CREATE TABLE PROVEEDOR 
    ( 
     id_proveedor NUMBER (6)  NOT NULL , 
     ruc          CHAR (11) , 
     razon_social VARCHAR2 (100) , 
     telefono     VARCHAR2 (15) , 
     correo       VARCHAR2 (80) 
    ) 
;

ALTER TABLE PROVEEDOR 
    ADD CONSTRAINT PROVEEDOR_PK PRIMARY KEY ( id_proveedor ) ;

CREATE TABLE ROL 
    ( 
     id_rol      NUMBER (2)  NOT NULL , 
     nombre_rol  VARCHAR2 (20) , 
     descripcion VARCHAR2 (100) 
    ) 
;

ALTER TABLE ROL 
    ADD CONSTRAINT ROL_PK PRIMARY KEY ( id_rol ) ;

ALTER TABLE CIERRE_DIARIO 
    ADD CONSTRAINT CIERRE_DIARIO_EMPLEADO_FK FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES EMPLEADO 
    ( 
     id_empleado
    ) 
;

ALTER TABLE CLIENTE 
    ADD CONSTRAINT CLIENTE_EMPLEADO_FK FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES EMPLEADO 
    ( 
     id_empleado
    ) 
;

ALTER TABLE DETALLE_ORDEN_COMPRA 
    ADD CONSTRAINT DETALLE_ORDEN_COMPRA_INSUMO_FK FOREIGN KEY 
    ( 
     id_insumo
    ) 
    REFERENCES INSUMO 
    ( 
     id_insumo
    ) 
;

ALTER TABLE DETALLE_ORDEN_COMPRA 
    ADD CONSTRAINT DETALLE_ORDEN_COMPRA_ORDEN_COMPRA_FK FOREIGN KEY 
    ( 
     id_orden
    ) 
    REFERENCES ORDEN_COMPRA 
    ( 
     id_orden
    ) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PEDIDO_FK FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

ALTER TABLE DETALLE_PEDIDO 
    ADD CONSTRAINT DETALLE_PEDIDO_PLATO_FK FOREIGN KEY 
    ( 
     id_plato
    ) 
    REFERENCES PLATO 
    ( 
     id_plato
    ) 
;

ALTER TABLE EMPLEADO 
    ADD CONSTRAINT EMPLEADO_ROL_FK FOREIGN KEY 
    ( 
     id_rol
    ) 
    REFERENCES ROL 
    ( 
     id_rol
    ) 
;

ALTER TABLE ENTREGA 
    ADD CONSTRAINT ENTREGA_PEDIDO_FK FOREIGN KEY 
    ( 
     id_pedido
    ) 
    REFERENCES PEDIDO 
    ( 
     id_pedido
    ) 
;

ALTER TABLE ORDEN_COMPRA 
    ADD CONSTRAINT ORDEN_COMPRA_EMPLEADO_FK FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES EMPLEADO 
    ( 
     id_empleado
    ) 
;

ALTER TABLE ORDEN_COMPRA 
    ADD CONSTRAINT ORDEN_COMPRA_PROVEEDOR_FK FOREIGN KEY 
    ( 
     id_proveedor
    ) 
    REFERENCES PROVEEDOR 
    ( 
     id_proveedor
    ) 
;

ALTER TABLE PEDIDO 
    ADD CONSTRAINT PEDIDO_CLIENTE_FK FOREIGN KEY 
    ( 
     id_cliente
    ) 
    REFERENCES CLIENTE 
    ( 
     id_cliente
    ) 
;

ALTER TABLE PEDIDO 
    ADD CONSTRAINT PEDIDO_EMPLEADO_FK FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES EMPLEADO 
    ( 
     id_empleado
    ) 
;

ALTER TABLE PLATO 
    ADD CONSTRAINT PLATO_EMPLEADO_FK FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES EMPLEADO 
    ( 
     id_empleado
    ) 
;


-- Insertar Datos: 

INSERT INTO ROL (id_rol, nombre_rol, descripcion)
VALUES (1, 'Administrador', 'Gestiona el sistema, el personal y las compras');
INSERT INTO ROL (id_rol, nombre_rol, descripcion)
VALUES (2, 'Cocinero', 'Prepara los platos y gestiona insumos y el menú del día');
INSERT INTO ROL (id_rol, nombre_rol, descripcion)
VALUES (3, 'Cajero', 'Registra pedidos y pagos y cobra en caja');
INSERT INTO ROL (id_rol, nombre_rol, descripcion)
VALUES (4, 'Mesero', 'Atiende las mesas y toma los pedidos');

-- ============================================================
-- 2. PROVEEDOR
-- ============================================================
INSERT INTO PROVEEDOR (id_proveedor, ruc, razon_social, telefono, correo)
VALUES (1, '20601234567', 'Pesquera Costa Azul SAC', '014561230', 'ventas@costaazul.example.com');
INSERT INTO PROVEEDOR (id_proveedor, ruc, razon_social, telefono, correo)
VALUES (2, '20502345678', 'Distribuidora Avícola Lima SRL', '014562341', 'pedidos@avicolalima.example.com');
INSERT INTO PROVEEDOR (id_proveedor, ruc, razon_social, telefono, correo)
VALUES (3, '20453456789', 'Agroandina Verduras EIRL', '014563452', 'contacto@agroandina.example.com');
INSERT INTO PROVEEDOR (id_proveedor, ruc, razon_social, telefono, correo)
VALUES (4, '20604567890', 'Abarrotes Mayoristas El Sol SAC', '014564563', 'ventas@elsol.example.com');
INSERT INTO PROVEEDOR (id_proveedor, ruc, razon_social, telefono, correo)
VALUES (5, '20105678901', 'Bebidas y Licores del Perú SA', '014565674', 'comercial@bebidasperu.example.com');

-- ============================================================
-- 3. INSUMO
-- ============================================================
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (1, 'Pescado fresco (corvina)', 'kg', 22.00, 10.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (2, 'Pollo entero', 'kg', 35.50, 15.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (3, 'Lomo fino de res', 'kg', 18.00, 8.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (4, 'Arroz extra', 'kg', 60.00, 20.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (5, 'Papa amarilla', 'kg', 45.00, 20.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (6, 'Cebolla roja', 'kg', 14.00, 6.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (7, 'Ají amarillo', 'kg', 6.50, 3.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (8, 'Limón', 'kg', 12.00, 5.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (9, 'Aceite vegetal', 'litro', 24.00, 10.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (10, 'Fideos tallarín', 'kg', 16.00, 6.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (11, 'Leche evaporada', 'unidad', 30.00, 12.00);
INSERT INTO INSUMO (id_insumo, nombre, unidad_medida, stock_actual, stock_minimo)
VALUES (12, 'Inca Kola 500 ml', 'unidad', 130.00, 48.00);

-- ============================================================
-- 4. EMPLEADO (contrasena_hash: SHA-256 de ejemplo)
-- ============================================================
INSERT INTO EMPLEADO (id_empleado, id_rol, dni, nombres, apellidos, telefono, correo, usuario, contrasena_hash, estado, fecha_ingreso)
VALUES (101, 1, '45213876', 'Carlos Eduardo', 'Ramírez Quispe', '987654321', 'cramirez@example.com', 'cramirez', '19e43b86f37880a1f1ea650fd64f3c833650236f9b5cb333ff454f0d6e9febbc', 'ACTIVO', DATE '2023-03-15');
INSERT INTO EMPLEADO (id_empleado, id_rol, dni, nombres, apellidos, telefono, correo, usuario, contrasena_hash, estado, fecha_ingreso)
VALUES (102, 2, '43698521', 'Jorge Luis', 'Paredes Vega', '985345678', 'jparedes@example.com', 'jparedes', '92edb10f432ef096d558abd5b734f73aa1b31ea4174a3a81ef22b5c5e7cff05d', 'ACTIVO', DATE '2023-03-15');
INSERT INTO EMPLEADO (id_empleado, id_rol, dni, nombres, apellidos, telefono, correo, usuario, contrasena_hash, estado, fecha_ingreso)
VALUES (103, 2, '48123654', 'Rosa Elena', 'Gutiérrez Castro', '984456789', 'rgutierrez@example.com', 'rgutierrez', 'ec6ba2d5c9a6ae51676d3bbbe14ea6de22fcd579ffcb23c28de4abd838944dca', 'ACTIVO', DATE '2024-05-20');
INSERT INTO EMPLEADO (id_empleado, id_rol, dni, nombres, apellidos, telefono, correo, usuario, contrasena_hash, estado, fecha_ingreso)
VALUES (104, 3, '72563148', 'Ana Lucía', 'Salazar Ponce', '983567890', 'asalazar@example.com', 'asalazar', 'bc86caf611c1b1abd7e2579264882b6b20c5a1eef7c426ee930712e07a1a2d4d', 'ACTIVO', DATE '2023-09-04');
INSERT INTO EMPLEADO (id_empleado, id_rol, dni, nombres, apellidos, telefono, correo, usuario, contrasena_hash, estado, fecha_ingreso)
VALUES (105, 4, '46325897', 'María Fernanda', 'Torres Huamán', '987123456', 'mtorres@example.com', 'mtorres', '5f34312cc8ae249acca63f706327bcd438f495307a4ff0a34dbd95ba5889c861', 'ACTIVO', DATE '2023-06-01');

-- ============================================================
-- 5. CLIENTE
-- ============================================================
INSERT INTO CLIENTE (id_cliente, id_empleado, nombres, apellidos, dni_ruc, telefono, correo, fecha_registro)
VALUES (1, 104, 'Cliente', 'Varios', '00000000', NULL, NULL, DATE '2023-03-15');
INSERT INTO CLIENTE (id_cliente, id_empleado, nombres, apellidos, dni_ruc, telefono, correo, fecha_registro)
VALUES (2, 104, 'Lucía', 'Fernández Soto', '71234567', '976111222', 'lfernandez@example.com', DATE '2025-03-02');
INSERT INTO CLIENTE (id_cliente, id_empleado, nombres, apellidos, dni_ruc, telefono, correo, fecha_registro)
VALUES (3, 105, 'Roberto', 'Huamán Cruz', '42345678', '976222333', 'rhuaman@example.com', DATE '2025-03-18');
INSERT INTO CLIENTE (id_cliente, id_empleado, nombres, apellidos, dni_ruc, telefono, correo, fecha_registro)
VALUES (4, 105, 'Patricia', 'Vargas Ríos', '43456789', '976333444', 'pvargas@example.com', DATE '2025-04-07');
INSERT INTO CLIENTE (id_cliente, id_empleado, nombres, apellidos, dni_ruc, telefono, correo, fecha_registro)
VALUES (5, 104, 'Diego', 'Alarcón Medina', '72345670', '976444555', 'dalarcon@example.com', DATE '2025-05-21');
INSERT INTO CLIENTE (id_cliente, id_empleado, nombres, apellidos, dni_ruc, telefono, correo, fecha_registro)
VALUES (6, 105, 'Carmen Rosa', 'Espinoza León', '44567891', '976555666', 'cespinoza@example.com', DATE '2025-06-10');
INSERT INTO CLIENTE (id_cliente, id_empleado, nombres, apellidos, dni_ruc, telefono, correo, fecha_registro)
VALUES (7, 104, 'Inversiones Andina SAC', NULL, '20512345678', '014567788', 'compras@andina.example.com', DATE '2025-06-25');
INSERT INTO CLIENTE (id_cliente, id_empleado, nombres, apellidos, dni_ruc, telefono, correo, fecha_registro)
VALUES (8, 105, 'Sofía', 'Navarro Campos', '73456781', '976666777', 'snavarro@example.com', DATE '2025-08-14');
INSERT INTO CLIENTE (id_cliente, id_empleado, nombres, apellidos, dni_ruc, telefono, correo, fecha_registro)
VALUES (9, 104, 'Andrés', 'Calderón Ruiz', '46789123', '976777888', NULL, DATE '2025-09-30');
INSERT INTO CLIENTE (id_cliente, id_empleado, nombres, apellidos, dni_ruc, telefono, correo, fecha_registro)
VALUES (10, 105, 'Valeria', 'Montoya Paz', '74567812', '976888999', 'vmontoya@example.com', DATE '2025-10-12');

-- ============================================================
-- 6. PLATO
-- ============================================================
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (1, 101, 'Ceviche clásico', 'Pescado fresco al limón con camote y choclo', 'Entradas', 38.00, 30, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (2, 101, 'Causa limeña', 'Causa rellena de pollo con palta y mayonesa', 'Entradas', 22.00, 25, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (3, 101, 'Anticuchos de corazón', 'Brochetas de corazón de res con papa y choclo', 'Entradas', 28.00, 20, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (4, 101, 'Lomo saltado', 'Lomo fino salteado con cebolla, tomate, papas fritas y arroz', 'Fondos', 36.00, 40, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (5, 101, 'Ají de gallina', 'Pollo deshilachado en crema de ají amarillo con arroz', 'Fondos', 30.00, 35, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (6, 101, 'Arroz con pollo', 'Arroz verde con pollo, arvejas y zanahoria', 'Fondos', 28.00, 30, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (7, 101, 'Tallarines verdes con bistec', 'Tallarines en salsa de albahaca con bistec a la parrilla', 'Fondos', 34.00, 25, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (8, 101, 'Arroz chaufa de pollo', 'Arroz salteado estilo chifa con pollo y huevo', 'Fondos', 26.00, 40, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (9, 101, 'Pollo a la brasa (1/4)', 'Cuarto de pollo a la brasa con papas fritas y ensalada', 'Fondos', 24.00, 50, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (10, 101, 'Sopa criolla', 'Sopa de carne con fideos, huevo y leche', 'Sopas', 20.00, 30, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (11, 101, 'Chicha morada (jarra)', 'Jarra de chicha morada de 1 litro', 'Bebidas', 18.00, 20, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (12, 101, 'Inca Kola 500 ml', 'Gaseosa personal', 'Bebidas', 5.00, 100, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (13, 101, 'Suspiro limeño', 'Postre de manjar blanco con merengue al oporto', 'Postres', 14.00, 20, 'S');
INSERT INTO PLATO (id_plato, id_empleado, nombre, descripcion, categoria, precio, stock, disponible)
VALUES (14, 101, 'Picarones', 'Buñuelos de zapallo y camote con miel de chancaca', 'Postres', 12.00, 0, 'N');

-- ============================================================
-- 7. ORDEN_COMPRA
-- ============================================================
INSERT INTO ORDEN_COMPRA (id_orden, id_empleado, id_proveedor, fecha, estado, total)
VALUES (5001, 101, 1, DATE '2025-11-24', 'RECIBIDA', 168.00);
INSERT INTO ORDEN_COMPRA (id_orden, id_empleado, id_proveedor, fecha, estado, total)
VALUES (5002, 102, 2, DATE '2025-11-25', 'RECIBIDA', 258.00);
INSERT INTO ORDEN_COMPRA (id_orden, id_empleado, id_proveedor, fecha, estado, total)
VALUES (5003, 101, 3, DATE '2025-11-26', 'RECIBIDA', 85.00);
INSERT INTO ORDEN_COMPRA (id_orden, id_empleado, id_proveedor, fecha, estado, total)
VALUES (5004, 102, 4, DATE '2025-11-27', 'RECIBIDA', 184.60);
INSERT INTO ORDEN_COMPRA (id_orden, id_empleado, id_proveedor, fecha, estado, total)
VALUES (5005, 101, 5, DATE '2025-11-27', 'RECIBIDA', 105.60);
INSERT INTO ORDEN_COMPRA (id_orden, id_empleado, id_proveedor, fecha, estado, total)
VALUES (5006, 101, 1, DATE '2025-11-28', 'PENDIENTE', 462.50);

-- ============================================================
-- 8. DETALLE_ORDEN_COMPRA
-- ============================================================
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5001, 1, 8.00, 18.50, 148.00);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5001, 8, 5.00, 4.00, 20.00);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5002, 2, 10.00, 9.80, 98.00);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5002, 3, 5.00, 32.00, 160.00);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5003, 5, 20.00, 2.20, 44.00);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5003, 6, 8.00, 3.00, 24.00);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5003, 7, 2.00, 8.50, 17.00);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5004, 4, 20.00, 3.80, 76.00);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5004, 9, 10.00, 7.50, 75.00);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5004, 10, 8.00, 4.20, 33.60);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5005, 12, 48.00, 2.20, 105.60);
INSERT INTO DETALLE_ORDEN_COMPRA (id_orden, id_insumo, cantidad, precio_unitario, subtotal)
VALUES (5006, 1, 25.00, 18.50, 462.50);

-- ============================================================
-- 9. PEDIDO
-- ============================================================
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1001, 2, 105, TIMESTAMP '2025-11-24 12:20:00', 'SALON', 4, 'PAGADO', 130.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1002, 1, 105, TIMESTAMP '2025-11-24 12:45:00', 'SALON', 7, 'PAGADO', 58.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1003, 3, 105, TIMESTAMP '2025-11-24 13:10:00', 'SALON', 2, 'PAGADO', 68.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1004, 5, 104, TIMESTAMP '2025-11-24 13:30:00', 'DELIVERY', NULL, 'ENTREGADO', 113.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1005, 1, 105, TIMESTAMP '2025-11-24 14:00:00', 'SALON', 5, 'PAGADO', 76.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1006, 4, 105, TIMESTAMP '2025-11-25 12:15:00', 'SALON', 3, 'PAGADO', 96.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1007, 7, 105, TIMESTAMP '2025-11-25 12:40:00', 'SALON', 10, 'PAGADO', 232.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1008, 1, 104, TIMESTAMP '2025-11-25 13:15:00', 'LLEVAR', NULL, 'PAGADO', 58.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1009, 6, 104, TIMESTAMP '2025-11-25 13:40:00', 'DELIVERY', NULL, 'ENTREGADO', 88.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1010, 8, 105, TIMESTAMP '2025-11-25 14:10:00', 'SALON', 6, 'PAGADO', 118.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1011, 9, 105, TIMESTAMP '2025-11-26 12:25:00', 'SALON', 1, 'PAGADO', 72.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1012, 1, 105, TIMESTAMP '2025-11-26 13:05:00', 'SALON', 8, 'PAGADO', 41.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1013, 10, 104, TIMESTAMP '2025-11-26 13:20:00', 'DELIVERY', NULL, 'ENTREGADO', 105.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1014, 2, 105, TIMESTAMP '2025-11-26 13:50:00', 'SALON', 4, 'PAGADO', 126.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1015, 1, 104, TIMESTAMP '2025-11-26 14:15:00', 'LLEVAR', NULL, 'PAGADO', 39.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1016, 3, 105, TIMESTAMP '2025-11-27 12:10:00', 'SALON', 2, 'PAGADO', 74.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1017, 7, 105, TIMESTAMP '2025-11-27 12:50:00', 'SALON', 9, 'PAGADO', 237.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1018, 4, 104, TIMESTAMP '2025-11-27 13:25:00', 'DELIVERY', NULL, 'ENTREGADO', 108.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1019, 5, 105, TIMESTAMP '2025-11-27 13:55:00', 'SALON', 3, 'PAGADO', 74.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1020, 1, 105, TIMESTAMP '2025-11-27 14:20:00', 'SALON', 5, 'PAGADO', 29.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1021, 8, 105, TIMESTAMP '2025-11-28 12:30:00', 'SALON', 6, 'EN PREPARACION', 56.00);
INSERT INTO PEDIDO (id_pedido, id_cliente, id_empleado, fecha_hora, tipo_pedido, mesa, estado, total)
VALUES (1022, 6, 104, TIMESTAMP '2025-11-28 12:50:00', 'DELIVERY', NULL, 'EN CAMINO', 70.00);

-- ============================================================
-- 10. DETALLE_PEDIDO
-- ============================================================
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1001, 1, 2, 38.00, 76.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1001, 4, 1, 36.00, 36.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1001, 11, 1, 18.00, 18.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1002, 9, 2, 24.00, 48.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1002, 12, 2, 5.00, 10.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1003, 5, 1, 30.00, 30.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1003, 6, 1, 28.00, 28.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1003, 12, 2, 5.00, 10.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1004, 4, 2, 36.00, 72.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1004, 8, 1, 26.00, 26.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1004, 12, 3, 5.00, 15.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1005, 3, 1, 28.00, 28.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1005, 7, 1, 34.00, 34.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1005, 13, 1, 14.00, 14.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1006, 1, 1, 38.00, 38.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1006, 10, 2, 20.00, 40.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1006, 11, 1, 18.00, 18.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1007, 4, 3, 36.00, 108.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1007, 5, 2, 30.00, 60.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1007, 11, 2, 18.00, 36.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1007, 13, 2, 14.00, 28.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1008, 9, 2, 24.00, 48.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1008, 12, 2, 5.00, 10.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1009, 6, 2, 28.00, 56.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1009, 2, 1, 22.00, 22.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1009, 12, 2, 5.00, 10.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1010, 1, 2, 38.00, 76.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1010, 3, 1, 28.00, 28.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1010, 13, 1, 14.00, 14.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1011, 8, 2, 26.00, 52.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1011, 10, 1, 20.00, 20.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1012, 4, 1, 36.00, 36.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1012, 12, 1, 5.00, 5.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1013, 9, 3, 24.00, 72.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1013, 11, 1, 18.00, 18.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1013, 12, 3, 5.00, 15.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1014, 1, 1, 38.00, 38.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1014, 5, 2, 30.00, 60.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1014, 13, 2, 14.00, 28.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1015, 7, 1, 34.00, 34.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1015, 12, 1, 5.00, 5.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1016, 6, 2, 28.00, 56.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1016, 11, 1, 18.00, 18.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1017, 1, 3, 38.00, 114.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1017, 4, 3, 36.00, 108.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1017, 12, 3, 5.00, 15.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1018, 3, 2, 28.00, 56.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1018, 8, 2, 26.00, 52.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1019, 2, 1, 22.00, 22.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1019, 7, 1, 34.00, 34.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1019, 11, 1, 18.00, 18.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1020, 9, 1, 24.00, 24.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1020, 12, 1, 5.00, 5.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1021, 4, 1, 36.00, 36.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1021, 10, 1, 20.00, 20.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1022, 5, 2, 30.00, 60.00, NULL);
INSERT INTO DETALLE_PEDIDO (id_pedido, id_plato, cantidad, precio_unitario, subtotal, observaciones)
VALUES (1022, 12, 2, 5.00, 10.00, NULL);
-- Observaciones de ejemplo
UPDATE DETALLE_PEDIDO SET observaciones = 'Sin ají' WHERE id_pedido = 1001 AND id_plato = 4;
UPDATE DETALLE_PEDIDO SET observaciones = 'Sin cebolla' WHERE id_pedido = 1001 AND id_plato = 1;
UPDATE DETALLE_PEDIDO SET observaciones = 'Bien cocido' WHERE id_pedido = 1007 AND id_plato = 4;

-- ============================================================
-- 11. ENTREGA (solo pedidos DELIVERY)
-- ============================================================
INSERT INTO ENTREGA (id_pedido, direccion_entrega, hora_salida, hora_llegada, costo_envio)
VALUES (1004, 'Av. Alfonso Ugarte 1120, Cercado de Lima', TIMESTAMP '2025-11-24 13:40:00', TIMESTAMP '2025-11-24 14:10:00', 4.00);
INSERT INTO ENTREGA (id_pedido, direccion_entrega, hora_salida, hora_llegada, costo_envio)
VALUES (1009, 'Jr. Cangallo 455, Cercado de Lima', TIMESTAMP '2025-11-25 13:50:00', TIMESTAMP '2025-11-25 14:15:00', 3.00);
INSERT INTO ENTREGA (id_pedido, direccion_entrega, hora_salida, hora_llegada, costo_envio)
VALUES (1013, 'Av. Brasil 2210, Breña', TIMESTAMP '2025-11-26 13:30:00', TIMESTAMP '2025-11-26 14:05:00', 5.00);
INSERT INTO ENTREGA (id_pedido, direccion_entrega, hora_salida, hora_llegada, costo_envio)
VALUES (1018, 'Av. Abancay 890, Cercado de Lima', TIMESTAMP '2025-11-27 13:35:00', TIMESTAMP '2025-11-27 14:00:00', 3.00);
INSERT INTO ENTREGA (id_pedido, direccion_entrega, hora_salida, hora_llegada, costo_envio)
VALUES (1022, 'Jr. Chiclayo 312, Rímac', TIMESTAMP '2025-11-28 13:00:00', NULL, 4.00);

-- ============================================================
-- 12. CIERRE_DIARIO
-- ============================================================
INSERT INTO CIERRE_DIARIO (id_cierre, id_empleado, fecha, total_ventas, total_compras, ganancia_neta, observaciones)
VALUES (1, 101, DATE '2025-11-24', 445.00, 168.00, 277.00, 'Día regular, sin incidencias');
INSERT INTO CIERRE_DIARIO (id_cierre, id_empleado, fecha, total_ventas, total_compras, ganancia_neta, observaciones)
VALUES (2, 101, DATE '2025-11-25', 592.00, 258.00, 334.00, 'Buena venta al mediodía por pedido corporativo');
INSERT INTO CIERRE_DIARIO (id_cierre, id_empleado, fecha, total_ventas, total_compras, ganancia_neta, observaciones)
VALUES (3, 101, DATE '2025-11-26', 383.00, 85.00, 298.00, 'Caja cuadrada al cierre');
INSERT INTO CIERRE_DIARIO (id_cierre, id_empleado, fecha, total_ventas, total_compras, ganancia_neta, observaciones)
VALUES (4, 101, DATE '2025-11-27', 522.00, 290.20, 231.80, 'Cierre sin diferencias en caja');

COMMIT;

--Roles / Permisos: 

-- 1. Roles de base de datos (uno por tipo de empleado)
-- ------------------------------------------------------------
CREATE ROLE rol_administrador;
CREATE ROLE rol_cocinero;
CREATE ROLE rol_cajero;
CREATE ROLE rol_mesero;

-- Todos pueden iniciar sesión (módulo Seguridad: "Acceso")
GRANT CREATE SESSION TO rol_administrador, rol_cocinero, rol_cajero, rol_mesero;

-- ------------------------------------------------------------
-- 2. ADMINISTRADOR
--    Logística: C, M | Operaciones del día: C | Administración: C, M | Seguridad: C, M
-- ------------------------------------------------------------
-- Logística
GRANT SELECT, INSERT, UPDATE, DELETE ON RESTAURANTE.INSUMO               TO rol_administrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON RESTAURANTE.PROVEEDOR            TO rol_administrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON RESTAURANTE.ORDEN_COMPRA         TO rol_administrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON RESTAURANTE.DETALLE_ORDEN_COMPRA TO rol_administrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON RESTAURANTE.PLATO                TO rol_administrador;
-- Administración y Seguridad
GRANT SELECT, INSERT, UPDATE, DELETE ON RESTAURANTE.EMPLEADO             TO rol_administrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON RESTAURANTE.CIERRE_DIARIO        TO rol_administrador;
GRANT SELECT, INSERT, UPDATE, DELETE ON RESTAURANTE.ROL                  TO rol_administrador;
-- Operaciones del día: solo consulta
GRANT SELECT ON RESTAURANTE.PEDIDO          TO rol_administrador;
GRANT SELECT ON RESTAURANTE.DETALLE_PEDIDO  TO rol_administrador;
GRANT SELECT ON RESTAURANTE.ENTREGA         TO rol_administrador;
GRANT SELECT ON RESTAURANTE.CLIENTE         TO rol_administrador;

-- ------------------------------------------------------------
-- 3. COCINERO
--    Logística: C, M | Operaciones del día: C, M | Administración: sin acceso
-- ------------------------------------------------------------
-- Logística (insumos, compras y platos)
GRANT SELECT, INSERT, UPDATE, DELETE ON RESTAURANTE.INSUMO               TO rol_cocinero;
GRANT SELECT, INSERT, UPDATE         ON RESTAURANTE.ORDEN_COMPRA         TO rol_cocinero;
GRANT SELECT, INSERT, UPDATE         ON RESTAURANTE.DETALLE_ORDEN_COMPRA TO rol_cocinero;
GRANT SELECT, INSERT, UPDATE         ON RESTAURANTE.PLATO                TO rol_cocinero;
GRANT SELECT                         ON RESTAURANTE.PROVEEDOR            TO rol_cocinero;  -- necesario para registrar compras
-- Operaciones del día: ve los pedidos y actualiza solo su estado
GRANT SELECT ON RESTAURANTE.PEDIDO          TO rol_cocinero;
GRANT SELECT ON RESTAURANTE.DETALLE_PEDIDO  TO rol_cocinero;
GRANT UPDATE (estado) ON RESTAURANTE.PEDIDO TO rol_cocinero;

-- ------------------------------------------------------------
-- 4. CAJERO
--    Logística: sin acceso | Operaciones del día: C, M | Administración: sin acceso
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON RESTAURANTE.CLIENTE        TO rol_cajero;
GRANT SELECT, INSERT, UPDATE ON RESTAURANTE.PEDIDO         TO rol_cajero;
GRANT SELECT, INSERT, UPDATE ON RESTAURANTE.DETALLE_PEDIDO TO rol_cajero;
GRANT SELECT, INSERT, UPDATE ON RESTAURANTE.ENTREGA        TO rol_cajero;
GRANT SELECT                 ON RESTAURANTE.PLATO          TO rol_cajero;  -- solo lectura, para armar pedidos

-- ------------------------------------------------------------
-- 5. MESERO
--    Logística: sin acceso | Operaciones del día: C, M (pedidos y estado) | Administración: sin acceso
-- ------------------------------------------------------------
GRANT SELECT, INSERT          ON RESTAURANTE.CLIENTE        TO rol_mesero;
GRANT SELECT, INSERT          ON RESTAURANTE.PEDIDO         TO rol_mesero;
GRANT SELECT, INSERT          ON RESTAURANTE.DETALLE_PEDIDO TO rol_mesero;
GRANT UPDATE (estado)         ON RESTAURANTE.PEDIDO         TO rol_mesero;  -- solo puede cambiar el estado
GRANT SELECT                  ON RESTAURANTE.PLATO          TO rol_mesero;  -- solo lectura, para tomar pedidos

-- ------------------------------------------------------------
-- 6. Usuarios de ejemplo (uno por rol). Cambia las contraseñas.
-- ------------------------------------------------------------
CREATE USER u_admin    IDENTIFIED BY "Cambiar#Admin1";
CREATE USER u_cocinero IDENTIFIED BY "Cambiar#Cocin1";
CREATE USER u_cajero   IDENTIFIED BY "Cambiar#Cajer1";
CREATE USER u_mesero   IDENTIFIED BY "Cambiar#Mesero1";

GRANT rol_administrador TO u_admin;
GRANT rol_cocinero      TO u_cocinero;
GRANT rol_cajero        TO u_cajero;
GRANT rol_mesero        TO u_mesero;