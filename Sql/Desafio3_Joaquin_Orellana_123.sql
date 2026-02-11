CREATE DATABASE Desafio3_Joaquin_Orellana_123

------ 1 -----

CREATE TABLE Usuarios (
id SERIAL, 
email VARCHAR,
nombre VARCHAR,
apellido VARCHAR,
rol VARCHAR);

INSERT INTO Usuarios (id, email, nombre, apellido, rol) VALUES

(1,'tigre.veloz23@mail.com', 'Tigre', 'Veloz', 'Administrador'),
(2,'aguila.dorada77@mail.com', 'Aguila', 'Dorada', 'usuario'),
(3, 'lobo.astro95@mail.com', 'Lobo', 'Astral', 'usuario'),
(4,'zorro.curioso42@mail.com', 'Zorro', 'Curioso', 'usuario'),
(5, 'delfin.azul10@mail.com', 'Delfin', 'Azul', 'usuario');

Select * From Usuarios

CREATE TABLE Posts(

id SERIAL, 
Titulo VARCHAR(150), 
Contenido TEXT,
Fecha_creacion TIMESTAMP,
Fecha_actualizacion TIMESTAMP,
Destacado BOOLEAN,
Usuario_id BIGINT);

INSERT INTO Posts (id, Titulo, Contenido, Fecha_creacion, Fecha_actualizacion, Destacado, Usuario_id) 
VALUES
(1, 'La velocidad del Tigre', 'Exploramos las habilidades y características que hacen del tigre un depredador rápido y ágil.', '2024-01-01 09:00:00', '2024-01-02 14:30:00', TRUE, 1),
(2, 'La ferocidad del Tigre', 'Un análisis sobre las técnicas de caza y la majestuosidad de los Tigres.', '2024-01-03 11:20:00', '2024-01-04 15:10:00', FALSE, 1),
(3, 'Instintos del Lobo Astral', 'Descubre el comportamiento social y la jerarquía en las manadas de lobos.', '2024-01-05 16:00:00', '2024-01-06 17:45:00', TRUE, 3),
(4, 'La astucia del Zorro Curioso', 'Historias y datos curiosos sobre cómo los zorros se adaptan a diferentes entornos.', '2024-01-07 08:30:00', '2024-01-08 10:00:00', TRUE, 4),
(5, 'El delfín azul: inteligencia en el océano', 'Un estudio sobre la comunicación y la inteligencia de los delfines en la naturaleza.', '2024-01-09 13:50:00', '2024-01-10 18:30:00', FALSE, Null);

Select * From Posts

CREATE TABLE Comentarios(

id SERIAL, 
Contenido TEXT,
Fecha_creacion TIMESTAMP,
Usuario_id BIGINT,
Post_id BIGINT);

INSERT INTO Comentarios VALUES

(1, 'Camuflaje de los tigres', '2024-01-02 09:00:00', 1, 1),
(2, 'Velocidad de los tigres', '2024-01-03 09:00:00', 2, 1),
(3, 'Fuerza de los tigres', '2024-01-04 09:00:00', 3, 1),
(4, 'Ferocidad 1','2024-01-04 11:20:00', 1, 2),
(5, 'Ferocidad 2', '2024-01-05 11:20:00', 2, 2);

Select * From Comentarios

-- 2 -- Cruza los datos de la tabla usuarios y posts, mostrando las siguientes columnas:
--nombre y email del usuario junto al título y contenido del post.

SELECT Usuarios.nombre, Usuarios.email, Posts.titulo, Posts.contenido
FROM Usuarios
INNER JOIN Posts
ON Usuarios.id = Posts.Usuario_id

--3-- Muestra el id, título y contenido de los posts de los administradores.
-- a. El administrador puede ser cualquier id.

SELECT Usuarios.id, Posts.titulo, Posts.contenido
FROM Usuarios
INNER JOIN Posts
ON Usuarios.id = Posts.Usuario_id
WHERE usuarios.rol= 'Administrador'

--4-- Cuenta la cantidad de posts de cada usuario.
-- a. La tabla resultante debe mostrar el id e email del usuario junto con la
--  cantidad de posts de cada usuario.

SELECT Usuarios.id, Usuarios.email, 
COUNT(Posts.id) AS Cantidad_de_posts
FROM Usuarios
LEFT JOIN Posts
ON Usuarios.id = Posts.Usuario_id
GROUP BY Usuarios.id, Usuarios.email
ORDER BY Cantidad_de_posts

--5 -- Muestra el email del usuario que ha creado más posts.
-- a. Aquí la tabla resultante tiene un único registro y muestra solo el email.

SELECT Usuarios.email
FROM Usuarios
INNER JOIN Posts
ON Usuarios.id = Posts.Usuario_id
GROUP BY Usuarios.email
ORDER BY COUNT(Posts.id) DESC
LIMIT 1;

-- 6 -- Muestra la fecha del último post de cada usuario.

SELECT Usuarios.id, Usuarios.email, MAX(Posts.Fecha_creacion) as Ultimo_posts
FROM Usuarios
INNER JOIN Posts
ON Usuarios.id = Posts.Usuario_id
GROUP BY Usuarios.id, Usuarios.email;

-- 7 -- Muestra el título y contenido del post (artículo) con más comentarios.

SELECT Posts.titulo, Posts.contenido
FROM Posts
INNER JOIN Comentarios
ON Posts.id = Comentarios.post_id
GROUP BY Posts.id, Posts.titulo, Posts.contenido
ORDER BY COUNT (Comentarios.id) DESC
LIMIT 1

-- 8 -- Muestra en una tabla el título de cada post, el contenido de cada post y el contenido
-- de cada comentario asociado a los posts mostrados, junto con el email del usuario
--- que lo escribió.

SELECT Posts.titulo, Posts.contenido, Comentarios.contenido as comentarios, usuarios.email
FROM Posts
LEFT JOIN Comentarios 
ON Posts.id = Comentarios.post_id
LEFT JOIN Usuarios 
ON Comentarios.usuario_id = Usuarios.id

-- 9 -- Muestra el contenido del último comentario de cada usuario.

SELECT Usuarios.id, Usuarios.email, Comentarios.contenido as Ultimo_comentarios
FROM Usuarios
JOIN COmentarios 
ON Usuarios.id = Comentarios.usuario_id
WHERE COmentarios.fecha_creacion = (SELECT MAX (fecha_creacion) FROM Comentarios AS sub 
WHERE sub.usuario_id = Usuarios.id) 


-- 10 -- Muestra los emails de los usuarios que no han escrito ningún comentario.

SELECT Usuarios.email
FROM Usuarios
LEFT JOIN Comentarios 
ON Usuarios.id = comentarios.usuario_id
GROUP BY Usuarios.id, Usuarios.email
HAVING COUNT (Comentarios.id) = 0;