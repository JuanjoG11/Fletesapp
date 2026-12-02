/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: VIERNES 20 NOVIEMBRE 2026
   Generado: 2026-11-20

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - TUL630   CHINCHINA, 1 aux, VALOR DE FLETE $700.000 (precio fijo) (AP 25719)
     - SYU652   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000 (AP 25670TSS 25721 25722)
     - WFR160   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $30.000 ENTREGA SUPER EXTRARUTA (AP 25734 25723 + FEP 21261)
     - EYX091   NEIRA, 1 aux, EXTRA $60.000 (AP 25724 + FEP 21259)
     - SPU120   MANIZALES VILLAMARIA, 1 aux (AP 25725 + FEP 21262)
     - TRK507   MANIZALES VILLAMARIA, 1 aux (AP 25726 25720 + FEP 21263 21260)
     - WEP384   RIOSUCIO, 2 aux, ADICIONAL $200.000 ENTREGA EN BONAFONT (AP 25675TSS 25727 + FEP 21266)
     - WGZ876   PACORA SALAMINA, 2 aux (AP 25676 25728 + FEP 21244 21267)
     - TJX795   RDA S JOSE BELALCAZAR, 2 aux (AP 25729 + FEP 21243 21245)
     - WFV015   SUPIA RIOSUCIO SUPER, sin aux, ADICIONAL $100.000, precio fijo $725.000 (AP 25718)
     - EQN953   ARMENIA, 2 aux, VALOR DE FLETE $500.000 (precio fijo) (AP 25682 25661TSS 25748)
     - TRL186   ARMENIA, 1 aux (AP 25749)
     - EQY944   ARMENIA, 1 aux, fac AP811222 (AP 25750)
     - SXF257   ALCALA ULLOA, 1 aux (AP 25707TSS 25752 + FEP 21268)
     - WLS478   CAICEDONIA, 2 aux (AP 25730 + FEP 21270)
     - WHM896   FILANDIA, 1 aux, fac AP811210 (AP 25731 + FEP 21247)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25738)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25739 + FEP 21273)
     - WHN317   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25740)
     - SPQ814   SANTA ROSA, 1 aux (AP 25741)
     - LUM993   ARABIA ALTAGRACIA, 1 aux (AP 25699TSS 25742 + FEP 21240)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25743)
     - TTL256   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25744)
     - WLC133   PEREIRA, 2 aux (AP 25745)
     - TNH494   CARTAGO, 1 aux, fac AP810407 (AP 25746)
     - SXE499   MARSELLA, 2 aux, VALOR DE FLETE $350.000 (precio fijo) (AP 25753 + FEP 21272)
     - WTN748   CARTAGO 2T, 1 aux, VALOR DE FLETE $500.000 (precio fijo) (AP 25668 25709TSS 25754 + FEP1200054)
     - ERK303   APIA, 2 aux (AP 25732 + FEP 21271)
     - JVM223   VITERBO, 2 aux (AP 25716 25733 + FEP 21241)
     - SQB119   FLEISCHMANN PEREIRA-DOSQUEBRADAS (AP 25701TSS + FEP 21255 21276)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('TUL630'),('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('WGZ876'),('TJX795'),('WFV015'),
  ('EQN953'),('TRL186'),('EQY944'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('WHN317'),('SPQ814'),('LUM993'),
  ('PEK019'),('TTL256'),('WLC133'),('TNH494'),('SXE499'),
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
WHERE fecha = '2026-11-20'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 20‑Nov‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – TUL630 – CHINCHINA, 1 aux, VALOR DE FLETE $700.000 (precio fijo)
        AP 25719 | T VALOR: 18.425.801 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'TUL630','25719','7002','CHINCHINA','JOHN EDWAR GIL GOMEZ',1,
       1,0,'VALOR DE FLETE $700.000',
       18425801,700000,
       4,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TUL630' AND v.razon_social='TYM' LIMIT 1;

/* 02 – SYU652 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25670TSS 25721 25722 | T VALOR: 6.179.540 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'SYU652','25670TSS 25721 25722','9552 7001 F TSS','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,60000,'EXTRA $60.000',
       6179540,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 03 – WFR160 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $30.000 ENTREGA SUPER EXTRARUTA
        precio = tabla + 30.000 | AP 25734 25723 | FEP 21261 | T VALOR: 7.242.360 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'WFR160','25734 25723 21261','9553 9550 F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,30000,'ADICIONAL AL FLETE $30.000 ENTREGA SUPER EXTRARUTA',
       7242360,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 30000,
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 04 – EYX091 – NEIRA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25724 | FEP 21259 | T VALOR: 7.869.242 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'EYX091','25724 21259','9554 F','NEIRA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,60000,'EXTRA $60.000',
       7869242,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='NEIRA' LIMIT 1) + 60000,
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 05 – SPU120 – MANIZALES VILLAMARIA, 1 aux
        AP 25725 | FEP 21262 | T VALOR: 7.822.699 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'SPU120','25725 21262','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       7822699,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 06 – TRK507 – MANIZALES VILLAMARIA, 1 aux
        AP 25726 25720 | FEP 21263 21260 | T VALOR: 10.156.004 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'TRK507','25726 25720 21263 21260','9556 7000 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,0,'-',
       10156004,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       42,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 07 – WEP384 – RIOSUCIO, 2 aux, ADICIONAL $200.000 ENTREGA EN BONAFONT
        precio = tabla + 200.000 | AP 25675TSS 25727 | FEP 21266 | T VALOR: 17.026.695 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'WEP384','25675TSS 25727 21266','9557 F TSS','RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, CESAR AUGUSTO CASTILLO LONDOÑO',2,
       1,200000,'ADICIONAL AL FLETE $200.000 ENTREGA EN BONAFONT',
       17026695,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO' LIMIT 1) + 200000,
       58,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 08 – WGZ876 – PACORA SALAMINA, 2 aux
        AP 25676 25728 | FEP 21244 21267 | T VALOR: 14.518.846 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'WGZ876','25676 25728 21244 21267','9558 F','PACORA SALAMINA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO LASSO',2,
       1,0,'-',
       14518846,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PACORA SALAMINA' LIMIT 1),
       90,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 09 – TJX795 – RDA S JOSE BELALCAZAR, 2 aux
        AP 25729 | FEP 21243 21245 | T VALOR: 14.121.280 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'TJX795','25729 21243 21245','9559 F','RDA S JOSE BELALCAZAR','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       14121280,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RDA S JOSE BELALCAZAR' LIMIT 1),
       57,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 10 – WFV015 – SUPIA RIOSUCIO SUPER, sin aux, ADICIONAL $100.000
        ⚠️ precio fijo: 625.000 (no está en precios_fletes) + 100.000 adicional = 725.000
        AP 25718 | T VALOR: 11.849.959 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'WFV015','25718','9560','SUPIA RIOSUCIO SUPER',NULL,0,
       1,100000,'ADICIONAL AL FLETE $100.000',
       11849959,725000,
       6,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE ───────────────────────────────────── */

/* 11 – EQN953 – ARMENIA, 2 aux, VALOR DE FLETE $500.000 (precio fijo)
        AP 25682 25661TSS 25748 | T VALOR: 10.028.369 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'EQN953','25682 25661TSS 25748','9601 7009 TSS','ARMENIA','YEISON DAVID RENDON SOTO, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'VALOR DE FLETE $500.000',
       10028369,500000,
       59,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQN953' AND v.razon_social='TYM' LIMIT 1;

/* 12 – TRL186 – ARMENIA, 1 aux
        AP 25749 | T VALOR: 7.340.912 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'TRL186','25749','9602','ARMENIA','YERFREY FLORES',1,
       1,0,'-',
       7340912,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       60,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 13 – EQY944 – ARMENIA, 1 aux, fac AP811222
        AP 25750 | T VALOR: 6.814.517 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'EQY944','25750','9603 ANDY','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ',1,
       1,0,'-',
       6814517,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       60,'AP811222','TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* 14 – SXF257 – ALCALA ULLOA, 1 aux
        AP 25707TSS 25752 | FEP 21268 | T VALOR: 8.370.011 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'SXF257','25707TSS 25752 21268','9604 F TSS','ALCALA ULLOA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
       1,0,'-',
       8370011,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ALCALA ULLOA' LIMIT 1),
       46,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 15 – WLS478 – CAICEDONIA, 2 aux
        AP 25730 | FEP 21270 | T VALOR: 12.530.911 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'WLS478','25730 21270','9605 F','CAICEDONIA','CHRISTIAN DAVID CAICEDO MONTAÑO, JORGE RIVILLAS',2,
       1,0,'-',
       12530911,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAICEDONIA' LIMIT 1),
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 16 – WHM896 – FILANDIA, 1 aux, fac AP811210
        AP 25731 | FEP 21247 | T VALOR: 9.573.104 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'WHM896','25731 21247','9606 MERCAHORRO F','FILANDIA','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'-',
       9573104,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='FILANDIA' LIMIT 1),
       38,'AP811210','TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 17 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25738 | T VALOR: 5.075.940 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'SMO183','25738','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       5075940,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       42,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 18 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25739 | FEP 21273 | T VALOR: 10.592.793 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'VZD334','25739 21273','9454 F','PEREIRA - DOSQUEBRADAS','JUAN DAVID RICO SANCHEZ',1,
       1,0,'-',
       10592793,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 19 – WHN317 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25740 | T VALOR: 5.952.548 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'WHN317','25740','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       5952548,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 20 – SPQ814 – SANTA ROSA, 1 aux
        AP 25741 | T VALOR: 6.246.952 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'SPQ814','25741','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       6246952,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       46,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 21 – LUM993 – ARABIA ALTAGRACIA, 1 aux
        AP 25699TSS 25742 | FEP 21240 | T VALOR: 7.289.954 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'LUM993','25699TSS 25742 21240','9457 F TSS','ARABIA ALTAGRACIA','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       7289954,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARABIA ALTAGRACIA' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LUM993' AND v.razon_social='TYM' LIMIT 1;

/* 22 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25743 | T VALOR: 6.936.765 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'PEK019','25743','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       6936765,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 23 – TTL256 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25744 | T VALOR: 8.236.323 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'TTL256','25744','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS',1,
       1,0,'-',
       8236323,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 24 – WLC133 – PEREIRA, 2 aux
        AP 25745 | T VALOR: 7.871.702 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'WLC133','25745','9460 TSS','PEREIRA','MARLON MOISES MURILLO RAMIREZ, SANTIAGO HENAO MORALES',2,
       1,0,'-',
       7871702,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA' LIMIT 1),
       46,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 25 – TNH494 – CARTAGO, 1 aux, fac AP810407
        AP 25746 | T VALOR: 9.184.262 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'TNH494','25746','9461 MERCAMOS','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       9184262,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       52,'AP810407','TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 26 – SXE499 – MARSELLA, 2 aux, VALOR DE FLETE $350.000 (precio fijo)
        AP 25753 | FEP 21272 | T VALOR: 12.273.514 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'SXE499','25753 21272','7004 F','MARSELLA','BRAHIAN STIVEN VALENCIA IGLESIAS, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'VALOR DE FLETE $350.000',
       12273514,350000,
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXE499' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 27 – WTN748 – CARTAGO 2T, 1 aux, VALOR DE FLETE $500.000 (precio fijo)
        AP 25668 25709TSS 25754 | FEP1200054 | T VALOR: 9.382.303 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'WTN748','25668 25709TSS 25754 FEP1200054','7005 9450 F TSS','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'VALOR DE FLETE $500.000 ENTREGA DE SUPERMERCADOS EXTRAR',
       9382303,500000,
       39,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 28 – ERK303 – APIA, 2 aux
        AP 25732 | FEP 21271 | T VALOR: 10.547.496 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'ERK303','25732 21271','7006 F','APIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       10547496,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='APIA' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 29 – JVM223 – VITERBO, 2 aux
        AP 25716 25733 | FEP 21241 | T VALOR: 15.648.189 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','ALPINA',v.conductor,'JVM223','25716 25733 21241','7007 9451 F','VITERBO','LUIS CARLOS CADAVID RESTREPO, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       15648189,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='VITERBO' LIMIT 1),
       64,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 30 – SQB119 – FLEISCHMANN PEREIRA-DOSQUEBRADAS
        AP 25701TSS | FEP 21255 21276 | T VALOR: 7.647.823 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-20','Viernes','FLEISCHMANN',v.conductor,'SQB119','25701TSS 21255 21276','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       7647823,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       44,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-11-20'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('TUL630'),('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('WGZ876'),('TJX795'),('WFV015'),
  ('EQN953'),('TRL186'),('EQY944'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('WHN317'),('SPQ814'),('LUM993'),
  ('PEK019'),('TTL256'),('WLC133'),('TNH494'),('SXE499'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-11-20'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
