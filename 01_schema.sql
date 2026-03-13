use tifosi; 

-- 1) Tables "simples"
CREATE TABLE ingredient (
  id_ingredient INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE focaccia (
  id_focaccia INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE,
  prix DECIMAL(5,2) NOT NULL
);

CREATE TABLE client (
  id_client INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL,
  email VARCHAR(50) NOT NULL UNIQUE,
  code_postal INT NOT NULL
);

CREATE TABLE menu (
  id_menu INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE,
  prix DECIMAL(5,2) NOT NULL
);

CREATE TABLE marque (
  id_marque INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE boisson (
  id_boisson INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(50) NOT NULL UNIQUE,
  id_marque INT NOT NULL,
  CONSTRAINT fk_boisson_marque
    FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
);

-- 2) Tables d'association (relations)
-- focaccia <-> ingredient avec quantite
CREATE TABLE comprend (
  id_focaccia INT NOT NULL,
  id_ingredient INT NOT NULL,
  quantite INT NOT NULL,
  PRIMARY KEY (id_focaccia, id_ingredient),
  CONSTRAINT fk_comprend_focaccia
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia),
  CONSTRAINT fk_comprend_ingredient
    FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
);

-- menu <-> focaccia
CREATE TABLE est_constitue (
  id_menu INT NOT NULL,
  id_focaccia INT NOT NULL,
  PRIMARY KEY (id_menu, id_focaccia),
  CONSTRAINT fk_est_constitue_menu
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu),
  CONSTRAINT fk_est_constitue_focaccia
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
);

-- menu <-> boisson
CREATE TABLE contient (
  id_menu INT NOT NULL,
  id_boisson INT NOT NULL,
  PRIMARY KEY (id_menu, id_boisson),
  CONSTRAINT fk_contient_menu
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu),
  CONSTRAINT fk_contient_boisson
    FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson)
);

-- client <-> menu avec date_achat
CREATE TABLE achete (
  id_client INT NOT NULL,
  id_menu INT NOT NULL,
  date_achat DATE NOT NULL,
  PRIMARY KEY (id_client, id_menu, date_achat),
  CONSTRAINT fk_achete_client
    FOREIGN KEY (id_client) REFERENCES client(id_client),
  CONSTRAINT fk_achete_menu
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
);