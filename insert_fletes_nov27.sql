/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: VIERNES 27 NOVIEMBRE 2026
   Generado: 2026-11-27

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000 (AP 25968 25971 + FEP 21372)
     - WFR160   MANIZALES VILLAMARIA, 1 aux, fac AP818737 (AP 25972 + FEP 21373)
     - EYX091   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000 (AP 25973 + FEP 21374)
     - SPU120   MANIZALES VILLAMARIA, 1 aux (AP 25974 + FEP 21375)
     - TRK507   MANIZALES VILLAMARIA, 1 aux (AP 25975 + FEP 21376)
     - WEP384   IRRA LA FELISA VER RIOSUCIO, 2 aux, ADICIONAL $200.000 ENTREGA DE SUPER (AP 25966 25976 + FEP 21358)
     - WGZ876   PACORA SALAMINA, 2 aux, ADICIONAL $180.000 ENTREGA EN AGUADAS (AP 25935 25977 + FEP 21357 21362)
     - TJR835   CHINCHINA, 2 aux (AP 25978 + FEP 21369)
     - WFV015   CHINCHINA, sin aux, VALOR DE FLETE $600.000 precio fijo (AP 25967)
     - TUL630   CALARCA, sin aux, VALOR DE FLETE $800.000 precio fijo, fac AP818193 (AP 25969)
     - TJX795   ARMENIA, 2 aux, fac AP818194 (AP 25997)
     - TRL186   ARMENIA, 1 aux (AP 25985 25998)
     - EQY944   CALARCA, 1 aux, fac AP818192 (AP 25999 + FEP 21368)
     - TTL256   MONTENEGRO PTAPAO, 2 aux (AP 26000 + FEP 21353)
     - WLS478   TEBAIDA, 2 aux (AP 25979 25970)
     - EQN953   CIRCASIA, 1 aux, VALOR DE FLETE $550.000 precio fijo (AP 25965 25980 + FEP 21367)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25988)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25989)
     - WHM896   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25950TSS 25990)
     - SPQ814   SANTA ROSA, 1 aux (AP 25991)
     - WHN317   PEREIRA-DOSQUEBRADAS, 1 aux (AP P5119 25992)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25993)
     - LUM993   PEREIRA-DOSQUEBRADAS, 2 aux (AP 25994)
     - WLC133   PEREIRA-DOSQUEBRADAS, 2 aux (AP 25995)
     - TNH494   CARTAGO, 1 aux, EXTRA $60.000, fac AP818228 (AP 25996 + FEP 21378)
     - SXE499   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26001)
     - WTN748   CARTAGO 2T, 1 aux, fac AP818232 (AP 26002)
     - ERK303   LA VIRGINIA, 2 aux, fac AP818229 AP818230 AP818231 (AP 25981 + FEP 21364)
     - JVM223   MISTRATO, 2 aux (AP 25982 25964 + FEP 21377 21365)
     - SQB119   FLEISCHMANN ARMENIA, fac FEP1201069 (FEP 21371)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('WGZ876'),('TJR835'),('WFV015'),
  ('TUL630'),('TJX795'),('TRL186'),('EQY944'),('TTL256'),('WLS478'),('EQN953'),
  ('SMO183'),('VZD334'),('WHM896'),('SPQ814'),('WHN317'),('PEK019'),
  ('LUM993'),('WLC133'),('TNH494'),('SXE499'),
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
WHERE fecha = '2026-11-27'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 27‑Nov‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25968 25971 | FEP 21372 | T VALOR: 6.737.212 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'SYU652','25968 25971 21372','9552 7000 F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,60000,'EXTRA $60.000 EXTRARUTA',
       6737212,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       46,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 1 aux, fac AP818737
        AP 25972 | FEP 21373 | T VALOR: 7.035.462 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'WFR160','25972 21373','9553 PUNTOMERCO F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,0,'-',
       7035462,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       46,'AP818737','TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25973 | FEP 21374 | T VALOR: 6.580.787 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'EYX091','25973 21374','9554 F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,60000,'EXTRA $60.000',
       6580787,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – SPU120 – MANIZALES VILLAMARIA, 1 aux
        AP 25974 | FEP 21375 | T VALOR: 7.571.846 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'SPU120','25974 21375','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       7571846,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       59,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TRK507 – MANIZALES VILLAMARIA, 1 aux
        AP 25975 | FEP 21376 | T VALOR: 7.332.253 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'TRK507','25975 21376','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,0,'-',
       7332253,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – IRRA LA FELISA VER RIOSUCIO, 2 aux, ADICIONAL $200.000 ENTREGA DE SUPER
        precio = tabla + 200.000 | AP 25966 25976 | FEP 21358 | T VALOR: 15.297.790 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'WEP384','25966 25976 21358','9557 9560 F','IRRA LA FELISA VER RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, JOHN EDWAR GIL GOMEZ',2,
       1,200000,'ADICIONAL AL FLETE $200.000 ENTREGA DE SUPER',
       15297790,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='IRRA LA FELISA VER RIOSUCIO' LIMIT 1) + 200000,
       37,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – WGZ876 – PACORA SALAMINA, 2 aux, ADICIONAL $180.000 ENTREGA EN AGUADAS
        precio = tabla + 180.000 | AP 25935 25977 | FEP 21357 21362 | T VALOR: 14.815.199 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'WGZ876','25935 25977 21357 21362','9558 F','PACORA SALAMINA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO LASSO',2,
       1,180000,'ADICIONAL AL FLETE $180.000 ENTREGA EN AGUADAS',
       14815199,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PACORA SALAMINA' LIMIT 1) + 180000,
       76,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 08 – TJR835 – CHINCHINA, 2 aux
        AP 25978 | FEP 21369 | T VALOR: 9.142.828 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'TJR835','25978 21369','9559 F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       9142828,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1),
       70,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJR835' AND v.razon_social='TYM' LIMIT 1;

/* 09 – WFV015 – CHINCHINA, sin aux, VALOR DE FLETE $600.000 (precio fijo)
        ⚠️ precio fijo $600.000 | AP 25967 | T VALOR: 19.116.450 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'WFV015','25967','7002','CHINCHINA','NO APLICA',0,
       0,0,'VALOR DE FLETE $600.000',
       19116450,600000,
       4,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE CAFETERO ──────────────────────────── */

/* 10 – TUL630 – CALARCA, sin aux, VALOR DE FLETE $800.000 (precio fijo), fac AP818193
        ⚠️ precio fijo $800.000 | AP 25969 | T VALOR: 20.462.152 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'TUL630','25969','7008','CALARCA','NO APLICA',0,
       0,0,'VALOR DE FLETE $800.000',
       20462152,800000,
       2,'AP818193','TYM'
FROM vehiculos v WHERE v.placa='TUL630' AND v.razon_social='TYM' LIMIT 1;

/* 11 – TJX795 – ARMENIA, 2 aux, fac AP818194
        AP 25997 | T VALOR: 7.435.291 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'TJX795','25997','9601 P/ESPEJO','ARMENIA','YEISON DAVID RENDON SOTO, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'-',
       7435291,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       61,'AP818194','TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 12 – TRL186 – ARMENIA, 1 aux
        AP 25985 25998 | T VALOR: 5.081.183 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'TRL186','25985 25998','9602 7009','ARMENIA','YERFREY FLORES',1,
       1,0,'-',
       5081183,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 13 – EQY944 – CALARCA, 1 aux, fac AP818192
        AP 25999 | FEP 21368 | T VALOR: 4.378.989 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'EQY944','25999 21368','9603 COLON F','CALARCA','JUAN JOSE CONTRERAS HERNANDEZ',1,
       1,0,'-',
       4378989,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CALARCA' LIMIT 1),
       44,'AP818192','TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* 14 – TTL256 – MONTENEGRO PTAPAO, 2 aux
        AP 26000 | FEP 21353 | T VALOR: 5.620.958 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'TTL256','26000 21353','9604 F','MONTENEGRO PTAPAO','CESAR AUGUSTO CASTILLO LONDOÑO, GEORGE MICHAEL HIGUITA RESTREPO',2,
       1,0,'-',
       5620958,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1),
       39,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 15 – WLS478 – TEBAIDA, 2 aux
        AP 25979 25970 | T VALOR: 11.818.809 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'WLS478','25979 25970','9605 7010','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO, JUAN DAVID RICO SANCHEZ',2,
       1,0,'-',
       11818809,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1),
       42,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 16 – EQN953 – CIRCASIA, 1 aux, VALOR DE FLETE $550.000 (precio fijo)
        ⚠️ precio fijo $550.000 | AP 25965 25980 | FEP 21367 | T VALOR: 12.334.959 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'EQN953','25965 25980 21367','9606 9600 F','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'VALOR DE FLETE $550.000',
       12334959,550000,
       32,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQN953' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 17 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25988 | T VALOR: 6.161.033 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'SMO183','25988','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       6161033,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 18 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25989 | T VALOR: 7.672.248 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'VZD334','25989','9454','PEREIRA - DOSQUEBRADAS','QUEBIN ANDRES LOTERO ZAPATA',1,
       1,0,'-',
       7672248,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 19 – WHM896 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25950TSS 25990 | T VALOR: 5.830.660 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'WHM896','25950TSS 25990','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       5830660,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       57,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* 20 – SPQ814 – SANTA ROSA, 1 aux
        AP 25991 | T VALOR: 4.592.426 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'SPQ814','25991','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       4592426,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 21 – WHN317 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP P5119 25992 | T VALOR: 5.040.241 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'WHN317','P5119 25992','9457 P','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       5040241,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 22 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25993 | T VALOR: 5.596.546 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'PEK019','25993','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       5596546,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 23 – LUM993 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 25994 | T VALOR: 4.823.903 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'LUM993','25994','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'-',
       4823903,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LUM993' AND v.razon_social='TYM' LIMIT 1;

/* 24 – WLC133 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 25995 | T VALOR: 11.009.067 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'WLC133','25995','9460','PEREIRA - DOSQUEBRADAS','MARLON MOISES MURILLO RAMIREZ, SANTIAGO HENAO MORALES',2,
       1,0,'-',
       11009067,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       70,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 25 – TNH494 – CARTAGO, 1 aux, EXTRA $60.000, fac AP818228
        precio = tabla + 60.000 | AP 25996 | FEP 21378 | T VALOR: 9.580.388 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'TNH494','25996 21378','9461 MERCAMOS F','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,60000,'EXTRA $60.000',
       9580388,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1) + 60000,
       57,'AP818228','TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 26 – SXE499 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26001 | T VALOR: 5.115.567 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'SXE499','26001','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,0,'-',
       5115567,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       46,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXE499' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 27 – WTN748 – CARTAGO 2T, 1 aux, fac AP818232
        AP 26002 | T VALOR: 5.532.358 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'WTN748','26002','7005 SUPERMISCELANIA','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'-',
       5532358,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1),
       38,'AP818232','TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 28 – ERK303 – LA VIRGINIA, 2 aux, fac AP818229 AP818230 AP818231
        AP 25981 | FEP 21364 | T VALOR: 18.460.898 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'ERK303','25981 21364','7006 F','LA VIRGINIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       18460898,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='LA VIRGINIA' LIMIT 1),
       64,'AP818229 AP818230 AP818231','TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 29 – JVM223 – MISTRATO, 2 aux
        AP 25982 25964 | FEP 21377 21365 | T VALOR: 14.596.142 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','ALPINA',v.conductor,'JVM223','25982 25964 21377 21365','7007 9451 F','MISTRATO','LUIS CARLOS CADAVID RESTREPO, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       14596142,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MISTRATO' LIMIT 1),
       65,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 30 – SQB119 – FLEISCHMANN ARMENIA, fac FEP1201069
        FEP 21371 | T VALOR: 4.861.644 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-27','Viernes','FLEISCHMANN',v.conductor,'SQB119','21371','FLEISCHMANN','ARMENIA','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       4861644,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       54,'FEP1201069','TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-11-27'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('WGZ876'),('TJR835'),('WFV015'),
  ('TUL630'),('TJX795'),('TRL186'),('EQY944'),('TTL256'),('WLS478'),('EQN953'),
  ('SMO183'),('VZD334'),('WHM896'),('SPQ814'),('WHN317'),('PEK019'),
  ('LUM993'),('WLC133'),('TNH494'),('SXE499'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-11-27'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
