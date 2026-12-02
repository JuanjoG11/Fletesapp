/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MARTES 24 NOVIEMBRE 2026
   Generado: 2026-11-24

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux (AP 25851 + FEP 21306)
     - WFR160   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $200.000 ENTREGA NEGOCIACION, fac AP812881 (AP 25852)
     - EYX091   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000, fac AP815439 (AP 25853 + FEP 21307)
     - SPU120   MANIZALES VILLAMARIA, 1 aux, fac AP815438 (AP 25854)
     - TRK507   MANIZALES VILLAMARIA, 1 aux (AP 25863 25855 + FEP 21308)
     - WEP384   SUPIA, 2 aux (AP 25856 + FEP 21305)
     - TJX795   CHINCHINA, 2 aux (AP 25850 25857 + FEP 21316)
     - WGZ876   SUPIA RIOSUCIO SUPER, 2 aux, ⚠️ precio fijo pendiente confirmar (AP 25847 25886)
     - WFV015   ARMENIA, 2 aux (AP 25806 25835TSS 25877)
     - TRL186   ARMENIA, 1 aux (AP 25879)
     - EQN953   CALARCA, 2 aux, VALOR DE FLETE $700.000 (precio fijo) (AP 25880 25849 + FEP 21310)
     - SXF257   MONTENEGRO PTAPAO, 2 aux, fac AP815590-591 (AP 25881 + FEP 21303)
     - WLS478   TEBAIDA, 1 aux, fac AP813079 (AP 25859 + FEP 21309)
     - WHM896   CIRCASIA, 1 aux (AP 25860 + FEP 21311)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25868)
     - EQY944   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25870)
     - SPQ814   SANTA ROSA, 1 aux (AP 25871 + FEP 21315)
     - WHN317   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25872)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25873)
     - TTL256   PEREIRA-DOSQUEBRADAS, 2 aux (AP 25874)
     - WLC133   PEREIRA-DOSQUEBRADAS, 2 aux (AP 25875)
     - TNH494   CARTAGO, 1 aux (AP 25876)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25882)
     - WTN748   ARGELIA EL CAIRO, 1 aux, VALOR DE FLETE $480.000 (precio fijo) (AP 25883)
     - ERK303   SANTUARIO, 2 aux, fac AP813098-099-100 (AP 25861 + FEP 21312 21313)
     - JVM223   BELEN DE UMBRIA, 2 aux (AP 25845 25862)
     - SQB119   FLEISCHMANN ARMENIA (FEP 21304 21317)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('TJX795'),('WGZ876'),
  ('WFV015'),('TRL186'),('EQN953'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('EQY944'),('SPQ814'),('WHN317'),('PEK019'),
  ('TTL256'),('WLC133'),('TNH494'),('VZD334'),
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
WHERE fecha = '2026-11-24'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 24‑Nov‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux
        AP 25851 | FEP 21306 | T VALOR: 7.323.448 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'SYU652','25851 21306','9552 F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,0,'-',
       7323448,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       66,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $200.000 ENTREGA NEGOCIACION
        precio = tabla + 200.000 | fac AP812881 | AP 25852 | T VALOR: 12.258.476 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'WFR160','25852','9553 PALERMO','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,200000,'ADICIONAL AL FLETE $200.000 ENTREGA DE NEGOCIACION',
       12258476,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 200000,
       52,'AP812881','TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | fac AP815439 | AP 25853 | FEP 21307 | T VALOR: 9.312.318 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'EYX091','25853 21307','9554 MANA F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,60000,'EXTRA $60.000',
       9312318,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       56,'AP815439','TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – SPU120 – MANIZALES VILLAMARIA, 1 aux, fac AP815438
        AP 25854 | T VALOR: 6.283.502 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'SPU120','25854','9555 UNOAC F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       6283502,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       53,'AP815438','TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TRK507 – MANIZALES VILLAMARIA, 1 aux
        AP 25863 25855 | FEP 21308 | T VALOR: 7.657.191 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'TRK507','25863 25855 21308','9556 9550 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,0,'-',
       7657191,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – SUPIA, 2 aux
        AP 25856 | FEP 21305 | T VALOR: 9.220.819 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'WEP384','25856 21305','9557 F','SUPIA','JUAN MANUEL DELGADO NARVAEZ, JOHN EDWAR GIL GOMEZ',2,
       1,0,'-',
       9220819,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SUPIA' LIMIT 1),
       44,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – TJX795 – CHINCHINA, 2 aux
        AP 25850 25857 | FEP 21316 | T VALOR: 9.927.911 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'TJX795','25850 25857 21316','9559 7002 F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       9927911,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 08 – WGZ876 – SUPIA RIOSUCIO SUPER, 2 aux
        ⚠️ precio fijo $625.000 (no está en precios_fletes, mismo valor base que WFV015)
        AP 25847 25886 | T VALOR: 11.923.280 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'WGZ876','25847 25886','9560','SUPIA RIOSUCIO SUPER','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO LASSO',2,
       1,0,'-',
       11923280,625000,
       7,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE ───────────────────────────────────── */

/* 09 – WFV015 – ARMENIA, 2 aux
        AP 25806 25835TSS 25877 | T VALOR: 6.340.730 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'WFV015','25806 25835TSS 25877','9601 7009 TSS','ARMENIA','YEISON DAVID RENDON SOTO, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'-',
       6340730,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       45,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 10 – TRL186 – ARMENIA, 1 aux
        AP 25879 | T VALOR: 5.066.413 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'TRL186','25879','9602','ARMENIA','YERFREY FLORES',1,
       1,0,'-',
       5066413,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 11 – EQN953 – CALARCA, 2 aux, VALOR DE FLETE $700.000 (precio fijo)
        ⚠️ precio fijo $700.000 | AP 25880 25849 | FEP 21310 | T VALOR: 10.782.738 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'EQN953','25880 25849 21310','9603 7008 F','CALARCA','JUAN JOSE CONTRERAS HERNANDEZ, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'VALOR DE FLETE $700.000 ENTREGA DE SUPER',
       10782738,700000,
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQN953' AND v.razon_social='TYM' LIMIT 1;

/* 12 – SXF257 – MONTENEGRO PTAPAO, 2 aux, fac AP815590-591
        AP 25881 | FEP 21303 | T VALOR: 9.464.418 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'SXF257','25881 21303','9604 SUPER F','MONTENEGRO PTAPAO','CESAR AUGUSTO CASTILLO LONDOÑO, GEORGE MICHAEL HIGUITA RESTREPO',2,
       1,0,'-',
       9464418,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1),
       48,'AP815590-591','TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 13 – WLS478 – TEBAIDA, 1 aux, fac AP813079
        AP 25859 | FEP 21309 | T VALOR: 7.006.619 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'WLS478','25859 21309','9605 SUPER F','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
       1,0,'-',
       7006619,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1),
       40,'AP813079','TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 14 – WHM896 – CIRCASIA, 1 aux
        AP 25860 | FEP 21311 | T VALOR: 3.850.456 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'WHM896','25860 21311','9606','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'-',
       3850456,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1),
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 15 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25868 | T VALOR: 7.264.514 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'SMO183','25868','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       7264514,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 16 – EQY944 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25870 | T VALOR: 5.922.813 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'EQY944','25870','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       5922813,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       59,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* 17 – SPQ814 – SANTA ROSA, 1 aux
        AP 25871 | FEP 21315 | T VALOR: 5.348.851 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'SPQ814','25871 21315','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       5348851,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 18 – WHN317 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25872 | T VALOR: 6.524.581 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'WHN317','25872','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       6524581,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 19 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25873 | T VALOR: 6.473.397 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'PEK019','25873','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       6473397,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 20 – TTL256 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 25874 | T VALOR: 8.648.437 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'TTL256','25874','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS, QUEBIN ANDRES LOTERO ZAPATA',2,
       1,0,'-',
       8648437,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       65,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 21 – WLC133 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 25875 | T VALOR: 10.246.035 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'WLC133','25875','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, MARLON MOISES MURILLO RAMIREZ',2,
       1,0,'-',
       10246035,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       68,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 22 – TNH494 – CARTAGO, 1 aux
        AP 25876 | T VALOR: 5.385.636 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'TNH494','25876','9461','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       5385636,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 23 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25882 | T VALOR: 8.737.231 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'VZD334','25882','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,0,'-',
       8737231,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 24 – WTN748 – ARGELIA EL CAIRO, 1 aux, VALOR DE FLETE $480.000 (precio fijo)
        ⚠️ precio fijo $480.000 | AP 25883 | T VALOR: 9.249.881 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'WTN748','25883','7005','ARGELIA EL CAIRO','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'VALOR DE FLETE $480.000',
       9249881,480000,
       33,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 25 – ERK303 – SANTUARIO, 2 aux, fac AP813098-099-100
        AP 25861 | FEP 21312 21313 | T VALOR: 14.231.915 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'ERK303','25861 21312 21313','7006 F','SANTUARIO','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       14231915,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTUARIO' LIMIT 1),
       48,'AP813098-099-100','TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 26 – JVM223 – BELEN DE UMBRIA, 2 aux
        AP 25845 25862 | T VALOR: 9.822.269 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','ALPINA',v.conductor,'JVM223','25845 25862','7007 9451 F','BELEN DE UMBRIA','LUIS CARLOS CADAVID RESTREPO, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       9822269,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BELEN DE UMBRIA' LIMIT 1),
       58,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 27 – SQB119 – FLEISCHMANN ARMENIA
        FEP 21304 21317 | T VALOR: 3.450.497 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-24','Martes','FLEISCHMANN',v.conductor,'SQB119','21304 21317','FLEISCHMANN','ARMENIA','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       3450497,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       39,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-11-24'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('TJX795'),('WGZ876'),
  ('WFV015'),('TRL186'),('EQN953'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('EQY944'),('SPQ814'),('WHN317'),('PEK019'),
  ('TTL256'),('WLC133'),('TNH494'),('VZD334'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-11-24'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
