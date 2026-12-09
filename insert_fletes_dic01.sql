/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MARTES 1 DICIEMBRE 2026
   Generado: 2026-12-01

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux, fac FEP1201209 AP821390 (AP 25984TSS 26060 + FEP1201209)
     - WFR160   MANIZALES VILLAMARIA, 1 aux, fac AP820741 (AP 26061 + FEP 21402)
     - EYX091   MANIZALES VILLAMARIA, 1 aux, fac AP821936 (AP 26062 + FEP 21411)
     - SPU120   MANIZALES VILLAMARIA, 1 aux, fac FEP1201192-199 AP821937 (AP 26063 + FEP1201192-199)
     - TRK507   MANIZALES VILLAMARIA, 1 aux, fac FEP1201204 AP821389 (AP 26064 + FEP1201204)
     - WEP384   SUPIA, 2 aux, ADICIONAL $200.000 ENTREGA SUPER, fac AP819127 (AP 26065 26089 + FEP 21403)
     - TJR835   CHINCHINA, 2 aux (AP 26066 + FEP 21408)
     - MAT480   ARMENIA, 1 aux, VALOR DE FLETE $700.000 (precio fijo) (AP 26094 26097)
     - WFV015   ARMENIA, 2 aux (AP 26096 26067)
     - TRL186   ARMENIA, 2 aux (AP 26078 26095 26068)
     - WGZ876   CALARCA, 2 aux, VALOR DE FLETE $500.000 (precio fijo) (AP 26099 26069 + FEP 21405)
     - SXF257   MONTENEGRO PTAPAO, 2 aux, fac AP822100 AP822101 (AP 26102 26070 + FEP 21404)
     - WLS478   TEBAIDA, 1 aux (AP 26101 26071 + FEP 21406)
     - WHM896   CIRCASIA, 1 aux (AP 26072)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26050)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26051)
     - WHN317   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26052)
     - SPQ814   SANTA ROSA, 1 aux (AP 26053)
     - TTL256   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26054)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26055)
     - TJX795   PEREIRA-DOSQUEBRADAS, 2 aux (AP 26056)
     - WLC133   PEREIRA-DOSQUEBRADAS, 2 aux (AP 26057)
     - TNH494   CARTAGO, 1 aux (AP 26058)
     - EQY944   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26074)
     - WTN748   ARGELIA EL CAIRO, 1 aux, VALOR DE FLETE $480.000 (precio fijo) (AP 26075)
     - ERK303   SANTUARIO, 1 aux (AP 26048 26076 + FEP 21399 21407)
     - JVM223   BELEN DE UMBRIA, 2 aux (AP 26077 26049 + FEP 21398)
     - SQB119   FLEISCHMANN ARMENIA (FEP 21409)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('TJR835'),
  ('MAT480'),('WFV015'),('TRL186'),('WGZ876'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('WHN317'),('SPQ814'),('TTL256'),('PEK019'),
  ('TJX795'),('WLC133'),('TNH494'),('EQY944'),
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
WHERE fecha = '2026-12-01'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 01‑Dic‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux, fac FEP1201209 AP821390
        AP 25984TSS 26060 | FEP1201209 | T VALOR: 9.301.808 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'SYU652','25984TSS 26060 FEP1201209','9552 DELCENTRO F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,0,'-',
       9301808,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       63,'AP821390','TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 1 aux, fac AP820741
        AP 26061 | FEP 21402 | T VALOR: 12.018.871 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'WFR160','26061 21402','9553 FLORIDA F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,0,'-',
       12018871,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       40,'AP820741','TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 – MANIZALES VILLAMARIA, 1 aux, fac AP821936
        AP 26062 | FEP 21411 | T VALOR: 6.739.731 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'EYX091','26062 21411','9554 MANA F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,0,'-',
       6739731,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       48,'AP821936','TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – SPU120 – MANIZALES VILLAMARIA, 1 aux, fac FEP1201192-199 AP821937
        AP 26063 | FEP1201192-199 | T VALOR: 8.601.682 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'SPU120','26063 FEP1201192-199','9555 UNOAC F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       8601682,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       55,'AP821937','TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TRK507 – MANIZALES VILLAMARIA, 1 aux, fac FEP1201204 AP821389
        AP 26064 | FEP1201204 | T VALOR: 9.428.151 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'TRK507','26064 FEP1201204','9556 UNOAG F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,0,'-',
       9428151,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       30,'AP821389','TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – SUPIA, 2 aux, ADICIONAL $200.000 ENTREGA SUPER
        precio = tabla + 200.000 | fac AP819127 | AP 26065 26089 | FEP 21403 | T VALOR: 14.138.639 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'WEP384','26065 26089 21403','9557 9560 F TSS','SUPIA','JUAN MANUEL DELGADO NARVAEZ, JOHN EDWAR GIL GOMEZ',2,
       1,200000,'ADICIONAL AL FLETE $200.000 ENTREGA DE SUPER',
       14138639,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SUPIA' LIMIT 1) + 200000,
       47,'AP819127','TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – TJR835 – CHINCHINA, 2 aux
        AP 26066 | FEP 21408 | T VALOR: 5.483.717 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'TJR835','26066 21408','9559 F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       5483717,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1),
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJR835' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE ───────────────────────────────────── */

/* 08 – MAT480 – ARMENIA, 1 aux, VALOR DE FLETE $700.000 (precio fijo)
        ⚠️ precio fijo $700.000 | AP 26094 26097 | T VALOR: 22.890.556 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'MAT480','26094 26097','9600 7009 PATRIA P/ESPEJO','ARMENIA','JOHN EDWAR ZAPATA ACEVEDO',1,
       1,0,'VALOR DE FLETE $700.000',
       22890556,700000,
       2,NULL,'TYM'
FROM vehiculos v WHERE v.placa='MAT480' AND v.razon_social='TYM' LIMIT 1;

/* 09 – WFV015 – ARMENIA, 2 aux
        AP 26096 26067 | T VALOR: 17.005.708 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'WFV015','26096 26067','9601 7009 LA19','ARMENIA','YEISON DAVID RENDON SOTO, JUAN DAVID RICO SANCHEZ',2,
       1,0,'-',
       17005708,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       35,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 10 – TRL186 – ARMENIA, 2 aux
        AP 26078 26095 26068 | T VALOR: 20.427.517 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'TRL186','26078 26095 26068','9602 7009 LA50','ARMENIA','YERFREY FLORES, YESID PATIÑO LASSO',2,
       1,0,'-',
       20427517,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 11 – WGZ876 – CALARCA, 2 aux, VALOR DE FLETE $500.000 (precio fijo)
        ⚠️ precio fijo $500.000 | AP 26099 26069 | FEP 21405 | T VALOR: 12.597.296 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'WGZ876','26099 26069 21405','9603 7008 GALERIA F','CALARCA','JUAN JOSE CONTRERAS HERNANDEZ, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'VALOR DE FLETE $500.000',
       12597296,500000,
       60,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 12 – SXF257 – MONTENEGRO PTAPAO, 2 aux, fac AP822100 AP822101
        AP 26102 26070 | FEP 21404 | T VALOR: 11.166.418 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'SXF257','26102 26070 21404','9604 7010 SUPER F','MONTENEGRO PTAPAO','CESAR AUGUSTO CASTILLO LONDOÑO, GEORGE MICHAEL HIGUITA RESTREPO',2,
       1,0,'-',
       11166418,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1),
       48,'AP822100 AP822101','TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 13 – WLS478 – TEBAIDA, 1 aux
        AP 26101 26071 | FEP 21406 | T VALOR: 15.085.855 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'WLS478','26101 26071 21406','9605 7010 F','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
       1,0,'-',
       15085855,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1),
       37,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 14 – WHM896 – CIRCASIA, 1 aux
        AP 26072 | T VALOR: 2.947.488 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'WHM896','26072','9606','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'-',
       2947488,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1),
       44,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 15 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26050 | T VALOR: 6.163.359 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'SMO183','26050','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       6163359,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       37,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 16 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26051 | T VALOR: 6.728.397 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'VZD334','26051','9454','PEREIRA - DOSQUEBRADAS','QUEBIN ANDRES LOTERO ZAPATA',1,
       1,0,'-',
       6728397,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 17 – WHN317 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26052 | T VALOR: 6.130.773 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'WHN317','26052','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       6130773,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 18 – SPQ814 – SANTA ROSA, 1 aux
        AP 26053 | T VALOR: 3.718.575 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'SPQ814','26053','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       3718575,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       37,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 19 – TTL256 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26054 | T VALOR: 11.464.531 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'TTL256','26054','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       11464531,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 20 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26055 | T VALOR: 5.213.070 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'PEK019','26055','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       5213070,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       42,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 21 – TJX795 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 26056 | T VALOR: 8.248.570 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'TJX795','26056','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       8248570,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       62,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 22 – WLC133 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 26057 | T VALOR: 12.509.723 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'WLC133','26057','9460','PEREIRA - DOSQUEBRADAS','MARLON MOISES MURILLO RAMIREZ, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       12509723,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       71,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 23 – TNH494 – CARTAGO, 1 aux
        AP 26058 | T VALOR: 4.100.148 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'TNH494','26058','9461','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       4100148,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       45,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 24 – EQY944 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26074 | T VALOR: 6.049.003 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'EQY944','26074','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,0,'-',
       6049003,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 25 – WTN748 – ARGELIA EL CAIRO, 1 aux, VALOR DE FLETE $480.000 (precio fijo)
        ⚠️ precio fijo $480.000 | AP 26075 | T VALOR: 6.932.887 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'WTN748','26075','7005','ARGELIA EL CAIRO','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'VALOR DE FLETE $480.000',
       6932887,480000,
       22,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 26 – ERK303 – SANTUARIO, 1 aux
        AP 26048 26076 | FEP 21399 21407 | T VALOR: 9.272.982 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'ERK303','26048 26076 21399 21407','7006 9450 F','SANTUARIO','ROVINSON TORRES RIVERA',1,
       1,0,'-',
       9272982,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTUARIO' LIMIT 1),
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 27 – JVM223 – BELEN DE UMBRIA, 2 aux
        AP 26077 26049 | FEP 21398 | T VALOR: 10.102.491 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','ALPINA',v.conductor,'JVM223','26077 26049 21398','7007 9451 F','BELEN DE UMBRIA','LUIS CARLOS CADAVID RESTREPO, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'-',
       10102491,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BELEN DE UMBRIA' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 28 – SQB119 – FLEISCHMANN ARMENIA
        FEP 21409 | T VALOR: 5.611.080 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-01','Martes','FLEISCHMANN',v.conductor,'SQB119','21409','FLEISCHMANN','ARMENIA','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       5611080,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-12-01'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('TJR835'),
  ('MAT480'),('WFV015'),('TRL186'),('WGZ876'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('WHN317'),('SPQ814'),('TTL256'),('PEK019'),
  ('TJX795'),('WLC133'),('TNH494'),('EQY944'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-12-01'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
