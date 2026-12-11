-- ============================================================================
-- 03_reports_queries.sql
-- Financial & Risk Analytical Queries
-- ============================================================================

-- 1. Total Market Exposure by Segment (Retail, Corporate, Overall)
SELECT 'Persoane fizice' AS clienti, SUM(suma) AS plasament
FROM credite
WHERE tip_client = 'FIZIC'
UNION ALL
SELECT 'Persoane juridice' AS clienti, SUM(suma) AS plasament
FROM credite
WHERE tip_client = 'JURIDIC'
UNION ALL
SELECT 'Total' AS clienti, SUM(suma) AS plasament
FROM credite;

-- 2. Available Lending Capital (Initial Capital 1,000,000 - Disbursed + Repaid)
SELECT 'Resurse disponibile' AS descriere,
       1000000 -
       (SELECT SUM(suma) FROM credite) +
       (SELECT NVL(SUM(suma), 0) FROM plati) AS suma
FROM dual;

-- 3. Individuals Holding Both Personal Loans and Loans via Represented Companies
SELECT cf.nume,
       cf.prenume,
       cj.nume AS firma,
       crf.suma AS suma_credit_fizic,
       crj.suma AS suma_credit_firma
FROM clienti_fizice cf
JOIN clienti_juridice cj ON cf.id = cj.id_reprez
JOIN credite crf ON cf.id = crf.idclient AND crf.tip_client = 'FIZIC'
JOIN credite crj ON cj.id = crj.idclient AND crj.tip_client = 'JURIDIC';

-- 4. Active Corporate Borrowers Ordered by Legal Representative
SELECT cj.nume AS firma,
       cj.cui,
       cf.nume AS nume_reprezentant,
       cf.prenume AS prenume_reprezentant,
       c.suma AS suma_creditata,
       c.achitat AS suma_achitata
FROM clienti_juridice cj
JOIN clienti_fizice cf ON cj.id_reprez = cf.id
JOIN credite c ON cj.id = c.idclient AND c.tip_client = 'JURIDIC'
ORDER BY cf.nume, cf.prenume;

-- 5. Backed Loans Grouped by Collateral Count and Total Collateral Value
SELECT idcredit,
       COUNT(idgarantie) AS nr_garantii,
       SUM(suma) AS suma_totala_garantii
FROM garantii
GROUP BY idcredit
ORDER BY nr_garantii;
