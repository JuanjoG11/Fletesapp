/* ==========================================================
   🔧 FIX: Corregir razon_social de JVM223 → ALPINA
   ========================================================== */

/* Verificar antes */
SELECT placa, razon_social, conductor, estado_vehiculo
FROM vehiculos
WHERE placa = 'JVM223';

/* Actualizar */
UPDATE vehiculos
SET razon_social = 'ALPINA'
WHERE placa = 'JVM223';

/* Confirmar */
SELECT placa, razon_social, conductor, estado_vehiculo
FROM vehiculos
WHERE placa = 'JVM223';
