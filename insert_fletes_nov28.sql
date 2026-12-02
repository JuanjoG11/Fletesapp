/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: SÁBADO 28 NOVIEMBRE 2026
   Generado: 2026-11-28

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000 (AP 25968TSS 26024 + FEP 21387 | fac AP818738 FEP1201114)
     - WFR160   MANIZALES VILLAMARIA, 2 aux, ADICIONAL $200.000 ENTREGA DE SUPER (AP 26025 + FEP 21380 21388 | fac FEP1200983 AP820742 AP820743)
     - WGZ876   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000 (AP 26008 26026 + FEP 21389)
     - SPU120   MANIZALES VILLAMARIA, 2 aux, ADICIONAL $150.000 ENTREGA DE SUPER EXTRARUTAS (AP 26027 + FEP 21392 | fac FEP1201102-103-105 AP820740 AP820744)
     - TRK507   MANIZALES VILLAMARIA, 1 aux, fac AP819591 AP819593 (AP 26028 + FEP 21391)
     - WEP384   QUINCHIA, 2 aux (AP 26029 + FEP 21363)
     - WFV015   CHINCHINA, 2 aux, fac AP819590 AP819592 (AP 26031)
     - TJX795   ARMENIA, 1 aux (AP 26007 26032)
     - TRL186   ARMENIA, 2 aux (AP 26033 + FEP 21393)
     - EQY944   ARMENIA, 2 aux (AP 25901TSS 26012 26034)
     - SXF257   QUIMBAYA, 1 aux, ADICIONAL $350.000 ENTREGA DE SUPER EN ARMENIA Y EXTRA PENDIENTE (AP 26011 26035 + FEP 21382)
     - WLS478   GENOVA, 1 aux (AP 26036)
     - WHM896   CAIMO BARCELONA, 1 aux (AP 26037)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26015)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26016)
     - (TSS sin placa)  PEREIRA-DOSQUEBRADAS, sin cond/aux, fac AP818616 (AP 25990TSS P5140) — ⚠️ REVISAR placa/contratista
     - WHN317   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26017)
     - SPQ814   SANTA ROSA, 1 aux (AP 26018)
     - TTL256   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26019)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26020)
     - LUM993   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26021)
     - WLC133   PEREIRA-DOSQUEBRADAS, 2 aux (AP 26022)
     - TNH494   CARTAGO, 1 aux (AP 26023 26006 + FEP 21385)
     - SXE499   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26038 + FEP 21383)
     - WTN748   EL AGUILA, 1 aux, VALOR DE FLETE $680.000 precio fijo (AP 26039)
     - ERK303   SANTA CECILIA, 2 aux (AP 26040 + FEP 21384)
     - JVM223   GUATICA ANSERMA, 1 aux (AP 26041 + FEP 21386)
     - SQB119   FLEISCHMANN S/ROSA-D/BRADAS (FEP 21395)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('WGZ876'),('SPU120'),('TRK507'),
  ('WEP384'),('WFV015'),
  ('TJX795'),('TRL186'),('EQY944'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('WHN317'),('SPQ814'),('TTL256'),('PEK019'),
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
WHERE fecha = '2026-11-28'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 28‑Nov‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25968TSS 26024 | FEP 21387 | fac AP818738 FEP1201114 | T VALOR: 14.895.577 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'SYU652','25968TSS 26024 21387','9552 DELCENTRO F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,60000,'EXTRA $60.000',
       14895577,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       50,'AP818738 FEP1201114','TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 2 aux, ADICIONAL $200.000 ENTREGA DE SUPER
        precio = tabla + 200.000 | AP 26025 | FEP 21380 21388 | fac FEP1200983 AP820742 AP820743 | T VALOR: 15.266.814 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'WFR160','26025 21380 21388','9553 FLORIDA/DELCAMPO F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,200000,'ADICIONAL AL FLETE $200.000 ENTREGA DE SUPER',
       15266814,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 200000,
       64,'FEP1200983 AP820742 AP820743','TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – WGZ876 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26008 26026 | FEP 21389 | T VALOR: 8.842.142 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'WGZ876','26008 26026 21389','9554 7000 F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,60000,'EXTRA $60.000',
       8842142,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 04 – SPU120 – MANIZALES VILLAMARIA, 2 aux, ADICIONAL $150.000 ENTREGA DE SUPER EXTRARUTAS
        precio = tabla + 150.000 | AP 26027 | FEP 21392 | fac FEP1201102-103-105 AP820740 AP820744 | T VALOR: 7.904.875 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'SPU120','26027 21392','9555 PRADERA/PARQUE F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN, JUAN DAVID RICO SANCHEZ',2,
       1,150000,'ADICIONAL AL FLETE $150.000 ENTREGA DE SUPER EXTRARUTAS',
       7904875,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 150000,
       53,'FEP1201102-103-105 AP820740 AP820744','TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TRK507 – MANIZALES VILLAMARIA, 1 aux, fac AP819591 AP819593
        AP 26028 | FEP 21391 | T VALOR: 9.720.591 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'TRK507','26028 21391','9556 RECREACION F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,0,'-',
       9720591,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       54,'AP819591 AP819593','TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – QUINCHIA, 2 aux
        AP 26029 | FEP 21363 | T VALOR: 13.855.095 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'WEP384','26029 21363','9557 9559 F','QUINCHIA','JUAN MANUEL DELGADO NARVAEZ, JOHN EDWAR GIL GOMEZ',2,
       1,0,'-',
       13855095,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUINCHIA' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – WFV015 – CHINCHINA, 2 aux, fac AP819590 AP819592
        AP 26031 | T VALOR: 6.384.886 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'WFV015','26031','9559 GAMERO','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       6384886,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1),
       80,'AP819590 AP819592','TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE CAFETERO ──────────────────────────── */

/* 08 – TJX795 – ARMENIA, 1 aux
        AP 26007 26032 | T VALOR: 6.262.079 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'TJX795','26007 26032','9601 9600','ARMENIA','YEISON DAVID RENDON SOTO',1,
       1,0,'-',
       6262079,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       50,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 09 – TRL186 – ARMENIA, 2 aux
        AP 26033 | FEP 21393 | T VALOR: 12.080.473 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'TRL186','26033 21393','9602 F','ARMENIA','YERFREY FLORES, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'-',
       12080473,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       64,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 10 – EQY944 – ARMENIA, 2 aux
        AP 25901TSS 26012 26034 | T VALOR: 7.814.843 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'EQY944','25901TSS 26012 26034','9603 7010','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'-',
       7814843,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* 11 – SXF257 – QUIMBAYA, 1 aux, ADICIONAL $350.000 ENTREGA DE SUPER EN ARMENIA Y EXTRA PENDIENTE
        precio = tabla + 350.000 | AP 26011 26035 | FEP 21382 | T VALOR: 7.542.844 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'SXF257','26011 26035 21382','9604 7008 F','QUIMBAYA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
       1,350000,'ADICIONAL AL FLETE $350.000 ENTREGA DE SUPER EN ARMENIA Y EXTRA PENDIENTE',
       7542844,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1) + 350000,
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 12 – WLS478 – GENOVA, 1 aux
        AP 26036 | T VALOR: 7.254.136 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'WLS478','26036','9605','GENOVA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
       1,0,'-',
       7254136,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GENOVA' LIMIT 1),
       35,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 13 – WHM896 – CAIMO BARCELONA, 1 aux
        AP 26037 | T VALOR: 5.318.486 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'WHM896','26037','9606','CAIMO BARCELONA','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'-',
       5318486,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAIMO BARCELONA' LIMIT 1),
       45,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 14 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26015 | T VALOR: 5.548.042 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'SMO183','26015','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       5548042,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 15 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26016 | T VALOR: 6.597.908 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'VZD334','26016','9454','PEREIRA - DOSQUEBRADAS','QUEBIN ANDRES LOTERO ZAPATA',1,
       1,0,'-',
       6597908,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 16 – ⚠️ FLETE TSS SIN PLACA – PEREIRA-DOSQUEBRADAS, fac AP818616
        Zonas 9455TSS 9460TSS | AP 25990TSS P5140 | T VALOR: 1.806.428
        ⚠️ La programación no tiene placa ni conductor — confirmar placa antes de ejecutar.
        Se omite el INSERT automático; ejecutar manualmente cuando tengas la placa. */
-- INSERT INTO fletes (...) SELECT ... placa='???', conductor='???', no_planilla='25990TSS P5140', zona='9455TSS 9460TSS', valor_ruta=1806428, facturas_adicionales='AP818616' ...

/* 17 – WHN317 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26017 | T VALOR: 4.067.907 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'WHN317','26017','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       4067907,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 18 – SPQ814 – SANTA ROSA, 1 aux
        AP 26018 | T VALOR: 5.682.370 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'SPQ814','26018','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       5682370,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 19 – TTL256 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26019 | T VALOR: 6.107.137 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'TTL256','26019','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       6107137,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 20 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26020 | T VALOR: 4.931.547 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'PEK019','26020','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       4931547,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 21 – LUM993 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26021 | T VALOR: 5.384.369 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'LUM993','26021','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS',1,
       1,0,'-',
       5384369,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       50,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LUM993' AND v.razon_social='TYM' LIMIT 1;

/* 22 – WLC133 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 26022 | T VALOR: 5.648.981 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'WLC133','26022','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, MARLON MOISES MURILLO RAMIREZ',2,
       1,0,'-',
       5648981,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       57,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 23 – TNH494 – CARTAGO, 1 aux
        AP 26023 26006 | FEP 21385 | T VALOR: 5.531.898 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'TNH494','26023 26006 21385','9461 9450 F','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       5531898,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 24 – SXE499 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26038 | FEP 21383 | T VALOR: 6.040.950 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'SXE499','26038 21383','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,0,'-',
       6040950,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXE499' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 25 – WTN748 – EL AGUILA, 1 aux, VALOR DE FLETE $680.000 (precio fijo)
        ⚠️ precio fijo $680.000 | AP 26039 | T VALOR: 8.897.474 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'WTN748','26039','7005','EL AGUILA','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'VALOR DE FLETE $680.000 ENTREGA DE TSS Y SUPER',
       8897474,680000,
       29,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 26 – ERK303 – SANTA CECILIA, 2 aux
        AP 26040 | FEP 21384 | T VALOR: 13.756.780 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'ERK303','26040 21384','7006 F','SANTA CECILIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       13756780,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA CECILIA' LIMIT 1),
       46,NULL,'TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 27 – JVM223 – GUATICA ANSERMA, 1 aux
        AP 26041 | FEP 21386 | T VALOR: 9.349.173 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','ALPINA',v.conductor,'JVM223','26041 21386','7007 F','GUATICA ANSERMA','LUIS CARLOS CADAVID RESTREPO',1,
       1,0,'-',
       9349173,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GUATICA ANSERMA' LIMIT 1),
       60,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 28 – SQB119 – FLEISCHMANN S/ROSA-D/BRADAS
        FEP 21395 | T VALOR: 3.482.368
        ⚠️ clave precios_fletes = 'SANTA ROSA' (patrón nov07, nov14) */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-28','Sábado','FLEISCHMANN',v.conductor,'SQB119','21395','FLEISCHMANN','SANTA ROSA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       3482368,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       45,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-11-28'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('WGZ876'),('SPU120'),('TRK507'),
  ('WEP384'),('WFV015'),
  ('TJX795'),('TRL186'),('EQY944'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('WHN317'),('SPQ814'),('TTL256'),('PEK019'),
  ('LUM993'),('WLC133'),('TNH494'),('SXE499'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-11-28'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
