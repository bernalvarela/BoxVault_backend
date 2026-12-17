-- =====================================================================
-- V31 - rectificativas del 303 y diferencias descartadas
-- =====================================================================
--
-- Una declaración del 303 que no cuadra con los datos puede acabar de dos
-- formas: se presenta la autoliquidación rectificativa (rectified_on, con el
-- resultado que declaró en rectified_amount) o se decide no corregirla
-- (difference_dismissed_on, con el informe que se aceptó en
-- dismissed_snapshot). En los dos casos deja de avisar.
--
-- Sin BEGIN/COMMIT: la transacción la abre y la cierra Flyway.
-- =====================================================================

ALTER TABLE tax_filings ADD COLUMN IF NOT EXISTS rectified_on DATE;
ALTER TABLE tax_filings ADD COLUMN IF NOT EXISTS rectified_amount NUMERIC(12, 2);
ALTER TABLE tax_filings ADD COLUMN IF NOT EXISTS difference_dismissed_on DATE;
ALTER TABLE tax_filings ADD COLUMN IF NOT EXISTS dismissed_snapshot TEXT;
