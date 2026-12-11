-- ============================================================================
-- 04_plsql_triggers.sql
-- Automated PL/SQL Triggers for Collateral Aggregation & Loan Repayment Sync
-- ============================================================================

-- Trigger 1: Automatically recompute aggregated collateral classification
-- ('mobil', 'imobil', 'cec', or 'combinat') whenever `garantii` changes.
CREATE OR REPLACE TRIGGER trg_actualizare_garant_comb
AFTER INSERT OR UPDATE OR DELETE ON garantii
BEGIN
    DELETE FROM garant_comb;

    INSERT INTO garant_comb
    SELECT idcredit,
           CASE
               WHEN COUNT(DISTINCT tip) = 1 THEN MIN(tip)
               ELSE 'combinat'
           END AS tip_garantie,
           SUM(suma) AS suma
    FROM garantii
    GROUP BY idcredit;
END;
/

-- Trigger 2: Automatically recalculate `achitat` (repaid balance) in `credite`
-- whenever payments are inserted, updated, or deleted in `plati`.
CREATE OR REPLACE TRIGGER trg_actualizare_achitat
AFTER INSERT OR UPDATE OR DELETE ON plati
BEGIN
    UPDATE credite c
    SET achitat = (
        SELECT NVL(SUM(p.suma), 0)
        FROM plati p
        WHERE p.idcredit = c.idcredit
    );
END;
/
