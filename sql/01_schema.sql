-- ============================================================================
-- 01_schema.sql
-- Oracle Database 21c Schema: Retail & Corporate Lending Management System
-- Author: Raul Cetean
-- ============================================================================

CREATE TABLE clienti_fizice (
    id      NUMBER(5) PRIMARY KEY,
    nume    VARCHAR2(50) NOT NULL,
    prenume VARCHAR2(50) NOT NULL,
    telefon VARCHAR2(15) UNIQUE,
    cnp     CHAR(13) UNIQUE NOT NULL,
    adresa  VARCHAR2(100) NOT NULL,
    CONSTRAINT chk_cnp_fizice CHECK (LENGTH(cnp) = 13)
);

CREATE TABLE clienti_juridice (
    id        NUMBER(5) PRIMARY KEY,
    nume      VARCHAR2(80) NOT NULL,
    telefon   VARCHAR2(15) UNIQUE,
    cui       VARCHAR2(20) UNIQUE NOT NULL,
    adresa    VARCHAR2(100) NOT NULL,
    id_reprez NUMBER(5) NOT NULL,
    CONSTRAINT fk_reprezentant
        FOREIGN KEY (id_reprez)
        REFERENCES clienti_fizice(id)
);

CREATE TABLE credite (
    idcredit   NUMBER(5) PRIMARY KEY,
    idclient   NUMBER(5) NOT NULL,
    tip_client VARCHAR2(10) NOT NULL,
    suma       NUMBER(12,2) NOT NULL,
    perioada   NUMBER(3) NOT NULL,
    comision   NUMBER(12,2) DEFAULT 0,
    dobanda    NUMBER(5,2) NOT NULL,
    achitat    NUMBER(12,2) DEFAULT 0,
    CONSTRAINT chk_tip_client
        CHECK (tip_client IN ('FIZIC', 'JURIDIC')),
    CONSTRAINT chk_suma_credit
        CHECK (suma > 0),
    CONSTRAINT chk_perioada_credit
        CHECK (perioada > 0),
    CONSTRAINT chk_dobanda_credit
        CHECK (dobanda >= 0),
    CONSTRAINT chk_achitat_credit
        CHECK (achitat >= 0)
);

CREATE TABLE plati (
    idplata    NUMBER(5) PRIMARY KEY,
    idcredit   NUMBER(5) NOT NULL,
    data_plata DATE DEFAULT SYSDATE,
    suma       NUMBER(12,2) NOT NULL,
    CONSTRAINT fk_plati_credite
        FOREIGN KEY (idcredit)
        REFERENCES credite(idcredit),
    CONSTRAINT chk_suma_plata
        CHECK (suma > 0)
);

CREATE TABLE garantii (
    idgarantie NUMBER(5) PRIMARY KEY,
    idcredit   NUMBER(5) NOT NULL,
    descriere  VARCHAR2(100) NOT NULL,
    suma       NUMBER(12,2) NOT NULL,
    tip        VARCHAR2(10) NOT NULL,
    CONSTRAINT fk_garantii_credite
        FOREIGN KEY (idcredit)
        REFERENCES credite(idcredit),
    CONSTRAINT chk_suma_garantie
        CHECK (suma > 0),
    CONSTRAINT chk_tip_garantie
        CHECK (tip IN ('mobil', 'imobil', 'cec'))
);

CREATE TABLE garant_comb (
    idcredit     NUMBER(5) PRIMARY KEY,
    tip_garantie VARCHAR2(10),
    suma         NUMBER(12,2),
    CONSTRAINT fk_garant_comb_credit
        FOREIGN KEY (idcredit)
        REFERENCES credite(idcredit),
    CONSTRAINT chk_tip_garant_comb
        CHECK (tip_garantie IN ('mobil', 'imobil', 'cec', 'combinat'))
);
