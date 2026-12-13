CREATE DATABASE IF NOT EXISTS bibliotech;
USE bibliotech;

-- 1. Tabla de usuarios (incluye contrasena en SHA-256 y rol para login/admin)
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    contrasena VARCHAR(128) NULL,
    telefono VARCHAR(15),
    rol VARCHAR(20) NOT NULL DEFAULT 'USUARIO',
    fecha_registro DATE NOT NULL
);

-- 2. Tabla de libros
CREATE TABLE libros (
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    anio INT,
    isbn VARCHAR(20) UNIQUE,
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    correo_registro VARCHAR(150) DEFAULT 'admin@bibliotech.com'
);

-- 3. Tabla de prestamos
CREATE TABLE prestamos (
    id_prestamo INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_libro INT NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_limite DATE NOT NULL,
    fecha_devolucion DATE,
    estado VARCHAR(20) NOT NULL DEFAULT 'Prestado',

    CONSTRAINT fk_prestamos_usuarios
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
        ON DELETE RESTRICT ON UPDATE CASCADE,

    CONSTRAINT fk_prestamos_libros
        FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 4. Tabla de multas
CREATE TABLE multas (
    id_multa INT AUTO_INCREMENT PRIMARY KEY,
    id_prestamo INT NOT NULL,
    dias_retraso INT NOT NULL DEFAULT 0,
    monto DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    estado VARCHAR(20) NOT NULL DEFAULT 'No habilitada',

    CONSTRAINT fk_multas_prestamos
        FOREIGN KEY (id_prestamo) REFERENCES prestamos(id_prestamo)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 5. Tabla de resenas
CREATE TABLE resenas (
    id_resena INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_libro INT NOT NULL,
    correo VARCHAR(255) NOT NULL,
    calificacion TINYINT NOT NULL,
    comentario TEXT NULL,
    fecha TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_resenas_calificacion
        CHECK (calificacion BETWEEN 1 AND 5),

    CONSTRAINT fk_resenas_usuarios
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
        ON DELETE CASCADE ON UPDATE CASCADE,

    CONSTRAINT fk_resenas_libros
        FOREIGN KEY (id_libro) REFERENCES libros(id_libro)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ==========================================
-- DATOS INICIALES DE PRUEBA (11 USUARIOS, 11 LIBROS)
-- ==========================================

INSERT INTO usuarios (nombre, apellido, correo, contrasena, telefono, rol, fecha_registro)
VALUES
    ('Admin', 'BiblioTech', 'admin@bibliotech.com', SHA2('admin123', 256), '6140000000', 'ADMIN', CURDATE()),
    ('Joahn', 'Tarango', 'joahn@bibliotech.com', SHA2('1234', 256), '6141112233', 'USUARIO', CURDATE()),
    ('Sofía', 'Mendoza', 'sofia.mendoza@bibliotech.com', SHA2('sofia2026', 256), '6142223344', 'USUARIO', CURDATE()),
    ('Diego', 'Hernández', 'diego.hernandez@bibliotech.com', SHA2('diego2026', 256), '6143334455', 'USUARIO', CURDATE()),
    ('Valeria', 'Castillo', 'valeria.castillo@bibliotech.com', SHA2('valeria123', 256), '6144445566', 'USUARIO', CURDATE()),
    ('Mateo', 'Reyes', 'mateo.reyes@bibliotech.com', SHA2('mateo123', 256), '6145556677', 'USUARIO', CURDATE()),
    ('Camila', 'Morales', 'camila.morales@bibliotech.com', SHA2('camila123', 256), '6146667788', 'USUARIO', CURDATE()),
    ('Sebastián', 'Ortiz', 'sebastian.ortiz@bibliotech.com', SHA2('sebas123', 256), '6147778899', 'USUARIO', CURDATE()),
    ('Renata', 'Gutiérrez', 'renata.gutierrez@bibliotech.com', SHA2('renata123', 256), '6148889900', 'USUARIO', CURDATE()),
    ('Emiliano', 'Vargas', 'emiliano.vargas@bibliotech.com', SHA2('emi12345', 256), '6149990011', 'USUARIO', CURDATE()),
    ('Natalia', 'Flores', 'natalia.flores@bibliotech.com', SHA2('nat12345', 256), '6141010101', 'USUARIO', CURDATE());

INSERT INTO libros (titulo, autor, categoria, anio, isbn, disponible, correo_registro)
VALUES
    ('Fundamentos de Programación', 'Luis Joyanes Aguilar', 'Programación', 2020, '978-8448198442', FALSE, 'joahn@bibliotech.com'),
    ('Cálculo de una Variable', 'James Stewart', 'Matemáticas', 2018, '978-1305266636', TRUE, 'admin@bibliotech.com'),
    ('Estructuras de Datos en Java', 'Mark Allen Weiss', 'Programación', 2019, '978-0132576277', TRUE, 'joahn@bibliotech.com'),
    ('Matemática Discreta y sus Aplicaciones', 'Kenneth H. Rosen', 'Matemáticas', 2019, '978-1259676512', TRUE, 'sofia.mendoza@bibliotech.com'),
    ('Clean Code', 'Robert C. Martin', 'Ingeniería de Software', 2008, '978-0132350884', TRUE, 'diego.hernandez@bibliotech.com'),
    ('Sistemas Operativos Modernos', 'Andrew S. Tanenbaum', 'Sistemas', 2015, '978-0133591620', TRUE, 'valeria.castillo@bibliotech.com'),
    ('Redes de Computadoras', 'Andrew S. Tanenbaum', 'Redes', 2021, '978-0132126953', TRUE, 'mateo.reyes@bibliotech.com'),
    ('Fundamentos de Bases de Datos', 'Abraham Silberschatz', 'Bases de Datos', 2020, '978-1260084504', TRUE, 'camila.morales@bibliotech.com'),
    ('Introducción a los Algoritmos', 'Thomas H. Cormen', 'Algoritmos', 2022, '978-0262046305', TRUE, 'sebastian.ortiz@bibliotech.com'),
    ('Ingeniería de Software', 'Ian Sommerville', 'Ingeniería de Software', 2017, '978-0133943030', TRUE, 'renata.gutierrez@bibliotech.com'),
    ('Álgebra Lineal y sus Aplicaciones', 'David C. Lay', 'Matemáticas', 2016, '978-0321982384', TRUE, 'emiliano.vargas@bibliotech.com');

INSERT INTO prestamos (id_usuario, id_libro, fecha_prestamo, fecha_limite, fecha_devolucion, estado)
VALUES
    (2, 1, DATE_SUB(CURDATE(), INTERVAL 10 DAY), DATE_SUB(CURDATE(), INTERVAL 3 DAY), NULL, 'Prestado');

INSERT INTO multas (id_prestamo, dias_retraso, monto, estado)
VALUES
    (1, 3, 30.00, 'Pendiente');