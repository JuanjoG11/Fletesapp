/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: LUNES 07 DICIEMBRE 2026
   Generado: 2026-12-07

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - EYX091 (a) ARANZAZU FILADELFIA, 2 aux, Ricardo Pineda
                  (AP 26253 + FEP 9921482 | T VALOR: 7.956.399)
     - TMZ674     PEREIRA TSS, precio fijo $250.000
                  (AP 26267TSS)
     - EYX091 (b) MANIZALES VILLAMARIA, Camilo Cocoma, EXTRA $60.000, fac AP827695
                  (AP 26262 | T VALOR: 4.477.391)
                  ⚠️ Mismo vehículo, segunda ruta del día — se inserta como registro separado
     - WFV015     PEREIRA TSS, precio fijo $300.000
                  (AP 26269TSS)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('EYX091'),
  ('TMZ674'),
  ('WFV015')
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
WHERE fecha = '2026-12-07'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 07‑Dic‑2026
   ------------------------------------------------- */

/* 01 – EYX091 (a) – ARANZAZU FILADELFIA, 2 aux
        AP 26253 | FEP 9921482 | T VALOR: 7.956.399 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-07','Lunes','ALPINA',v.conductor,'EYX091','26253 9921482','9558 F','ARANZAZU FILADELFIA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO LASSO',2,
       1,0,'-',
       7956399,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARANZAZU FILADELFIA' LIMIT 1),
       42,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 02 – TMZ674 – PEREIRA TSS, VALOR DE FLETE $250.000 (precio fijo)
        ⚠️ precio fijo $250.000 | AP 26267TSS */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-07','Lunes','ALPINA',v.conductor,'TMZ674','26267TSS','9455TSS','PEREIRA - DOSQUEBRADAS','NO APLICA',0,
       0,0,'VALOR DE FLETE $250.000',
       250000,250000,
       0,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TMZ674' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 (b) – MANIZALES VILLAMARIA, EXTRA $60.000, fac AP827695
        ⚠️ Segunda ruta del día para EYX091 — Camilo Cocoma
        precio = tabla + 60.000 | AP 26262 | T VALOR: 4.477.391 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-07','Lunes','ALPINA',v.conductor,'EYX091','26262','9554 MERCAPLAZA','MANIZALES VILLAMARIA','NO APLICA',0,
       0,60000,'EXTRA $60.000',
       4477391,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       0,'AP827695','TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – WFV015 – PEREIRA TSS, VALOR DE FLETE $300.000 (precio fijo)
        ⚠️ precio fijo $300.000 | AP 26269TSS */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-07','Lunes','ALPINA',v.conductor,'WFV015','26269TSS','9457TSS','PEREIRA - DOSQUEBRADAS','NO APLICA',0,
       0,0,'VALOR DE FLETE $300.000',
       300000,300000,
       0,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-12-07'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('EYX091'),
  ('TMZ674'),
  ('WFV015')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-12-07'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
