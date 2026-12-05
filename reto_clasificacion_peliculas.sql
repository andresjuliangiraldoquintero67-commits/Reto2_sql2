CREATE DATABASE IF NOT EXISTS videoteca;
USE videoteca;

CREATE TABLE IF NOT EXISTS peliculas (
    id  INT AUTO_INCREMENT PRIMARY KEY,  
    titulo VARCHAR(100),   
    edad_recomendada INT      
);

INSERT INTO peliculas (titulo, edad_recomendada)
SELECT * FROM (
    SELECT 'Toy Story' AS titulo,  0 AS edad_recomendada UNION ALL
    SELECT 'Shrek',  7  UNION ALL
    SELECT 'Harry Potter', 12 UNION ALL
    SELECT 'Spider-Man',  13  UNION ALL
    SELECT 'Jumanji', 16 UNION ALL
    SELECT 'Gladiador', 18 UNION ALL
    SELECT 'El Padrino', 18
) AS datos
WHERE NOT EXISTS (SELECT 1 FROM peliculas);

DROP FUNCTION IF EXISTS clasificar_pelicula;

DELIMITER $$

CREATE FUNCTION clasificar_pelicula(p_edad INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    DECLARE v_clasificacion VARCHAR(20);

    IF p_edad < 13 THEN
        SET v_clasificacion = 'Para niños';
    ELSEIF p_edad >= 13 AND p_edad < 18 THEN
        SET v_clasificacion = 'Para adolescentes';
    ELSE
        SET v_clasificacion = 'Para adultos';
    END IF;

    RETURN v_clasificacion;
END$$

DELIMITER ;

SELECT
    titulo,
    clasificar_pelicula(edad_recomendada) AS clasificacion
FROM peliculas
ORDER BY titulo ASC;
