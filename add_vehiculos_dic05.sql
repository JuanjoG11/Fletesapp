/* ==========================================================
   🚛 ALTA DE VEHÍCULOS — para fletes del 05 DIC 2026
   Ejecutar ANTES de insert_fletes_dic05.sql
   ========================================================== */

/* -------------------------------------------------
   Verificar si ya existen (diagnóstico)
   ------------------------------------------------- */
SELECT placa, conductor, razon_social
FROM vehiculos
WHERE placa IN ('LJS051','ZMN804')
  AND razon_social = 'TYM';

/* -------------------------------------------------
   Insertar los dos vehículos (solo si no existen)
   ------------------------------------------------- */
INSERT INTO vehiculos (placa, conductor, razon_social)
SELECT v.placa, v.conductor, v.razon_social
FROM (VALUES ('LJS051', 'CARLOS ANDRES GOMEZ VILLA', 'TYM')) AS v(placa, conductor, razon_social)
WHERE NOT EXISTS (SELECT 1 FROM vehiculos WHERE placa = v.placa);

INSERT INTO vehiculos (placa, conductor, razon_social)
SELECT v.placa, v.conductor, v.razon_social
FROM (VALUES ('ZMN804', 'ALEJANDRO VARGAS LONDOÑO', 'TYM')) AS v(placa, conductor, razon_social)
WHERE NOT EXISTS (SELECT 1 FROM vehiculos WHERE placa = v.placa);

/* -------------------------------------------------
   Confirmar el alta
   ------------------------------------------------- */
SELECT placa, conductor, razon_social
FROM vehiculos
WHERE placa IN ('LJS051','ZMN804')
  AND razon_social = 'TYM'
ORDER BY placa;
