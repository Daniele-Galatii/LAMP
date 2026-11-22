CREATE DATABASE IF NOT EXISTS digital_twin;
USE digital_twin;

CREATE TABLE IF NOT EXISTS ponte (
    id_ponte INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    localita VARCHAR(100),
    anno_costruzione INT
);

CREATE TABLE IF NOT EXISTS sensore (
    id_sensore INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL,
    posizione VARCHAR(100),
    data_installazione DATE,
    id_ponte INT NOT NULL,
    FOREIGN KEY (id_ponte) REFERENCES ponte(id_ponte)
);

CREATE TABLE IF NOT EXISTS misurazione (
    id_misurazione INT AUTO_INCREMENT PRIMARY KEY,
    valore DECIMAL(10,2) NOT NULL,
    data_ora DATETIME NOT NULL,
    unita_misura VARCHAR(20),
    id_sensore INT NOT NULL,
    FOREIGN KEY (id_sensore) REFERENCES sensore(id_sensore)
);

CREATE TABLE IF NOT EXISTS manutenzione (
    id_manutenzione INT AUTO_INCREMENT PRIMARY KEY,
    data_intervento DATE NOT NULL,
    descrizione VARCHAR(255),
    costo DECIMAL(10,2),
    id_ponte INT NOT NULL,
    FOREIGN KEY (id_ponte) REFERENCES ponte(id_ponte)
);
