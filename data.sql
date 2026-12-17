CREATE DATABASE IF NOT EXISTS  articlemanagement CHARACTER SET utf8mb4;
USE articlemanagement;


 CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(1000) NOT NULL

 );


CREATE TABLE IF NOT EXISTS articles (
    id INT AUTO_INCREMENT PRIMARY key,
    reference VARCHAR(100) NOT NULL UNIQUE,
    nom VARCHAR(100) NOT NULL,
    prix DECIMAL(10,2) NOT NULL CHECK (prix>0),
    quantite INT NOT NULL CHECK (quantite>=0),
    description VARCHAR(1000) NOT NULL,
    date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    categorie_id INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categories(id)

);




INSERT IGNORE INTO categories (id,nom,description) VALUES

(1,'Informatique', 'ordinateurs, clavier,souries,accessoires,...'),
(2,'Bureautique', 'cahiers, stylos et frornitures de bureau'),
(3,'Mobilier', 'chaise ,bureau,armoires,...'),
(4,'Telephonie', 'smartfones,chargeurs,ecouteurs,...')

;

INSERT IGNORE INTO categories (id,nom,description) VALUES
(5,'sinquiemcategorie', 'autre produit')
;


INSERT IGNORE INTO articles  (reference,nom,description,prix,quantite,categorie_id) VALUES

("inf-001","ordinateur","computer de travail",10000,45,(select id from categories where  nom="Informatique" )),
("inf-002","écrant","une ecrant extern de ordinateur",1000,30,(select id  from categories where  nom="Informatique" )),
("inf-003","clavier","ecrir facilment à votre pc",500,85,(select id from categories where  nom="Informatique" )),
("inf-004","disque","stocker votre fichier ",200,120,(select id from categories where  nom="Informatique" )),

("bur-001","impremant laser","impremant de documment ",2000,20,(select id from categories where  nom="Bureautique" )),
("bur-002","Ramette papier ","je sais pas ",600,12,(select id from categories where  nom="Bureautique" )),
("bur-003","destructeur de documment ","Débarrassez-vous de vos documents inutiles.",800,50,(select id from categories where  nom="Bureautique" )),
("bur-004","a grafuse ","....... ",150,120,(select id from categories where  nom="Bureautique" )),

("mob-001","bureau ","travaille avec confort  ",1500,40,(select id  from categories where  nom="Mobilier" )),
("mob-002","chaise  ","S'asseoir confortablement",600,120,(select id  from categories where  nom="Mobilier" )),
("mob-003","armoire de rangement  ","je sais pas  ",170,12,(select id from categories where  nom="Mobilier" )),
("mob-004","cassion 3 trtoire ","je sais pas",15,111,(select id from categories where  nom="Mobilier" )),

("tel-001","Telephone fix ip ","conatcter avec les autre à votre maison ",1000,111,(select id from categories where  nom="Telephonie" )),
("tel-002","smartphone ","comunaction, Information, et amusant",4000,101,(select id from categories where  nom="Telephonie" )),
("tel-003","casque ","ecouter a les audios avec bien sound ",1000,150,(select id from categories where  nom="Telephonie" )),
("tel-004","chargeur rapide","charger votre phone rapidment ",200,200,(select id from categories where  nom="Telephonie" )),


("aut-001","lamp","description description ",200,200,(select id from categories where  nom="sinquiemcategorie" )),
("aut-002","tableu blanche ","description description ",200,200,(select id from categories where  nom="sinquiemcategorie" )),
("aut-003","machin de cofé ","description descriptiont ",200,200,(select id from categories where  nom="sinquiemcategorie" )),
("aut-004","badge port-cart","description description ",200,200,(select id from categories where  nom="sinquiemcategorie" ));


-- CRUDE DE CATEGORIES


INSERT IGNORE INTO categories (id,nom,description) VALUES
(6,'autre', 'test test test test')
;


SELECT  *FROM categories WHERE id =1;


UPDATE categories SET nom="info",description="new description" where id=1;


DELETE FROM categories WHERE id NOT IN (SELECT categorie_id FROM articles);




-- CRUD DES ARTICLES




INSERT IGNORE INTO articles  (reference,nom,description,prix,quantite,categorie_id) VALUES

("inf-005","webcame","petite camera pour facilier la comunaction",700,45,(select id from categories where  nom="Telephonie" ))
;

select nom,description,prix,quantite from articles where id=15;

UPDATE articles SET prix= 650,quantite=30 where id = 241;

DELETE from articles where id = 241;





SELECT art.nom, art.prix, c.nom AS categorie
FROM articles AS art
INNER JOIN categories AS c ON art.categorie_id = c.id;



SELECT *FROM articles where categorie_id= (SELECT id from categories where nom = "info");

SELECT *FROM articles WHERE prix between 100 and 500;






INSERT IGNORE INTO articles  (reference,nom,description,prix,quantite,categorie_id) VALUES


("inf-006","article0","test test test test test ",755,0,(select id from categories where  nom="Telephonie" )),
("inf-007","article1","hhhhhhhhhhhhhhhhhh",150,0,(select id from categories where  nom="Telephonie" ))
;




SELECT *FROM articles WHERE quantite=0;


select *from articles where nom like "%ord%";


SELECT *from articles ORDER BY prix ASC limit 5;




SELECT c.nom AS  categories ,COUNT(arti.id) AS total
FROM categories AS c
LEFT JOIN articles as arti ON arti.categorie_id =c.id  GROUP BY c.id,c.nom;






SELECT c.nom AS  categories ,SUM(arti.prix)/ COUNT(arti.id) AS moyenne FROM categories AS c

LEFT JOIN articles as arti ON arti.categorie_id =c.id  GROUP BY c.id,c.nom;





SELECT c.nom AS  categories ,SUM(arti.prix*arti.quantite)AS stocktatal FROM categories AS c

LEFT JOIN articles as arti ON arti.categorie_id =c.id  GROUP BY c.id,c.nom;



SELECT c.nom AS categorie, COUNT(a.id) AS total_articles FROM categories c

JOIN articles a ON a.categorie_id = c.id GROUP BY c.id, c.nom  HAVING COUNT(a.id)  >3;









