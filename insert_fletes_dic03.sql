/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: JUEVES 3 DICIEMBRE 2026
   Generado: 2026-12-03

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux (AP 26164 + FEP 21414TSS)
     - WFR160   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $300.000 SUPER EXTRARUTA Y NEGOCIACION (AP 26149 26165 + FEP 21439)
     - EYX091   NEIRA, 1 aux, EXTRA $60.000 (AP 26166 + FEP 21438)
     - SPU120   MANIZALES VILLAMARIA, 1 aux (AP 26167 + FEP 21442 21444 21440)
     - TRK507   MANIZALES VILLAMARIA, 1 aux (AP 26168 + FEP 21443)
     - WEP384   RIOSUCIO, 2 aux (AP 26169 + FEP 21426 21447)
     - TJR835   RDA S JOSE BELALCAZAR, 2 aux, VALOR DE FLETE $500.000 (precio fijo) (AP 26170 + FEP 21428 21446)
     - TUL630   CALARCA, sin aux, VALOR DE FLETE $700.000 (precio fijo) (AP 26162 26100)
     - WGZ876   QUIMBAYA, sin aux, VALOR DE FLETE $700.000 (precio fijo), fac AP823422 (AP 26163)
     - WFV015   ARMENIA, 1 aux (AP 26190)
     - TRL186   ARMENIA, 2 aux (AP 26191 + FEP 21451 21449)
     - TTL256   ARMENIA, 1 aux (AP 26192)
     - SXF257   ALCALA ULLOA, 1 aux (AP 26193 + FEP 21448)
     - WLS478   CAICEDONIA, 2 aux (AP 26171 + FEP 21452)
     - WHM896   FILANDIA, 1 aux (AP 26160 26172 + FEP 21431)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26179)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26180 + FEP 21454)
     - TMZ674   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26181)
     - SPQ814   SANTA ROSA, 1 aux, fac AP824635 (AP 26112TSS 26182 + FEP 21460)
     - WHN317   ARABIA ALTAGRACIA, 1 aux (AP 26183 + FEP 21458)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26184)
     - LUM993   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26185)
     - WLC133   PEREIRA, 2 aux (AP 26186)
     - TNH494   CARTAGO, 1 aux, fac AP823443 (AP 26187)
     - EQY944   MARSELLA, 1 aux, EXTRA $60.000 (AP 26194 + FEP 21432 21455)
     - MAT480   CARTAGO 2T, 1 aux, VALOR DE FLETE $700.000 (precio fijo) (AP 26092)
     - WTN748   CARTAGO 2T, 1 aux, fac AP823442 (AP 26195)
     - ERK303   APIA, 2 aux (AP 26173 + FEP 21456 21453)
     - JVM223   VITERBO, 2 aux, ADICIONAL $120.000 EXTRAS PENDIENTES (AP 26159 26174 + FEP 21457)
     - SQB119   FLEISCHMANN PEREIRA-DOSQUEBRADAS (FEP 21459)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('TJR835'),
  ('TUL630'),('WGZ876'),('WFV015'),('TRL186'),('TTL256'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('TMZ674'),('SPQ814'),('WHN317'),('PEK019'),
  ('LUM993'),('WLC133'),('TNH494'),('EQY944'),
  ('MAT480'),('WTN748'),('ERK303'),('JVM223'),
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
WHERE fecha = '2026-12-03'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 03‑Dic‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux
        AP 26164 | FEP 21414TSS | T VALOR: 7.766.361 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'SYU652','26164 21414TSS','9552 F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,0,'-',
       7766361,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       42,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $300.000 ENTREGA SUPER EXTRARUTA Y NEGOCIACION
        precio = tabla + 300.000 | AP 26149 26165 | FEP 21439 | T VALOR: 17.657.931 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'WFR160','26149 26165 21439','9553 7001 F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,300000,'ADICIONAL AL FLETE $300.000 ENTREGA DE SUPER EXTRARUTA Y NEGOCIACION',
       17657931,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 300000,
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 – NEIRA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26166 | FEP 21438 | T VALOR: 9.647.579 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'EYX091','26166 21438','9554 F','NEIRA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,60000,'EXTRA $60.000',
       9647579,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='NEIRA' LIMIT 1) + 60000,
       60,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – SPU120 – MANIZALES VILLAMARIA, 1 aux
        AP 26167 | FEP 21442 21444 21440 | T VALOR: 8.036.439 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'SPU120','26167 21442 21444 21440','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       8036439,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TRK507 – MANIZALES VILLAMARIA, 1 aux
        AP 26168 | FEP 21443 | T VALOR: 6.715.438 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'TRK507','26168 21443','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,0,'-',
       6715438,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – RIOSUCIO, 2 aux
        AP 26169 | FEP 21426 21447 | T VALOR: 21.417.700 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'WEP384','26169 21426 21447','9557 F','RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, CESAR AUGUSTO CASTILLO LONDOÑO',2,
       1,0,'-',
       21417700,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO' LIMIT 1),
       61,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – TJR835 – RDA S JOSE BELALCAZAR, 2 aux, VALOR DE FLETE $500.000 (precio fijo)
        ⚠️ precio fijo $500.000 | AP 26170 | FEP 21428 21446 | T VALOR: 17.032.514 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'TJR835','26170 21428 21446','9559 F','RDA S JOSE BELALCAZAR','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'VALOR DE FLETE $500.000',
       17032514,500000,
       63,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJR835' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE ───────────────────────────────────── */

/* 08 – TUL630 – CALARCA, sin aux, VALOR DE FLETE $700.000 (precio fijo)
        ⚠️ precio fijo $700.000 | AP 26162 26100 | T VALOR: 20.227.304 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'TUL630','26162 26100','7008','CALARCA',NULL,0,
       1,0,'VALOR DE FLETE $700.000',
       20227304,700000,
       3,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TUL630' AND v.razon_social='TYM' LIMIT 1;

/* 09 – WGZ876 – QUIMBAYA, sin aux, VALOR DE FLETE $700.000 (precio fijo), fac AP823422
        ⚠️ precio fijo $700.000 | AP 26163 | T VALOR: 16.184.045 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'WGZ876','26163','7010 N E7001','QUIMBAYA',NULL,0,
       1,0,'VALOR DE FLETE $700.000',
       16184045,700000,
       2,'AP823422','TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 10 – WFV015 – ARMENIA, 1 aux
        AP 26190 | T VALOR: 7.410.639 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'WFV015','26190','9601','ARMENIA','YEISON DAVID RENDON SOTO',1,
       1,0,'-',
       7410639,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       58,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 11 – TRL186 – ARMENIA, 2 aux
        AP 26191 | FEP 21451 21449 | T VALOR: 12.643.757 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'TRL186','26191 21451 21449','9602 F','ARMENIA','YERFREY FLORES, GEORGE MICHAEL HIGUITA RESTREPO',2,
       1,0,'-',
       12643757,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       69,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 12 – TTL256 – ARMENIA, 1 aux
        AP 26192 | T VALOR: 8.644.768 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'TTL256','26192','9603','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ',1,
       1,0,'-',
       8644768,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       67,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 13 – SXF257 – ALCALA ULLOA, 1 aux
        AP 26193 | FEP 21448 | T VALOR: 8.472.421 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'SXF257','26193 21448','9604 F','ALCALA ULLOA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
       1,0,'-',
       8472421,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ALCALA ULLOA' LIMIT 1),
       44,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 14 – WLS478 – CAICEDONIA, 2 aux
        AP 26171 | FEP 21452 | T VALOR: 12.185.799 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'WLS478','26171 21452','9605 F','CAICEDONIA','CHRISTIAN DAVID CAICEDO MONTAÑO, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'-',
       12185799,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAICEDONIA' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 15 – WHM896 – FILANDIA, 1 aux
        AP 26160 26172 | FEP 21431 | T VALOR: 10.867.757 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'WHM896','26160 26172 21431','9606 9600 F','FILANDIA','JOHN EDWAR GIL GOMEZ',1,
       1,0,'-',
       10867757,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='FILANDIA' LIMIT 1),
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 16 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26179 | T VALOR: 6.712.158 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'SMO183','26179','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       6712158,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       45,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 17 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26180 | FEP 21454 | T VALOR: 9.028.590 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'VZD334','26180 21454','9454 F','PEREIRA - DOSQUEBRADAS','QUEBIN ANDRES LOTERO ZAPATA',1,
       1,0,'-',
       9028590,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 18 – TMZ674 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26181 | T VALOR: 8.269.090 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'TMZ674','26181','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       8269090,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       59,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TMZ674' AND v.razon_social='TYM' LIMIT 1;

/* 19 – SPQ814 – SANTA ROSA, 1 aux, fac AP824635
        AP 26112TSS 26182 | FEP 21460 | T VALOR: 6.562.208 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'SPQ814','26112TSS 26182 21460','9456 MERCALOCURA F TSS','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       6562208,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       40,'AP824635','TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 20 – WHN317 – ARABIA ALTAGRACIA, 1 aux
        AP 26183 | FEP 21458 | T VALOR: 10.290.691 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'WHN317','26183 21458','9457 F','ARABIA ALTAGRACIA','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       10290691,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARABIA ALTAGRACIA' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 21 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26184 | T VALOR: 6.422.654 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'PEK019','26184','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       6422654,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 22 – LUM993 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26185 | T VALOR: 7.188.332 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'LUM993','26185','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS',1,
       1,0,'-',
       7188332,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       42,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LUM993' AND v.razon_social='TYM' LIMIT 1;

/* 23 – WLC133 – PEREIRA, 2 aux
        AP 26186 | T VALOR: 7.307.429 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'WLC133','26186','9460','PEREIRA','MARLON MOISES MURILLO RAMIREZ, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       7307429,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA' LIMIT 1),
       46,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 24 – TNH494 – CARTAGO, 1 aux, fac AP823443
        AP 26187 | T VALOR: 9.416.873 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'TNH494','26187','9461 SUPERMISCELANIA','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       9416873,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       53,'AP823443','TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 25 – EQY944 – MARSELLA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26194 | FEP 21432 21455 | T VALOR: 14.163.677 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'EQY944','26194 21432 21455','7004 F','MARSELLA','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,60000,'EXTRA $60.000',
       14163677,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MARSELLA' LIMIT 1) + 60000,
       58,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 26 – MAT480 – CARTAGO 2T, 1 aux, VALOR DE FLETE $700.000 (precio fijo)
        ⚠️ precio fijo $700.000 | AP 26092 | T VALOR: 26.170.015 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'MAT480','26092','9450 N','CARTAGO 2T','JUAN DAVID RICO SANCHEZ',1,
       1,0,'VALOR DE FLETE $700.000',
       26170015,700000,
       1,NULL,'TYM'
FROM vehiculos v WHERE v.placa='MAT480' AND v.razon_social='TYM' LIMIT 1;

/* 27 – WTN748 – CARTAGO 2T, 1 aux, fac AP823442
        AP 26195 | T VALOR: 6.989.563 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'WTN748','26195','7005 MERCAPLAZA','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'-',
       6989563,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1),
       39,'AP823442','TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 28 – ERK303 – APIA, 2 aux
        AP 26173 | FEP 21456 21453 | T VALOR: 12.959.527 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'ERK303','26173 21456 21453','7006 F','APIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       12959527,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='APIA' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 29 – JVM223 – VITERBO, 2 aux, ADICIONAL $120.000 EXTRAS PENDIENTES
        precio = tabla + 120.000 | AP 26159 26174 | FEP 21457 | T VALOR: 15.280.039 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','ALPINA',v.conductor,'JVM223','26159 26174 21457','7007 9451 F','VITERBO','LUIS CARLOS CADAVID RESTREPO, SAMUEL ANDRES ARIAS ARCILA',2,
       1,120000,'ADICIONAL AL FLETE $120.000 EXTRAS PENDIENTES',
       15280039,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='VITERBO' LIMIT 1) + 120000,
       67,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 30 – SQB119 – FLEISCHMANN PEREIRA-DOSQUEBRADAS
        FEP 21459 | T VALOR: 3.763.091 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-03','Jueves','FLEISCHMANN',v.conductor,'SQB119','21459','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       3763091,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       40,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-12-03'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('TJR835'),
  ('TUL630'),('WGZ876'),('WFV015'),('TRL186'),('TTL256'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('TMZ674'),('SPQ814'),('WHN317'),('PEK019'),
  ('LUM993'),('WLC133'),('TNH494'),('EQY944'),
  ('MAT480'),('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-12-03'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
