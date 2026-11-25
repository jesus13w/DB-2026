CREATE DATABASE IF NOT EXISTS biblioteca;
USE biblioteca;

CREATE TABLE autores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    pais VARCHAR(50),
    anio_nacimiento INT
)ENGINE=InnoDB;


CREATE TABLE libros (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(200) NOT NULL,
    genero VARCHAR(50),
    anio_publicacion INT,
    autor_id INT,
    FOREIGN KEY (autor_id) REFERENCES autores(id)
)ENGINE=InnoDB;

CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    ciudad VARCHAR(50),
    fecha_registro DATE
)ENGINE=InnoDB;

CREATE TABLE prestamos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuario_id INT,
    libro_id INT,

    fecha_prestamo DATE,
    fecha_devolucion DATE NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (libro_id) REFERENCES libros(id)
)ENGINE=InnoDB;


INSERT INTO autores (nombre, pais, anio_nacimiento) VALUES
('Gabriel García Márquez', 'Colombia', 1927),
('Mario Vargas Llosa', 'Perú', 1936),
('Isabel Allende', 'Chile', 1942),
('Jorge Luis Borges', 'Argentina', 1899),
('Pablo Neruda', 'Chile', 1904);

INSERT INTO libros (titulo, genero, anio_publicacion, autor_id) VALUES
('Cien años de soledad', 'Novela', 1967, 1),
('El amor en los tiempos del cólera', 'Novela', 1985, 1),
('Crónica de una muerte anunciada', 'Novela', 1981, 1),
('La ciudad y los perros', 'Novela', 1963, 2),
('La casa de los espíritus', 'Novela', 1982, 3),
('De amor y de sombra', 'Novela', 1984, 3),
('Ficciones', 'Cuentos', 1944, 4),
('El aleph', 'Cuentos', 1949, 4),
('Veinte poemas de amor', 'Poesía', 1924, 5),
('Cien sonetos de amor', 'Poesía', 1959, 5);

INSERT INTO usuarios (nombre, email, ciudad, fecha_registro) VALUES
('María Fernanda Torres', 'mafe@mail.com', 'Lima', '2024-03-15'),
('Juan Diego Pérez', 'jd.perez@mail.com', 'Bogotá', '2024-05-02'),
('Lucía Ramírez', 'lucia.r@mail.com', 'Santiago', '2024-06-20'),
('Pedro González', 'pedro.g@mail.com', 'Buenos Aires', '2024-08-11'),
('Carla Mendoza', 'carla.m@mail.com', 'Lima', '2024-09-30');

INSERT INTO prestamos (usuario_id, libro_id, fecha_prestamo, fecha_devolucion) VALUES
(1, 1, '2026-10-01', '2026-10-20'),   -- devuelto
(1, 7, '2026-11-05', NULL),           -- aún prestado
(2, 4, '2026-10-15', '2026-11-02'),   -- devuelto
(2, 8, '2026-11-10', NULL),           -- aún prestado
(3, 5, '2026-09-20', '2026-10-05'),   -- devuelto
(3, 6, '2026-11-01', '2026-11-18'),   -- devuelto
(3, 1, '2026-11-20', NULL),           -- aún prestado
(4, 2, '2026-11-08', NULL),           -- aún prestado
(5, 9, '2026-10-25', '2026-11-10');   -- devuelto

SELECT * FROM prestamos;

DESCRIBE prestamos;

SELECT u.nombre, l.titulo, p.fecha_devolucion
FROM prestamos p
INNER JOIN usuarios u ON u.id = p.usuario_id
INNER JOIN libros l ON l.id = p.libro_id
WHERE u.id = 1;


SELECT * FROM usuarios;
SELECT * FROM libros;

DELETE FROM usuarios WHERE id=10

INSERT INTO usuarios (nombre, email, ciudad, fecha_registro) VALUES
('Oscar Wilde', 'oscar.w@gmail.com', 'Colombia', '2024-11-21')





