/* ==========================================================
   🔧 FIX: SQB119 – LUNES 23 NOVIEMBRE 2026
   Problema: población 'FLEISCHMANN S/ROSA-D/BRADAS' no existe
             en precios_fletes → precio quedó NULL.
   Corrección: actualizar a población correcta 'PEREIRA - DOSQUEBRADAS'
               y rellenar el precio desde la tabla.
   ========================================================== */

UPDATE fletes
SET poblacion = 'PEREIRA - DOSQUEBRADAS',
    precio    = (SELECT precio FROM precios_fletes
                 WHERE lista_id = 'FLEISCHMANN'
                   AND UPPER(poblacion) = 'PEREIRA - DOSQUEBRADAS'
                 LIMIT 1)
WHERE fecha    = '2026-11-23'
  AND placa    = 'SQB119'
  AND proveedor = 'FLEISCHMANN';

/* Verificación */
SELECT fecha, placa, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-11-23'
  AND placa = 'SQB119';
