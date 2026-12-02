/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: JUEVES 26 NOVIEMBRE 2026
   Generado: 2026-11-26

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux, fac FEP1200841 (AP 25929 + FEP1200841)
     - WFR160   MANIZALES VILLAMARIA, 1 aux (AP 25930 + FEP 21342 21345)
     - EYX091   NEIRA, 1 aux, EXTRA $60.000 (AP 25931 + FEP 21340)
     - SPU120   MANIZALES VILLAMARIA, 1 aux, fac FE01200832 (AP 25932 + FEP 21343)
     - TRK507   MANIZALES VILLAMARIA, 1 aux (AP 25942 25933 + FEP 21339 21344)
     - WEP384   RIOSUCIO, 2 aux (AP 25934 + FEP 21359)
     - TJR835   RDA S JOSE BELALCAZAR, 2 aux (AP 25936 + FEP 21356)
     - WFV015   ARMENIA, 1 aux, EXTRA $60.000 (AP 25908 25957)
     - TRL186   ARMENIA, 1 aux, fac AP815589 (AP 25958 + FEP 21347)
     - EQY944   ARMENIA, 1 aux, fac AP818195 (AP 25959)
     - SXF257   ALCALA ULLOA, 1 aux (AP 25960 + FEP 21352)
     - WLS478   CAICEDONIA, 2 aux (AP 25937 + FEP 21346)
     - WHM896   FILANDIA, 1 aux, EXTRA $60.000 (AP 25926 25938 + FEP 21324)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25948)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000 (AP 25949 + FEP 21330 21351)
     - TTL256   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25950)
     - SPQ814   SANTA ROSA, 1 aux (AP 25951 25927)
     - WHN317   ARABIA ALTAGRACIA, 1 aux (AP 25952 + FEP 21355)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25953)
     - TJX795   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25954)
     - WLC133   PEREIRA, 2 aux (AP 25955)
     - TNH494   CARTAGO, 1 aux, fac AP816944 (AP 25956)
     - WGZ876   MARSELLA, 2 aux, VALOR DE FLETE $350.000 (precio fijo) (AP 25961 + FEP 21350)
     - WTN748   CARTAGO 2T, 1 aux, fac AP816945 (AP 25962)
     - ERK303   APIA, 2 aux (AP 25939 + FEP 21348)
     - JVM223   VITERBO, 1 aux (AP 25940 25925 + FEP 21354)
     - SQB119   FLEISCHMANN PEREIRA-DOSQUEBRADAS (FEP 21360)
     - WEF511   POST-FLEI-ALPINA-FAMI PEREIRA-DOSQUEBRADAS, VALOR DE FLETE $450.000 (precio fijo)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('TJR835'),
  ('WFV015'),('TRL186'),('EQY944'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('TTL256'),('SPQ814'),('WHN317'),('PEK019'),
  ('TJX795'),('WLC133'),('TNH494'),('WGZ876'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119'),('WEF511')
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
WHERE fecha = '2026-11-26'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 26‑Nov‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux, fac FEP1200841
        AP 25929 | FEP1200841 | T VALOR: 5.763.075 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'SYU652','25929 FEP1200841','9552 F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,0,'-',
       5763075,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 1 aux
        AP 25930 | FEP 21342 21345 | T VALOR: 4.808.967 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'WFR160','25930 21342 21345','9553 F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,0,'-',
       4808967,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 – NEIRA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25931 | FEP 21340 | T VALOR: 8.116.401 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'EYX091','25931 21340','9554 F','NEIRA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,60000,'EXTRA $60.000',
       8116401,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='NEIRA' LIMIT 1) + 60000,
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – SPU120 – MANIZALES VILLAMARIA, 1 aux, fac FE01200832
        AP 25932 | FEP 21343 | T VALOR: 5.752.694 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'SPU120','25932 21343','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       5752694,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       54,'FE01200832','TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TRK507 – MANIZALES VILLAMARIA, 1 aux
        AP 25942 25933 | FEP 21339 21344 | T VALOR: 7.278.894 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'TRK507','25942 25933 21339 21344','9556 9550 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,0,'-',
       7278894,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       61,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – RIOSUCIO, 2 aux
        AP 25934 | FEP 21359 | T VALOR: 12.070.965 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'WEP384','25934 21359','9557 F','RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, JOHN EDWAR GIL GOMEZ',2,
       1,0,'-',
       12070965,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – TJR835 – RDA S JOSE BELALCAZAR, 2 aux
        AP 25936 | FEP 21356 | T VALOR: 11.981.350 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'TJR835','25936 21356','9559 F','RDA S JOSE BELALCAZAR','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       11981350,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RDA S JOSE BELALCAZAR' LIMIT 1),
       62,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJR835' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE ───────────────────────────────────── */

/* 08 – WFV015 – ARMENIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25908 25957 | T VALOR: 8.286.544 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'WFV015','25908 25957','9601 7009 LA19','ARMENIA','YEISON DAVID RENDON SOTO',1,
       1,60000,'EXTRA $60.000',
       8286544,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 60000,
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 09 – TRL186 – ARMENIA, 1 aux, fac AP815589
        AP 25958 | FEP 21347 | T VALOR: 5.827.123 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'TRL186','25958 21347','9602 EXITO16 F','ARMENIA','YERFREY FLORES',1,
       1,0,'-',
       5827123,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       59,'AP815589','TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 10 – EQY944 – ARMENIA, 1 aux, fac AP818195
        AP 25959 | T VALOR: 5.363.501 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'EQY944','25959','9603 ANDY','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ',1,
       1,0,'-',
       5363501,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       56,'AP818195','TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* 11 – SXF257 – ALCALA ULLOA, 1 aux
        AP 25960 | FEP 21352 | T VALOR: 6.802.305 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'SXF257','25960 21352','9604 F','ALCALA ULLOA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
       1,0,'-',
       6802305,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ALCALA ULLOA' LIMIT 1),
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 12 – WLS478 – CAICEDONIA, 2 aux
        AP 25937 | FEP 21346 | T VALOR: 8.996.806 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'WLS478','25937 21346','9605 F','CAICEDONIA','CHRISTIAN DAVID CAICEDO MONTAÑO, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'-',
       8996806,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAICEDONIA' LIMIT 1),
       58,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 13 – WHM896 – FILANDIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25926 25938 | FEP 21324 | T VALOR: 9.801.785 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'WHM896','25926 25938 21324','9606 9600 F','FILANDIA','JHON WILSON GIRALDO CARVAJAL',1,
       1,60000,'EXTRA $60.000',
       9801785,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='FILANDIA' LIMIT 1) + 60000,
       38,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 14 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25948 | T VALOR: 6.076.444 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'SMO183','25948','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       6076444,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 15 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25949 | FEP 21330 21351 | T VALOR: 10.291.845 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'VZD334','25949 21330 21351','9454 F','PEREIRA - DOSQUEBRADAS','QUEBIN ANDRES LOTERO ZAPATA',1,
       1,60000,'EXTRA $60.000',
       10291845,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 16 – TTL256 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25950 | T VALOR: 5.135.044 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'TTL256','25950','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       5135044,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 17 – SPQ814 – SANTA ROSA, 1 aux
        AP 25951 25927 | T VALOR: 7.216.333 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'SPQ814','25951 25927','9456 7002','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       7216333,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 18 – WHN317 – ARABIA ALTAGRACIA, 1 aux
        AP 25952 | FEP 21355 | T VALOR: 5.931.567 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'WHN317','25952 21355','9457 F','ARABIA ALTAGRACIA','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       5931567,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARABIA ALTAGRACIA' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 19 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25953 | T VALOR: 4.938.687 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'PEK019','25953','9458','PEREIRA - DOSQUEBRADAS','SAMUEL ANDRES ARIAS ARCILA',1,
       1,0,'-',
       4938687,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       44,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 20 – TJX795 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25954 | T VALOR: 5.684.297 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'TJX795','25954','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS',1,
       1,0,'-',
       5684297,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       44,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 21 – WLC133 – PEREIRA, 2 aux
        AP 25955 | T VALOR: 5.598.507 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'WLC133','25955','9460','PEREIRA','MARLON MOISES MURILLO RAMIREZ, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       5598507,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA' LIMIT 1),
       39,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 22 – TNH494 – CARTAGO, 1 aux, fac AP816944
        AP 25956 | T VALOR: 5.106.155 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'TNH494','25956','9461 SUPERMISCELANIA','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       5106155,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       47,'AP816944','TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 23 – WGZ876 – MARSELLA, 2 aux, VALOR DE FLETE $350.000 (precio fijo)
        ⚠️ precio fijo $350.000 | AP 25961 | FEP 21350 | T VALOR: 8.487.008 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'WGZ876','25961 21350','7004 F','MARSELLA','BRAHIAN STIVEN VALENCIA IGLESIAS, JUAN DAVID RICO SANCHEZ',2,
       1,0,'VALOR DE FLETE $350.000',
       8487008,350000,
       45,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 24 – WTN748 – CARTAGO 2T, 1 aux, fac AP816945
        AP 25962 | T VALOR: 5.999.694 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'WTN748','25962','7005 MERCAPLAZA','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'-',
       5999694,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1),
       41,'AP816945','TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 25 – ERK303 – APIA, 2 aux
        AP 25939 | FEP 21348 | T VALOR: 10.551.292 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'ERK303','25939 21348','7006 F','APIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       10551292,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='APIA' LIMIT 1),
       46,NULL,'TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 26 – JVM223 – VITERBO, 1 aux
        AP 25940 25925 | FEP 21354 | T VALOR: 11.018.168 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','ALPINA',v.conductor,'JVM223','25940 25925 21354','7007 9451 F','VITERBO','LUIS CARLOS CADAVID RESTREPO',1,
       1,0,'-',
       11018168,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='VITERBO' LIMIT 1),
       67,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 27 – SQB119 – FLEISCHMANN PEREIRA-DOSQUEBRADAS
        FEP 21360 | T VALOR: 5.324.732 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','FLEISCHMANN',v.conductor,'SQB119','21360','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       5324732,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* 28 – WEF511 – POST-FLEI-ALPINA-FAMI PEREIRA-DOSQUEBRADAS, VALOR DE FLETE $450.000 (precio fijo)
        ⚠️ precio fijo $450.000 | planillas mixtas | T VALOR: 9.665.544 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-26','Jueves','FLEISCHMANN',v.conductor,'WEF511','9921349 9921361 1200902 815476 5106 815482 815531 25947 25944','POST-FLEI-ALPINA-FAMI','PEREIRA - DOSQUEBRADAS','YUDY BUITRAGO',1,
       1,0,'VALOR DE FLETE $450.000',
       9665544,450000,
       15,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEF511' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-11-26'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('TJR835'),
  ('WFV015'),('TRL186'),('EQY944'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('TTL256'),('SPQ814'),('WHN317'),('PEK019'),
  ('TJX795'),('WLC133'),('TNH494'),('WGZ876'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119'),('WEF511')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-11-26'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
