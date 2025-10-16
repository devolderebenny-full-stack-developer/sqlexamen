1:SELECT *
  FROM staff;

SELECT c.city_id, c.city	
  FROM city c;

SELECT *	
  FROM customer c
  WHERE c.active = 1;

SELECT *
  FROM payment p
  WHERE p.payment_date LIKE '%2005-07%';

SELECT r.rental_date
 FROM rental r
 ORDER BY r.rental_date DESC
 LIMIT 15;

SELECT *
  FROM customer c 
  ORDER BY c.last_name ASC , c.first_name ASC
  LIMIT 20;
INSERT INTO language(name,last_update) VALUES
  ('Nederlands',NOW());

INSERT INTO language(name,last_update) VALUES
  ('Nederlands',NOW()),
  ('Spaans',NOW());

SELECT CONCAT(c.first_name,' ',c.last_name ) AS naam , ci.city
  FROM customer c
  LEFT JOIN address a ON c.address_id = a.address_id
  LEFT JOIN city ci ON a.city_id = ci.city_id;

 SELECT s.first_name,s.last_name,a.address
    FROM staff s 
    LEFT JOIN store st ON s.store_id = st.store_id
    LEFT JOIN address a ON st.address_id = a.address_id;

SELECT s.store_id , COUNT(r.rental_id) AS aantal
   FROM store s
   LEFT JOIN inventory i ON s.store_id = i.store_id
   LEFT JOIN rental r on i.inventory_id = r.inventory_id
   WHERE r.rental_date LIKE '%2005%'
   GROUP BY s.store_id;

SELECT c.customer_id, SUM(p.amount) AS totaal 
   FROM customer c 
   LEFT JOIN payment p on c.customer_id =p.customer_id
   GROUP BY c.customer_id
   HAVING  totaal > 100;
CREATE VIEW customer_count AS
   SELECT c.city_id,c.city, COUNT(cu.customer_id) AS aantal_klanten
   FROM city c 
   LEFT JOIN address a ON c.city_id = a.city_id
   LEFT JOIN customer cu ON a.address_id = cu.address_id
   GROUP BY c.city_id

14:#SET @voornaam = "MARY";
#SET @familienaam = "SMITH";
#SET @totaal
#CALL sp_totaal_uitgegeven_door_een_klant(@voornaam, @familienaam, @totaal);
#SELECT @ as totaal_films;



DROP PROCEDURE IF EXISTS sp_totaal_aantal_films_gehuurd;
DELIMITER //
CREATE PROCEDURE sp_totaal_aantal_films_gehuurd(IN p_voornaam VARCHAR(100),IN p_familienaam VARCHAR(100), OUT p_total INT)
BEGIN
	SELECT COUNT(r.rental_id) INTO p_total
    FROM customer c
    LEFT JOIN rental r ON c.customer_id = r.customer_id
    WHERE c.first_name = voornaam AND c.last_name = familienaam
END //

DELIMITER ;

CREATE IF NOT EXISTS projectendb;
USE projectendb;
CREATE TABLE developers(
    developer_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL, 
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);
CREATE TABLE projecten(
    project_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100)
);
CREATE TABLE project_developer(
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    developer_id INT UNSIGNED NOT NULL,
    project_id INT UNSIGNED NOT NULL,
    role VARCHAR(50) NOT NULL,
    CONSTRAINT fk_dv
    FOREIGN KEY (developer_id)
    REFERENCES developers(developer_id_id)
    ON UPDATE RESTRICT
    ON DELETE RESTRICT,
  CONSTRAINT fk_pr
    FOREIGN KEY (project_id)
    REFERENCES projecten(project_id)
    ON UPDATE RESTRICT
    ON DELETE RESTRICT

);