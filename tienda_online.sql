-- =============================================
-- BASE DE DATOS: tienda_online (ChromeTech)
-- Programación de Software II
-- Tienda en línea de componentes de PC
-- =============================================

CREATE DATABASE IF NOT EXISTS tienda_online;
USE tienda_online;

-- =============================================
-- TABLA: clientes
-- (incluye la columna rol para admin/cliente)
-- =============================================
CREATE TABLE clientes (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    nombre     VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL,
    contrasena VARCHAR(100) NOT NULL,
    telefono   VARCHAR(20),
    rol        VARCHAR(20) DEFAULT 'cliente'
);

-- =============================================
-- TABLA: productos
-- (incluye categoria, imagen y especificaciones)
-- =============================================
CREATE TABLE productos (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    nombre           VARCHAR(100) NOT NULL,
    descripcion      VARCHAR(255),
    precio           DECIMAL(10,2) NOT NULL,
    stock            INT NOT NULL,
    categoria        VARCHAR(50),
    imagen           VARCHAR(255),
    especificaciones TEXT
);

-- =============================================
-- TABLA: pedidos
-- =============================================
CREATE TABLE pedidos (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha      DATE NOT NULL,
    total      DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id)
);

-- =============================================
-- TABLA: detalle_pedidos
-- =============================================
CREATE TABLE detalle_pedidos (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido   INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad    INT NOT NULL,
    precio_unit DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_pedido)   REFERENCES pedidos(id),
    FOREIGN KEY (id_producto) REFERENCES productos(id)
);

-- =============================================
-- TABLA: carrito
-- =============================================
CREATE TABLE carrito (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente  INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad    INT NOT NULL,
    FOREIGN KEY (id_cliente)  REFERENCES clientes(id),
    FOREIGN KEY (id_producto) REFERENCES productos(id)
);

-- =============================================
-- DATOS DE PRUEBA: productos (componentes de PC)
-- =============================================
INSERT INTO productos (nombre, descripcion, precio, stock, categoria, imagen, especificaciones) VALUES
('RTX 4070 Ti', 'Tarjeta gráfica NVIDIA 12GB GDDR6X', 799.99, 15, 'Tarjetas Graficas',
 'https://images.unsplash.com/photo-1591488320449-011701bb6704?w=300',
 'Modelo: RTX 4070 Ti\nMemoria: 12GB GDDR6X\nNúcleos CUDA: 7680\nInterfaz: PCIe 4.0\nSalidas: 3x DisplayPort, 1x HDMI\nConsumo: 285W'),

('Ryzen 7 7800X3D', 'Procesador AMD 8 núcleos para gaming', 449.99, 20, 'Procesadores',
 'https://images.unsplash.com/photo-1555617981-dac3880eac6e?w=300',
 'Modelo: Ryzen 7 7800X3D\nNúcleos: 8 / Hilos: 16\nFrecuencia base: 4.2 GHz\nFrecuencia turbo: 5.0 GHz\nSocket: AM5\nCaché: 96MB L3'),

('Intel Core i7-14700K', 'Procesador Intel 20 núcleos 5.6GHz', 409.99, 18, 'Procesadores',
 'https://images.unsplash.com/photo-1555617981-dac3880eac6e?w=300',
 'Modelo: Intel Core i7-14700K\nNucleos: 20 (8P + 12E)\nHilos: 28\nFrecuencia turbo: 5.6 GHz\nSocket: LGA 1700\nCache: 33MB'),

('Corsair Vengeance 32GB', 'Memoria RAM DDR5 6000MHz (2x16GB)', 129.99, 40, 'Memoria RAM',
 'https://images.unsplash.com/photo-1562976540-1502c2145186?w=300',
 'Modelo: Corsair Vengeance 32GB\nCapacidad: 32GB (2x16GB)\nTipo: DDR5\nVelocidad: 6000MHz\nLatencia: CL36\nRGB: No'),

('Samsung 990 Pro 2TB', 'SSD NVMe M.2 hasta 7450 MB/s', 179.99, 30, 'Almacenamiento',
 'https://images.unsplash.com/photo-1597872200969-2b65d56bd16b?w=300',
 'Modelo: Samsung 990 Pro 2TB\nCapacidad: 2TB\nInterfaz: PCIe 4.0 NVMe M.2\nLectura: 7450 MB/s\nEscritura: 6900 MB/s\nFormato: M.2 2280'),

('NZXT H7 Flow', 'Case ATX media torre con buen flujo de aire', 129.99, 25, 'Cases',
 'https://images.unsplash.com/photo-1587202372775-e229f172b9d7?w=300',
 'Modelo: NZXT H7 Flow\nTipo: Media torre ATX\nVentiladores incluidos: 2\nPanel lateral: Vidrio templado\nSoporte GPU: Hasta 400mm\nBahias: 2x 2.5, 2x 3.5'),

('Corsair RM850x', 'Fuente de poder 850W 80+ Gold modular', 139.99, 22, 'Fuentes',
 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=300',
 'Modelo: Corsair RM850x\nPotencia: 850W\nCertificacion: 80+ Gold\nModular: Totalmente modular\nVentilador: 135mm silencioso\nGarantia: 10 anos'),

('Cooler Master Hyper 212', 'Disipador de aire para CPU', 39.99, 50, 'Enfriamiento',
 'https://images.unsplash.com/photo-1591799264318-7e6ef8ddb7ea?w=300',
 'Modelo: Cooler Master Hyper 212\nTipo: Disipador de aire\nVentilador: 120mm PWM\nAltura: 159mm\nSockets: Intel y AMD\nHeatpipes: 4 de cobre'),

('ASUS ROG B650-E', 'Tarjeta madre AMD AM5 WiFi 6', 289.99, 16, 'Tarjetas Madre',
 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=300',
 'Modelo: ASUS ROG B650-E\nSocket: AM5\nChipset: B650\nMemoria: DDR5 hasta 6400MHz\nWiFi: WiFi 6\nFormato: ATX');

-- =============================================
-- DATOS DE PRUEBA: clientes
-- (king@correo.com es administrador)
-- Contraseña de ejemplo: cámbiala según necesites
-- =============================================
INSERT INTO clientes (nombre, email, contrasena, telefono, rol) VALUES
('Administrador', 'king@correo.com', 'Admin123', '6000-0000', 'admin'),
('Cliente Ejemplo', 'cliente@correo.com', 'Cliente12', '6000-0001', 'cliente');
