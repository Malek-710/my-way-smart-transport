-- ============================================================
--   ENTREPÔT DE DONNÉES - SYSTÈME DE RÉSERVATION
--   Script de création des tables (Schéma en Étoile)
-- ============================================================

-- ============================================================
--   TABLES DE DIMENSION TEMPORELLE
-- ============================================================

CREATE TABLE annee (
    id_annee        INT PRIMARY KEY,
    numero_annee    INT NOT NULL
);

CREATE TABLE trimestre (
    id_trimestre        INT PRIMARY KEY,
    numero_trimestre    INT NOT NULL,
    id_annee            INT NOT NULL,
    FOREIGN KEY (id_annee) REFERENCES annee(id_annee)
);

CREATE TABLE mois (
    id_mois         INT PRIMARY KEY,
    numero_mois     INT NOT NULL,
    nom_mois        VARCHAR(20) NOT NULL,
    id_trimestre    INT NOT NULL,
    FOREIGN KEY (id_trimestre) REFERENCES trimestre(id_trimestre)
);

CREATE TABLE jour (
    id_jour         INT PRIMARY KEY,
    numero_jour     INT NOT NULL,
    nom_de_jour     VARCHAR(20) NOT NULL,
    id_mois         INT NOT NULL,
    FOREIGN KEY (id_mois) REFERENCES mois(id_mois)
);

CREATE TABLE heure (
    id_heure        INT PRIMARY KEY,
    heure_complete  TIME NOT NULL,
    id_jour         INT NOT NULL,
    FOREIGN KEY (id_jour) REFERENCES jour(id_jour)
);

CREATE TABLE Dim_Date (
    id_Date             INT PRIMARY KEY,
    est_weekend         BOOLEAN NOT NULL DEFAULT FALSE,
    est_ferie           BOOLEAN NOT NULL DEFAULT FALSE,
    periode_speciale    VARCHAR(50),
    id_heure            INT NOT NULL,
    FOREIGN KEY (id_heure) REFERENCES heure(id_heure)
);

-- ============================================================
--   DIMENSION EMPLACEMENT
-- ============================================================

CREATE TABLE emplacement (
    id_emplacement  INT PRIMARY KEY,
    ville           VARCHAR(100) NOT NULL,
    region          VARCHAR(100) NOT NULL
);

-- ============================================================
--   DIMENSION UTILISATEUR
-- ============================================================

CREATE TABLE Dim_user (
    id_user             INT PRIMARY KEY,
    Nom_prenom          VARCHAR(150) NOT NULL,
    Email               VARCHAR(150) NOT NULL UNIQUE,
    age                 INT,
    sexe                CHAR(1),
    date_inscription    DATE NOT NULL,
    ville_residence     VARCHAR(100),
    statut_compte       VARCHAR(50),
    categorie           VARCHAR(50),
    id_emplacement      INT NOT NULL,
    FOREIGN KEY (id_emplacement) REFERENCES emplacement(id_emplacement)
);

-- ============================================================
--   DIMENSION PAIEMENT
-- ============================================================

CREATE TABLE Dim_Paiement (
    id_Paiement     INT PRIMARY KEY,
    mode_paiement   VARCHAR(50) NOT NULL,
    statut          VARCHAR(50) NOT NULL
);

-- ============================================================
--   DIMENSION ABONNEMENT
-- ============================================================

CREATE TABLE Dim_Abonnement (
    id_Abonnement       INT PRIMARY KEY,
    type_abonnement     VARCHAR(50) NOT NULL,
    est_promotionnel    BOOLEAN NOT NULL DEFAULT FALSE,
    avantages           TEXT
);

-- ============================================================
--   DIMENSION TRANSPORTEUR
-- ============================================================

CREATE TABLE Dim_Transporteur (
    id_transport    INT PRIMARY KEY,
    nom_operateur   VARCHAR(100) NOT NULL,
    type_operateur  VARCHAR(50),
    capacite        INT
);

-- ============================================================
--   DIMENSION TRAJET
-- ============================================================

CREATE TABLE Dim_Trajet (
    id_Trajet           INT PRIMARY KEY,
    Station_de_depart   VARCHAR(100) NOT NULL,
    Station_d_arrivee   VARCHAR(100) NOT NULL,
    distance_km         DECIMAL(10, 2),
    est_actif           BOOLEAN NOT NULL DEFAULT TRUE,
    points_arret        TEXT,
    id_transport        INT NOT NULL,
    FOREIGN KEY (id_transport) REFERENCES Dim_Transporteur(id_transport)
);

-- ============================================================
--   TABLE DE FAITS : FACT_RESERVATION
-- ============================================================

CREATE TABLE Fact_reservation (
    id_reservation      INT PRIMARY KEY,
    id_user             INT NOT NULL,
    id_trajet           INT NOT NULL,
    id_date             INT NOT NULL,
    id_paiement         INT NOT NULL,
    id_Abonnement       INT,
    nombre_places       INT NOT NULL DEFAULT 1,
    prix_paye           DECIMAL(10, 2) NOT NULL,
    frais_plateforme    DECIMAL(10, 2) NOT NULL DEFAULT 0,

    -- Clés étrangères
    FOREIGN KEY (id_user)       REFERENCES Dim_user(id_user),
    FOREIGN KEY (id_trajet)     REFERENCES Dim_Trajet(id_Trajet),
    FOREIGN KEY (id_date)       REFERENCES Dim_Date(id_Date),
    FOREIGN KEY (id_paiement)   REFERENCES Dim_Paiement(id_Paiement),
    FOREIGN KEY (id_Abonnement) REFERENCES Dim_Abonnement(id_Abonnement)
);

-- ============================================================
--   INDEX POUR OPTIMISER LES PERFORMANCES
-- ============================================================

CREATE INDEX idx_fact_user        ON Fact_reservation(id_user);
CREATE INDEX idx_fact_trajet      ON Fact_reservation(id_trajet);
CREATE INDEX idx_fact_date        ON Fact_reservation(id_date);
CREATE INDEX idx_fact_paiement    ON Fact_reservation(id_paiement);
CREATE INDEX idx_fact_abonnement  ON Fact_reservation(id_Abonnement);
CREATE INDEX idx_trajet_transport ON Dim_Trajet(id_transport);
CREATE INDEX idx_user_empl        ON Dim_user(id_emplacement);
CREATE INDEX idx_date_heure       ON Dim_Date(id_heure);
