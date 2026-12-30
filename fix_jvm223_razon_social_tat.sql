/* ==========================================================
   🔧 FIX: Corregir razon_social de JVM223 → TAT
   ========================================================== */

UPDATE vehiculos
SET razon_social = 'TAT'
WHERE placa = 'JVM223';

/* Confirmar */
SELECT placa, razon_social, conductor, estado_vehiculo
FROM vehiculos
WHERE placa = 'JVM223';
