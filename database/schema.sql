-- Active l'extension pour générer des UUIDs (optionnel si vous préférez des identifiants non prédictibles)
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Création d'un type ENUM pour le sexe biologique / genre administratif
CREATE TYPE genre_enum AS ENUM ('M', 'F', 'Autre');

CREATE TABLE patients (
    -- Clé primaire (UUID v4 recommandé en milieu médical pour éviter l'énumération séquentielle)
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    
    -- Informations d'identité
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    date_naissance DATE NOT NULL,
    genre genre_enum NOT NULL,
    
    -- Numéro d'identification unique (ex: numéro de sécurité sociale / NIR)
    numero_identification VARCHAR(30) UNIQUE,
    
    -- Coordonnées
    telephone VARCHAR(20) NOT NULL,
    email VARCHAR(255) UNIQUE,
    adresse TEXT,
    code_postal VARCHAR(10),
    ville VARCHAR(100),
    
    -- Contact d'urgence
    contact_urgence_nom VARCHAR(150),
    contact_urgence_telephone VARCHAR(20),
    
    -- Informations médicales de base
    groupe_sanguin VARCHAR(5), -- ex: 'A+', 'O-', etc.
    antecedents_medicaux TEXT,
    allergies TEXT,
    
    -- Métadonnées & Audit
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at TIMESTAMP WITH TIME ZONE DEFAULT NULL,
);

-- Index pour optimiser les recherches fréquentes dans le CRUD
CREATE INDEX idx_patients_nom_prenom ON patients (nom, prenom);
CREATE INDEX idx_patients_telephone ON patients (telephone);
CREATE INDEX idx_patients_date_naissance ON patients (date_naissance);