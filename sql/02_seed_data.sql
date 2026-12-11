-- ============================================================================
-- 02_seed_data.sql
-- Sample Data Population for Retail & Corporate Lending Schema
-- ============================================================================

-- 1. Individual Clients & Legal Representatives
INSERT INTO clienti_fizice VALUES (1, 'Popescu', 'Ion', '0721551711', '5010101123456', 'Timisoara');
INSERT INTO clienti_fizice VALUES (2, 'Ionescu', 'Ana', '0722112529', '6020202123456', 'Taratel');
INSERT INTO clienti_fizice VALUES (3, 'Dumitrescu', 'Gheorghe', '0725337333', '5030303123456', 'Tebea');
INSERT INTO clienti_fizice VALUES (4, 'Marin', 'Elena', '0724444554', '6040404123456', 'Deva');
INSERT INTO clienti_fizice VALUES (5, 'Josan', 'Alex', '0727775460', '5050505123456', 'Brad');
INSERT INTO clienti_fizice VALUES (6, 'Radu', 'Ioana', '0727845339', '6060606123456', 'Hunedoara');

-- 2. Corporate Clients (linked to representatives in clienti_fizice)
INSERT INTO clienti_juridice VALUES (1, 'Alfa SRL', '0721551711', 'RO12345678', 'Timisoara', 1);
INSERT INTO clienti_juridice VALUES (2, 'LVR SRL', '0722112529', 'RO22345678', 'Taratel', 2);
INSERT INTO clienti_juridice VALUES (3, 'VVS SRL', '0725337333', 'RO32345678', 'Tebea', 3);
INSERT INTO clienti_juridice VALUES (4, 'WWS SRL', '0724444554', 'RO42345678', 'Deva', 4);
INSERT INTO clienti_juridice VALUES (5, 'Amiral SRL', '0727775460', 'RO52345678', 'Brad', 5);

-- 3. Issued Loans (Retail & Corporate)
INSERT INTO credite VALUES (1, 1, 'FIZIC',   10000,  24,  200,  8.5, 0);
INSERT INTO credite VALUES (2, 2, 'FIZIC',   17000,  36,  300,  9.0, 0);
INSERT INTO credite VALUES (3, 3, 'FIZIC',    8000,  12,  150,  7.5, 0);
INSERT INTO credite VALUES (4, 1, 'JURIDIC', 90000,  48, 1000, 10.0, 0);
INSERT INTO credite VALUES (5, 2, 'JURIDIC', 100000, 60, 1500, 11.0, 0);
INSERT INTO credite VALUES (6, 3, 'JURIDIC', 35000,  36,  800,  9.5, 0);
INSERT INTO credite VALUES (7, 5, 'FIZIC',   12000,  24,  250,  8.0, 0);

-- 4. Loan Repayments
INSERT INTO plati VALUES (1, 1, TO_DATE('10-01-2026', 'DD-MM-YYYY'),  2000);
INSERT INTO plati VALUES (2, 1, TO_DATE('10-02-2026', 'DD-MM-YYYY'),  1500);
INSERT INTO plati VALUES (3, 2, TO_DATE('15-01-2026', 'DD-MM-YYYY'),  3000);
INSERT INTO plati VALUES (4, 4, TO_DATE('20-01-2026', 'DD-MM-YYYY'), 10000);
INSERT INTO plati VALUES (5, 5, TO_DATE('25-01-2026', 'DD-MM-YYYY'), 12000);
INSERT INTO plati VALUES (6, 6, TO_DATE('01-02-2026', 'DD-MM-YYYY'),  5000);

-- 5. Loan Collaterals
INSERT INTO garantii VALUES (1, 1, 'Autoturism personal',  7000, 'mobil');
INSERT INTO garantii VALUES (2, 2, 'Apartament doua camere', 30000, 'imobil');
INSERT INTO garantii VALUES (3, 4, 'Hala productie',      60000, 'imobil');
INSERT INTO garantii VALUES (4, 4, 'Echipamente productie', 20000, 'mobil');
INSERT INTO garantii VALUES (5, 5, 'CEC bancar',          15000, 'cec');
INSERT INTO garantii VALUES (6, 6, 'Teren intravilan',    25000, 'imobil');
INSERT INTO garantii VALUES (7, 7, 'Motocicleta',          8000, 'mobil');

-- 6. Initial Collateral Summary Population
INSERT INTO garant_comb
SELECT idcredit,
       CASE
           WHEN COUNT(DISTINCT tip) = 1 THEN MIN(tip)
           ELSE 'combinat'
       END AS tip_garantie,
       SUM(suma) AS suma
FROM garantii
GROUP BY idcredit;

COMMIT;
