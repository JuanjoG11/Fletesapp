/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: LUNES 30 NOVIEMBRE 2026
   Generado: 2026-11-30

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - EYX091   ARANZAZU FILADELFIA, 2 aux, ADICIONAL $180.000 POR EXTRAS PENDIENTES
                (AP 26030 + FEP 21381 | T VALOR: 6.744.029)
     - TJR835   ⚠️ $800.000 POR 10 DÍAS PENDIENTES DE EXTRAS VIAJERAS
                Sin planilla nueva, sin ruta, sin pedidos — pago de deuda.
                Se registra como precio fijo $800.000, valor_ruta=800.000.
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('EYX091'),
  ('TJR835')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM vehiculos v
  WHERE v.placa = prog.placa_programada
    AND v.razon_social = 'TYM'
);

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-11-30'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 30‑Nov‑2026
   ------------------------------------------------- */

/* 01 – EYX091 – ARANZAZU FILADELFIA, 2 aux, ADICIONAL $180.000 POR EXTRAS PENDIENTES
        precio = tabla + 180.000 | AP 26030 | FEP 21381 | T VALOR: 6.744.029 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-30','Lunes','ALPINA',v.conductor,'EYX091','26030 21381','9558 F','ARANZAZU FILADELFIA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO LASSO',2,
       1,180000,'ADICIONAL $180.000 POR EXTRAS PENDIENTES',
       6744029,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARANZAZU FILADELFIA' LIMIT 1) + 180000,
       37,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 02 – TJR835 – JORGE RIVILLAS – PAGO $800.000 POR 10 DÍAS DE EXTRAS VIAJERAS PENDIENTES
        ⚠️ No hay ruta nueva ni planilla — es liquidación de deuda acumulada.
        precio fijo $800.000, valor_ruta=800.000, no_pedidos=0. */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-30','Lunes','ALPINA',v.conductor,'TJR835','-','EXTRAS PENDIENTES','EXTRAS VIAJERAS','NO APLICA',0,
       0,800000,'$800.000 POR 10 DÍAS PENDIENTES DE EXTRAS VIAJERAS',
       800000,800000,
       0,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJR835' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-11-30'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('EYX091'),
  ('TJR835')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-11-30'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
