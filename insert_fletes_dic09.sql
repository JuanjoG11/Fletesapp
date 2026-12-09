/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MIÉRCOLES 09 DICIEMBRE 2026
   Generado: 2026-12-09

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux, fac FEP1201791 (AP 26293 + FEP | T VALOR: 9.051.506)
     - WFR160   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $100.000 POR SUPER DE OTRO SECTOR (AP 26294 26290 | T VALOR: 11.689.901)
     - EYX091   MANIZALES VILLAMARIA, 1 aux, fac AP829250 (AP 26295 + FEP 21512 | T VALOR: 9.565.220)
     - SPU120   MANIZALES VILLAMARIA, 1 aux, fac FEP1201795 AP829251 (AP 26296 + FEP 21513 | T VALOR: 17.297.178)
     - TRK507   MANIZALES VILLAMARIA, 1 aux (AP 26315 26297 + FEP 21514 | T VALOR: 13.571.781)
     - WEP384   SUPIA, 1 aux, EXTRA $60.000 (AP 26298 + FEP 21503 | T VALOR: 12.555.060)
     - WGZ876   AGUADAS PACORA, 2 aux (AP 26299 | T VALOR: 15.166.868)
     - TJR835   CHINCHINA, 1 aux (AP 26300 + FEP 21509 | T VALOR: 7.937.673)
     - LJS051   SUPIA RIOSUCIO SUPER, 1 aux (AP 26289 | T VALOR: 13.617.597)
     - WFV015   ARMENIA, 2 aux, fac AP829453 (AP 26317 | T VALOR: 8.812.289)
     - TRL186   ARMENIA, 1 aux (AP 26324 26318 | T VALOR: 8.069.374)
     - TTL256   CALARCA, 1 aux (AP 26325 26319 + FEP 21505 | T VALOR: 8.292.460)
     - SXF257   MONTENEGRO PTAPAO, 2 aux, fac AP829455 AP829456 (AP 26320 + FEP 21504 | T VALOR: 11.997.968)
     - WLS478   TEBAIDA, 1 aux (AP 26301 + FEP 21506 | T VALOR: 8.074.431)
     - WHM896   CIRCASIA, 1 aux (AP 26302 | T VALOR: 6.434.279)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26306 | T VALOR: 8.429.322)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26307 | T VALOR: 10.809.253)
     - TMZ674   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26308 | T VALOR: 9.640.905)
     - SPQ814   SANTA ROSA, 1 aux (AP 26309 | T VALOR: 8.660.173)
     - WHN317   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26310 | T VALOR: 8.229.871)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000 (AP 26311 | T VALOR: 10.724.791)
     - LUM993   PEREIRA-DOSQUEBRADAS, 2 aux (AP 26312 | T VALOR: 10.584.646)
     - WLC133   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26313 | T VALOR: 17.196.655)
     - TNH494   CARTAGO, 1 aux, fac AP827957 (AP 26314 + FEP 21501 | T VALOR: 9.181.624)
     - EQY944   PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA PENDIENTE $60.000, fac AP826235 (AP 26321 | T VALOR: 8.401.275)
     - WTN748   ARGELIA EL CAIRO, 1 aux, VALOR DE FLETE $480.000 precio fijo (AP 26322 | T VALOR: 13.472.960)
     - ERK303   SANTUARIO, 2 aux, fac AP827954 AP827955 AP827956 (AP 26303 + FEP 21499 21507 | T VALOR: 17.783.605)
     - JVM223   BELEN DE UMBRIA, 2 aux (AP 26288 26304 | T VALOR: 17.265.503)
     - SQB119   FLEISCHMANN ARMENIA (FEP 21510 | T VALOR: 5.147.750)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('WGZ876'),('TJR835'),('LJS051'),
  ('WFV015'),('TRL186'),('TTL256'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('TMZ674'),('SPQ814'),('WHN317'),('PEK019'),
  ('LUM993'),('WLC133'),('TNH494'),('EQY944'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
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
WHERE fecha = '2026-12-09'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 09‑Dic‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux, fac FEP1201791
        AP 26293 | T VALOR: 9.051.506 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'SYU652','26293','9552 UNOAC F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,0,'-',
       9051506,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       66,'FEP1201791','TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $100.000 POR SUPER DE OTRO SECTOR
        precio = tabla + 100.000 | AP 26294 26290 | T VALOR: 11.689.901 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'WFR160','26294 26290','9553 7001','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,100000,'ADICIONAL $100.000 POR SUPER DE OTRO SECTOR',
       11689901,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 100000,
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 – MANIZALES VILLAMARIA, 1 aux, fac AP829250
        AP 26295 | FEP 21512 | T VALOR: 9.565.220 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'EYX091','26295 21512','9554 MERCAPLAZA F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,0,'-',
       9565220,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       55,'AP829250','TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – SPU120 – MANIZALES VILLAMARIA, 1 aux, fac FEP1201795 AP829251
        AP 26296 | FEP 21513 | T VALOR: 17.297.178 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'SPU120','26296 21513','9555 UNOAC F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       17297178,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       53,'FEP1201795 AP829251','TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TRK507 – MANIZALES VILLAMARIA, 1 aux
        AP 26315 26297 | FEP 21514 | T VALOR: 13.571.781 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'TRK507','26315 26297 21514','9556 9550 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,0,'-',
       13571781,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – SUPIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26298 | FEP 21503 | T VALOR: 12.555.060 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'WEP384','26298 21503','9557','SUPIA','JUAN MANUEL DELGADO NARVAEZ',1,
       1,60000,'EXTRA $60.000',
       12555060,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SUPIA' LIMIT 1) + 60000,
       42,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – WGZ876 – AGUADAS PACORA, 2 aux
        AP 26299 | T VALOR: 15.166.868 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'WGZ876','26299','9558','AGUADAS PACORA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO LASSO',2,
       1,0,'-',
       15166868,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='AGUADAS PACORA' LIMIT 1),
       66,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 08 – TJR835 – CHINCHINA, 1 aux
        AP 26300 | FEP 21509 | T VALOR: 7.937.673 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'TJR835','26300 21509','9559 F','CHINCHINA','BRANDON STEVEN GIL BAEZ',1,
       1,0,'-',
       7937673,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJR835' AND v.razon_social='TYM' LIMIT 1;

/* 09 – LJS051 – SUPIA RIOSUCIO SUPER, 1 aux
        ⚠️ precio fijo $685.000 (patrón dic04 — no existe en precios_fletes)
        AP 26289 | T VALOR: 13.617.597 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'LJS051','26289','9560','SUPIA RIOSUCIO SUPER','CESAR AUGUSTO CASTILLO LONDOÑO',1,
       1,0,'VALOR DE FLETE $685.000',
       13617597,685000,
       9,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LJS051' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE CAFETERO ──────────────────────────── */

/* 10 – WFV015 – ARMENIA, 2 aux, fac AP829453
        AP 26317 | T VALOR: 8.812.289 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'WFV015','26317','9601 LA19','ARMENIA','YEISON DAVID RENDON SOTO, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       8812289,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       52,'AP829453','TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 11 – TRL186 – ARMENIA, 1 aux
        AP 26324 26318 | T VALOR: 8.069.374 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'TRL186','26324 26318','9602 9603','ARMENIA','YERFREY FLORES',1,
       1,0,'-',
       8069374,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       67,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 12 – TTL256 – CALARCA, 1 aux
        AP 26325 26319 | FEP 21505 | T VALOR: 8.292.460 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'TTL256','26325 26319 21505','9603 7008 F','CALARCA','JUAN JOSE CONTRERAS HERNANDEZ',1,
       1,0,'-',
       8292460,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CALARCA' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 13 – SXF257 – MONTENEGRO PTAPAO, 2 aux, fac AP829455 AP829456
        AP 26320 | FEP 21504 | T VALOR: 11.997.968 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'SXF257','26320 21504','9604 SUPER F','MONTENEGRO PTAPAO','JOSE ALEXANDER CONSTAIN PERLAZA, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       11997968,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1),
       54,'AP829455 AP829456','TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 14 – WLS478 – TEBAIDA, 1 aux
        AP 26301 | FEP 21506 | T VALOR: 8.074.431 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'WLS478','26301 21506','9605 F','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
       1,0,'-',
       8074431,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1),
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 15 – WHM896 – CIRCASIA, 1 aux
        AP 26302 | T VALOR: 6.434.279 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'WHM896','26302','9606','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'-',
       6434279,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1),
       45,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 16 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26306 | T VALOR: 8.429.322 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'SMO183','26306','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       8429322,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       40,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 17 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26307 | T VALOR: 10.809.253 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'VZD334','26307','9454','PEREIRA - DOSQUEBRADAS','QUEBIN ANDRES LOTERO ZAPATA',1,
       1,0,'-',
       10809253,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       50,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 18 – TMZ674 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26308 | T VALOR: 9.640.905 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'TMZ674','26308','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       9640905,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       66,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TMZ674' AND v.razon_social='TYM' LIMIT 1;

/* 19 – SPQ814 – SANTA ROSA, 1 aux
        AP 26309 | T VALOR: 8.660.173 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'SPQ814','26309','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       8660173,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       61,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 20 – WHN317 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26310 | T VALOR: 8.229.871 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'WHN317','26310','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       8229871,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       50,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 21 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26311 | T VALOR: 10.724.791 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'PEK019','26311','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,60000,'EXTRA $60.000',
       10724791,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 22 – LUM993 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 26312 | T VALOR: 10.584.646 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'LUM993','26312','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'-',
       10584646,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       60,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LUM993' AND v.razon_social='TYM' LIMIT 1;

/* 23 – WLC133 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26313 | T VALOR: 17.196.655 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'WLC133','26313','9460','PEREIRA - DOSQUEBRADAS','JUAN DAVID RICO SANCHEZ',1,
       1,0,'-',
       17196655,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       66,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 24 – TNH494 – CARTAGO, 1 aux, fac AP827957
        AP 26314 | FEP 21501 | T VALOR: 9.181.624 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'TNH494','26314 21501','9461 PETRO F','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       9181624,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       59,'AP827957','TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 25 – EQY944 – PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA PENDIENTE $60.000, fac AP826235
        precio = tabla + 60.000 | AP 26321 | T VALOR: 8.401.275 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'EQY944','26321','7004 TSS','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,60000,'EXTRA PENDIENTE $60.000',
       8401275,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
       53,'AP826235','TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 26 – WTN748 – ARGELIA EL CAIRO, 1 aux, VALOR DE FLETE $480.000 (precio fijo)
        ⚠️ precio fijo $480.000 | AP 26322 | T VALOR: 13.472.960 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'WTN748','26322','7005','ARGELIA EL CAIRO','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'VALOR DE FLETE $480.000',
       13472960,480000,
       34,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 27 – ERK303 – SANTUARIO, 2 aux, fac AP827954 AP827955 AP827956
        AP 26303 | FEP 21499 21507 | T VALOR: 17.783.605 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'ERK303','26303 21499 21507','7006 SUPER F','SANTUARIO','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       17783605,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTUARIO' LIMIT 1),
       57,'AP827954 AP827955 AP827956','TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 28 – JVM223 – BELEN DE UMBRIA, 2 aux
        AP 26288 26304 | T VALOR: 17.265.503 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','ALPINA',v.conductor,'JVM223','26288 26304','7007 9451 F','BELEN DE UMBRIA','LUIS CARLOS CADAVID RESTREPO, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'-',
       17265503,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BELEN DE UMBRIA' LIMIT 1),
       72,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 29 – SQB119 – FLEISCHMANN ARMENIA
        FEP 21510 | T VALOR: 5.147.750 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-09','Miércoles','FLEISCHMANN',v.conductor,'SQB119','21510','FLEISCHMANN','ARMENIA','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       5147750,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       53,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-12-09'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('WGZ876'),('TJR835'),('LJS051'),
  ('WFV015'),('TRL186'),('TTL256'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('TMZ674'),('SPQ814'),('WHN317'),('PEK019'),
  ('LUM993'),('WLC133'),('TNH494'),('EQY944'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-12-09'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
