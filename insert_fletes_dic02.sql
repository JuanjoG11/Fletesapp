/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MIÉRCOLES 2 DICIEMBRE 2026
   Generado: 2026-12-02

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - MAT480   CHINCHINA, 1 aux, VALOR DE FLETE $600.000 (precio fijo) (AP 26009 26098)
     - SYU652   MANIZALES VILLAMARIA, 1 aux + APOYO VENDEDOR ⚠️, ADICIONAL $200.000 NEGOCIACION LECHE, fac AP821390 AP821391 (AP 26118 + FEP 21428 21417 21414)
     - WFR160   MANIZALES VILLAMARIA, 2 aux, ADICIONAL $200.000 NEGOCIACION LECHE (AP 26137 26119 + FEP 21415)
     - EYX091   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000, fac FEP1201201 FEP1201194 FEP1201203 (AP 26150 26120 + FEP 21416)
     - SPU120   MANIZALES VILLAMARIA, 1 aux, fac FEP1201195 FEP1201202 (AP 26121 + FEP1201195-202)
     - TRK507   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $200.000 NEGOCIACION LECHE, fac FEP1201200-198-193-191 (AP 26122 + FEP 21425)
     - WEP384   MARMATO LA MERCED, 2 aux, ADICIONAL $200.000 BONAFONT (AP 26123)
     - WGZ876   AGUADAS PACORA, 2 aux (AP 26124 + FEP 21427)
     - TJR835   PALESTINA ARAUCA, 2 aux, VALOR DE FLETE $400.000 (precio fijo) (AP 26125 26153 + FEP 21429)
     - WHM896   ARMENIA, 1 aux, fac AP822102 (AP 26126)
     - TRL186   ARMENIA, 2 aux (AP 26127)
     - TJX795   ARMENIA, 2 aux (AP 26128)
     - SXF257   QUIMBAYA, 1 aux, fac AP823423 (AP 26107 26129)
     - WLS478   CORDOBA PIJAO BVISTA, 1 aux (AP 26130 + FEP 21418)
     - EQN953   SALENTO, 1 aux, VALOR DE FLETE $350.000 (precio fijo) (AP 26106 26131 + FEP 21430)
     - WFV015   PEREIRA-DOSQUEBRADAS, sin aux, VALOR DE FLETE $300.000 (precio fijo) (AP 26057TSS 26054TSS)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26109)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26110 + FEP 21419)
     - WHN317   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26111)
     - SPQ814   SANTA ROSA, 1 aux (AP 26112)
     - LUM993   PEREIRA-DOSQUEBRADAS, 2 aux (AP 26113)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26055TSS 26114)
     - MAT480   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26115 26151) [2do flete del día]
     - WLC133   PEREIRA-DOSQUEBRADAS, 2 aux (AP 26116)
     - TNH494   CARTAGO, 1 aux (AP 26104 26117)
     - EQY944   PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000 (AP 26132 + FEP 21420)
     - WTN748   ANSERMA NUEVO 2T, 1 aux (AP 26133 + FEP 21422)
     - ERK303   BALBOA LA CELIA, 1 aux (AP 26134 + FEP 21397)
     - JVM223   ANSERMA, 2 aux (AP 26105 26135 + FEP 21423)
     - TRF860   FLEISCHMANN CARTAGO 2T, precio tabla (FEP 21424 21421)
     - SQB119   FLEISCHMANN PEREIRA-DOSQUEBRADAS (FEP 21410 21433)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('MAT480'),('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('WGZ876'),('TJR835'),
  ('WHM896'),('TRL186'),('TJX795'),('SXF257'),('WLS478'),('EQN953'),
  ('WFV015'),('SMO183'),('VZD334'),('WHN317'),('SPQ814'),('LUM993'),
  ('PEK019'),('WLC133'),('TNH494'),('EQY944'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('TRF860'),('SQB119')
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
WHERE fecha = '2026-12-02'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 02‑Dic‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – MAT480 – CHINCHINA, 1 aux, VALOR DE FLETE $600.000 (precio fijo)
        ⚠️ precio fijo $600.000 | AP 26009 26098 | T VALOR: 24.276.750 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'MAT480','26009 26098','7002','CHINCHINA','JUAN DAVID RICO SANCHEZ',1,
       1,0,'VALOR DE FLETE $600.000',
       24276750,600000,
       1,NULL,'TYM'
FROM vehiculos v WHERE v.placa='MAT480' AND v.razon_social='TYM' LIMIT 1;

/* 02 – SYU652 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $200.000 NEGOCIACION LECHE
        ⚠️ segundo aux 'APOYO VENDEDOR' — pendiente confirmar nombre real
        precio = tabla + 200.000 | fac AP821390 AP821391 | AP 26118 | FEP 21428 21417 21414 | T VALOR: 24.476.751 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'SYU652','26118 21428 21417 21414','9552 DELCENTRO F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,200000,'ADICIONAL AL FLETE $200.000 POR NEGOCIACION DE LECHE',
       24476751,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 200000,
       45,'AP821390 AP821391','TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 03 – WFR160 – MANIZALES VILLAMARIA, 2 aux, ADICIONAL $200.000 NEGOCIACION LECHE
        precio = tabla + 200.000 | AP 26137 26119 | FEP 21415 | T VALOR: 11.382.381 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'WFR160','26137 26119 21415','9553 7001 F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME, JOHN EDWAR GIL GOMEZ',2,
       1,200000,'ADICIONAL AL FLETE $200.000 POR NEGOCIACION DE LECHE',
       11382381,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 200000,
       64,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 04 – EYX091 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | fac FEP1201201 FEP1201194 FEP1201203 | AP 26150 26120 | FEP 21416 | T VALOR: 10.876.950 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'EYX091','26150 26120 21416','9554 7000 F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,60000,'EXTRA $60.000',
       10876950,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       51,'FEP1201201 FEP1201194 FEP1201203','TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 05 – SPU120 – MANIZALES VILLAMARIA, 1 aux, fac FEP1201195 FEP1201202
        AP 26121 | FEP1201195-202 | T VALOR: 6.360.970 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'SPU120','26121 FEP1201195 FEP1201202','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       6360970,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       46,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 06 – TRK507 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $200.000 NEGOCIACION LECHE
        precio = tabla + 200.000 | fac FEP1201200-198-193-191 | AP 26122 | FEP 21425 | T VALOR: 13.798.778 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'TRK507','26122 21425','9556 DELCENTRO F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,200000,'ADICIONAL AL FLETE $200.000 POR NEGOCIACION DE LECHE',
       13798778,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 200000,
       47,'FEP1201200 FEP1201198 FEP1201193 FEP1201191','TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 07 – WEP384 – MARMATO LA MERCED, 2 aux, ADICIONAL $200.000 BONAFONT
        precio = tabla + 200.000 | AP 26123 | T VALOR: 14.825.434 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'WEP384','26123','9557','MARMATO LA MERCED','JUAN MANUEL DELGADO NARVAEZ, CESAR AUGUSTO CASTILLO LONDOÑO',2,
       1,200000,'ADICIONAL AL FLETE $200.000 BONAFONT',
       14825434,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MARMATO LA MERCED' LIMIT 1) + 200000,
       31,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 08 – WGZ876 – AGUADAS PACORA, 2 aux
        AP 26124 | FEP 21427 | T VALOR: 22.974.500 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'WGZ876','26124 21427','9558 F','AGUADAS PACORA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO LASSO',2,
       1,0,'-',
       22974500,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='AGUADAS PACORA' LIMIT 1),
       76,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 09 – TJR835 – PALESTINA ARAUCA, 2 aux, VALOR DE FLETE $400.000 (precio fijo)
        ⚠️ precio fijo $400.000 | AP 26125 26153 | FEP 21429 | T VALOR: 9.786.007 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'TJR835','26125 26153 21429','9559 F','PALESTINA ARAUCA','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'VALOR DE FLETE $400.000',
       9786007,400000,
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJR835' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE ───────────────────────────────────── */

/* 10 – WHM896 – ARMENIA, 1 aux, fac AP822102
        AP 26126 | T VALOR: 4.086.356 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'WHM896','26126','9601 ÉXITO','ARMENIA','YEISON DAVID RENDON SOTO',1,
       1,0,'-',
       4086356,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       22,'AP822102','TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* 11 – TRL186 – ARMENIA, 2 aux
        AP 26127 | T VALOR: 6.860.821 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'TRL186','26127','9602','ARMENIA','YERFREY FLORES, GEORGE MICHAEL HIGUITA RESTREPO',2,
       1,0,'-',
       6860821,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 12 – TJX795 – ARMENIA, 2 aux
        AP 26128 | T VALOR: 7.925.921 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'TJX795','26128','9603','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'-',
       7925921,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 13 – SXF257 – QUIMBAYA, 1 aux, fac AP823423
        AP 26107 26129 | T VALOR: 9.080.606 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'SXF257','26107 26129','9604 7010','QUIMBAYA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
       1,0,'-',
       9080606,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1),
       36,'AP823423','TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 14 – WLS478 – CORDOBA PIJAO BVISTA, 1 aux
        AP 26130 | FEP 21418 | T VALOR: 6.621.870 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'WLS478','26130 21418','9605 F','CORDOBA PIJAO BVISTA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
       1,0,'-',
       6621870,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CORDOBA PIJAO BVISTA' LIMIT 1),
       28,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 15 – EQN953 – SALENTO, 1 aux, VALOR DE FLETE $350.000 (precio fijo)
        ⚠️ precio fijo $350.000 | AP 26106 26131 | FEP 21430 | T VALOR: 5.933.988 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'EQN953','26106 26131 21430','9606 9600 F','SALENTO','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'VALOR DE FLETE $350.000',
       5933988,350000,
       32,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQN953' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 16 – WFV015 – PEREIRA-DOSQUEBRADAS, sin aux, VALOR DE FLETE $300.000 (precio fijo)
        ⚠️ precio fijo $300.000 | AP 26057TSS 26054TSS | T VALOR: 2.535.823 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'WFV015','26057TSS 26054TSS','9460 TSS','PEREIRA - DOSQUEBRADAS',NULL,0,
       1,0,'VALOR DE FLETE $300.000 INCLUYE ENTREGA',
       2535823,300000,
       19,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 17 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26109 | T VALOR: 6.404.198 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'SMO183','26109','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       6404198,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       53,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 18 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26110 | FEP 21419 | T VALOR: 8.267.435 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'VZD334','26110 21419','9454 F','PEREIRA - DOSQUEBRADAS','QUEBIN ANDRES LOTERO ZAPATA',1,
       1,0,'-',
       8267435,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       46,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 19 – WHN317 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26111 | T VALOR: 6.229.630 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'WHN317','26111','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       6229630,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       45,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 20 – SPQ814 – SANTA ROSA, 1 aux
        AP 26112 | T VALOR: 8.584.437 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'SPQ814','26112','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       8584437,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 21 – LUM993 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 26113 | T VALOR: 12.617.048 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'LUM993','26113','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       12617048,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       63,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LUM993' AND v.razon_social='TYM' LIMIT 1;

/* 22 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26055TSS 26114 | T VALOR: 5.028.254 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'PEK019','26055TSS 26114','9458 TSS','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       5028254,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 23 – MAT480 – PEREIRA-DOSQUEBRADAS, 1 aux [2do flete del día]
        AP 26115 26151 | T VALOR: 7.418.368 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'MAT480','26115 26151','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS',1,
       1,0,'-',
       7418368,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='MAT480' AND v.razon_social='TYM' LIMIT 1;

/* 24 – WLC133 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 26116 | T VALOR: 8.088.691 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'WLC133','26116','9460','PEREIRA - DOSQUEBRADAS','MARLON MOISES MURILLO RAMIREZ, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       8088691,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       65,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 25 – TNH494 – CARTAGO, 1 aux
        AP 26104 26117 | T VALOR: 9.905.658 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'TNH494','26104 26117','9461 9450','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       9905658,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 26 – EQY944 – PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26132 | FEP 21420 | T VALOR: 10.144.678 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'EQY944','26132 21420','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,60000,'EXTRA $60.000',
       10144678,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
       68,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 27 – WTN748 – ANSERMA NUEVO 2T, 1 aux
        AP 26133 | FEP 21422 | T VALOR: 4.624.058 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'WTN748','26133 21422','7005 F','ANSERMA NUEVO 2T','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'-',
       4624058,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ANSERMA NUEVO 2T' LIMIT 1),
       29,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 28 – ERK303 – BALBOA LA CELIA, 1 aux
        AP 26134 | FEP 21397 | T VALOR: 7.764.194 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'ERK303','26134 21397','7006 F','BALBOA LA CELIA','ROVINSON TORRES RIVERA',1,
       1,0,'-',
       7764194,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BALBOA LA CELIA' LIMIT 1),
       39,NULL,'TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 29 – JVM223 – ANSERMA, 2 aux
        AP 26105 26135 | FEP 21423 | T VALOR: 18.715.541 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','ALPINA',v.conductor,'JVM223','26105 26135 21423','7007 9451 F','ANSERMA','LUIS CARLOS CADAVID RESTREPO, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'-',
       18715541,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ANSERMA' LIMIT 1),
       53,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 30 – TRF860 – FLEISCHMANN CARTAGO 2T
        FEP 21424 21421 | T VALOR: 5.576.545 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','FLEISCHMANN',v.conductor,'TRF860','21424 21421','FLEISCHMANN','CARTAGO 2T','JULIAN DAVID RODRIGUEZ MONTOYA',1,
       1,0,'-',
       5576545,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       36,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRF860' AND v.razon_social='TYM' LIMIT 1;

/* 31 – SQB119 – FLEISCHMANN PEREIRA-DOSQUEBRADAS
        FEP 21410 21433 | T VALOR: 4.759.209 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-02','Miércoles','FLEISCHMANN',v.conductor,'SQB119','21410 21433','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       4759209,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-12-02'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('MAT480'),('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('WGZ876'),('TJR835'),
  ('WHM896'),('TRL186'),('TJX795'),('SXF257'),('WLS478'),('EQN953'),
  ('WFV015'),('SMO183'),('VZD334'),('WHN317'),('SPQ814'),('LUM993'),
  ('PEK019'),('WLC133'),('TNH494'),('EQY944'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('TRF860'),('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-12-02'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
