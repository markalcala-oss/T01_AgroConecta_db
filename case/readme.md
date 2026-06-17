# INFORME TÉCNICO COMPACTO: BASE DE DATOS AGROCONECTA

**Proyecto:** Plataforma AgroConecta  
**Fase:** Entregable 1 - Modelo Físico Relacional (3FN)  

---

## 1. RESUMEN EJECUTIVO
Se diseñó un modelo de datos centralizado e íntegro bajo la **Tercera Forma Normal (3FN)** para mitigar el uso de registros informales. El sistema optimiza el flujo comercial garantizando un control multifactorial de precios por proveedor y un registro histórico inmutable de ventas.

---

## 2. PUNTOS CLAVE DEL DISEÑO
* **CLIENTE (1) a DIRECCIÓN_CLIENTE (N):** Soportar múltiples locaciones de envío por usuario sin duplicación de identidad.
* **PROVEEDOR_PRODUCTOS (M:N):** Tabla intermedia que maneja el catálogo dinámico; desacopla el precio por cada cruce exacto de agricultor y producto base.
* **DETALLE_PEDIDO:** Preserva el atributo `precio_historico` congelado en la transacción para proteger la contabilidad ante futuras alzas en el catálogo.

---

## 3. ESQUEMA DEL DICCIONARIO DE DATOS

### Capa 1: Maestras Base
* **UBIGEO_REGION:** `id_region` (INT, PK), `nombre_region` (VARCHAR), `departamento` (VARCHAR).
* **CATEGORIA:** `id_categoria` (INT, PK), `nombre_categoria` (VARCHAR), `activo` (TINYINT).
* **UNIDAD_MEDIDA:** `id_unidad` (INT, PK), `nombre_unidad` (VARCHAR), `avreviatura` (VARCHAR).

### Capa 2: Catálogo y Entidades Centrales
* **PRODUCTO_BASE:** `id_producto_base` (INT, PK), `nombre_producto` (VARCHAR), `id_categoria` (INT, FK), `id_unidad` (INT, FK).
* **PROVEEDOR:** `id_proveedor` (INT, PK), `nombre_fundo` (VARCHAR), `nombre_agricultor` (VARCHAR), `ruc` (VARCHAR, UNIQUE), `telefono` (VARCHAR), `id_region` (INT, FK).
* **CLIENTE:** `id_cliente` (INT, PK), `num_documento` (VARCHAR, UNIQUE), `nombres` (VARCHAR), `apellidos` (VARCHAR), `correo` (VARCHAR), `celular` (VARCHAR).
* **DIRECCIÓN_CLIENTE:** `id_direccion` (INT, PK), `id_cliente` (INT, FK), `numero` (INT), `calle` (VARCHAR), `distrito` (VARCHAR), `referencias` (VARCHAR).

### Capa 3: Operación Transaccional
* **PROVEEDOR_PRODUCTOS:** `id_proveedor` (INT, PK, FK), `id_producto_base` (INT, PK, FK), `precio` (DECIMAL).
* **PEDIDO:** `id_pedido` (INT, PK), `id_cliente` (INT, FK), `id_direccion` (INT, FK), `fecha_hora` (DATETIME), `estado` (VARCHAR).
* **DETALLE_PEDIDO:** `id_detalle` (INT, PK), `id_pedido` (INT, FK), `id_proveedor` (INT, FK), `id_producto_base` (INT, FK), `cantidad` (DECIMAL), `precio_historico` (DECIMAL).

---

## 4. INTEGRACIÓN DE REPORTES (JASPERREPORTS)
La base de datos permite la consolidación directa de reportes de pago a productores en Jaspersoft Studio conectando vía JDBC y procesando los subtotales netos agrupados por el `ruc` del proveedor mediante la lógica:
$$\text{Total a Pagar} = \sum (\text{Cantidad} \times \text{Precio Histórico})$$

---

## 5. RETROSPECTIVA TÉCNICA
* **Éxitos:** La división modular en 3 capas limpias facilitó el desarrollo colaborativo y el uso de llaves compuestas brindó consistencia total al catálogo del marketplace.
* **Desafíos:** Ajustar el script DDL respetando la jerarquía estricta de las Llaves Foráneas (FK) y el blindaje de datos mediante reglas de validación `REGEXP`.
* **Aprendizaje:** Capacidad de modelar lógicas transaccionales comerciales complejas orientadas a la consistencia contable y rendimiento de sistemas de reportes profesionales.