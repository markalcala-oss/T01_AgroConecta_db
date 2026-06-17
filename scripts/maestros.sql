USE AgroConecta;

-- =====================================================
-- 1. CARGA DE DATOS: UBIGEO_REGION (15 registros)
-- =====================================================
INSERT INTO UBIGEO_REGION (nombre_region, departamento) VALUES 
('Valle del Mantaro', 'Junín'),
('Valle Sagrado', 'Cusco'),
('Valle de Majes', 'Arequipa'),
('Chao y Virú', 'La Libertad'),
('Huaral', 'Lima'),
('Chanchamayo', 'Junín'),
('San Martín', 'San Martín'),
('Valle de Tambo', 'Arequipa'),
('Oxapampa', 'Pasco'),
('Valle de Nepeña', 'Áncash'),
('Chincha', 'Ica'),
('Pichanaki', 'Junín'),
('Huanta', 'Ayacucho'),
('Valle del Chira', 'Piura'),
('Satipo', 'Junín');

-- =====================================================
-- 2. CARGA DE DATOS: CATEGORIA (15 registros)
-- =====================================================
INSERT INTO CATEGORIA (nombre_categoria, activo) VALUES 
('Tubérculos y Raíces', 1),
('Hortalizas y Verduras', 1),
('Frutas Frescas', 1),
('Legumbres y Granos', 1),
('Hierbas y Aromáticas', 1),
('Cítricos', 1),
('Frutos Secos', 1),
('Hongos y Setas', 1),
('Café y Cacao', 1),
('Ajíes y Pimientos', 1),
('Cereales Andinos', 1),
('Flores Comestibles', 1),
('Plantas Medicinales', 1),
('Especias y Condimentos', 1),
('Productos Orgánicos Certificados', 1);

-- =====================================================
-- 3. CARGA DE DATOS: UNIDAD_MEDIDA (15 registros)
-- =====================================================
INSERT INTO UNIDAD_MEDIDA (nombre_unidad, abreviatura) VALUES 
('Kilogramo', 'Kg'),
('Saco de 50 Kilogramos', 'Saco x 50Kg'),
('Caja de 20 Kilogramos', 'Caja x 20Kg'),
('Atado Mediano', 'Atado'),
('Ciento', 'Ciento'),
('Tonelada Métrica', 'TM'),
('Gramo', 'g'),
('Saco de 25 Kilogramos', 'Saco x 25Kg'),
('Caja de 10 Kilogramos', 'Caja x 10Kg'),
('Jaba Plástica', 'Jaba'),
('Docena', 'Docena'),
('Litro', 'L'),
('Mano (5 unidades)', 'Mano'),
('Paquete Especial', 'Pte'),
('Sarta o Trenza', 'Sarta');