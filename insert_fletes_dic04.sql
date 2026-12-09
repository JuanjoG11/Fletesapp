/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: VIERNES 4 DICIEMBRE 2026
   Generado: 2026-12-04

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux (AP 26211 26214)
     - WFR160   MANIZALES VILLAMARIA, 1 aux, fac AP822689 AP822707 (AP 26209 26215 + FEP 21475)
     - EYX091   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000 (AP 26216 + FEP 21476)
     - SPU120   MANIZALES VILLAMARIA, 1 aux (AP 26217 + FEP 21474 21477)
     - TJX795   MANIZALES VILLAMARIA, 1 aux (AP 26188 26218)
     - WEP384   IRRA LA FELISA VER RIOSUCIO, 1 aux (AP 26219)
     - WGZ876   PACORA SALAMINA, 2 aux (AP 26154 26197 26189 + FEP 21445)
     - TJR835   CHINCHINA, 2 aux (AP 26210 + FEP 21471)
     - LJS051   SUPIA RIOSUCIO SUPER, 1 aux, EXTRA $60.000 ⚠️ placa nueva (AP 26201)
     - TUL630   CHINCHINA, sin aux, VALOR DE FLETE $800.000 (precio fijo), fac AP826218 AP824632-634 (AP 26205)
     - WFV015   ARMENIA, 1 aux, EXTRA $60.000 (AP 26207 26236)
     - TRL186   ARMENIA, 1 aux (AP 26237 26198)
     - EQN953   CALARCA, 1 aux, VALOR DE FLETE $600.000 (precio fijo) (AP 26206 26238 + FEP 21463 21466)
     - SXF257   MONTENEGRO PTAPAO, 1 aux (AP 26239 + FEP 21450)
     - WLS478   TEBAIDA, 2 aux (AP 26221 26208)
     - WHM896   CIRCASIA, 1 aux (AP 26202 26222 + FEP 21465)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26226)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26227)
     - WHN317   PEREIRA-DOSQUEBRADAS, 2 aux (AP 26228)
     - TMZ674   PEREIRA-DOSQUEBRADAS, 1 aux, ⚠️ aux SANTIAGO VELASQUEZ pendiente nombre completo (AP 26181)
     - SPQ814   SANTA ROSA, 1 aux (AP 26229 + FEP 21473)
     - TUL630   PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000 [2do flete] (AP 26230)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26231)
     - LUM993   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26232)
     - WLC133   PEREIRA-DOSQUEBRADAS, 2 aux (AP 26233)
     - TNH494   CARTAGO, 1 aux (AP 26234)
     - EQY944   PEREIRA-DOSQUEBRADAS, 1 aux (AP 26240)
     - WTN748   CARTAGO 2T, 1 aux, fac AP824844 (AP 26241)
     - ERK303   LA VIRGINIA, 2 aux, fac AP824845-847 (AP 26223 + FEP 21467 21468)
     - JVM223   MISTRATO, 2 aux (AP 26200 26224 + FEP 21470)
     - SQB119   FLEISCHMANN ARMENIA (FEP 21469 21472)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TJX795'),
  ('WEP384'),('WGZ876'),('TJR835'),('LJS051'),('TUL630'),
  ('WFV015'),('TRL186'),('EQN953'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('WHN317'),('TMZ674'),('SPQ814'),
  ('PEK019'),('LUM993'),('WLC133'),('TNH494'),('EQY944'),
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
WHERE fecha = '2026-12-04'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 04‑Dic‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux
        AP 26211 26214 | T VALOR: 8.403.618 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'SYU652','26211 26214','9552 9560 F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,0,'-',
       8403618,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 1 aux, fac AP822689 AP822707
        AP 26209 26215 | FEP 21475 | T VALOR: 9.546.518 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'WFR160','26209 26215 21475','9553 9550 F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,0,'-',
       9546518,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       51,'AP822689 AP822707','TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26216 | FEP 21476 | T VALOR: 10.673.891 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'EYX091','26216 21476','9554 F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,60000,'EXTRA $60.000',
       10673891,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – SPU120 – MANIZALES VILLAMARIA, 1 aux
        AP 26217 | FEP 21474 21477 | T VALOR: 11.469.389 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'SPU120','26217 21474 21477','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       11469389,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       65,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TJX795 – MANIZALES VILLAMARIA, 1 aux
        AP 26188 26218 | T VALOR: 12.597.344 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'TJX795','26188 26218','9556 9550 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,0,'-',
       12597344,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       44,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – IRRA LA FELISA VER RIOSUCIO, 1 aux
        AP 26219 | T VALOR: 10.153.912 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'WEP384','26219','9557 F','IRRA LA FELISA VER RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ',1,
       1,0,'-',
       10153912,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='IRRA LA FELISA VER RIOSUCIO' LIMIT 1),
       26,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – WGZ876 – PACORA SALAMINA, 2 aux
        AP 26154 26197 26189 | FEP 21445 | T VALOR: 18.779.553 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'WGZ876','26154 26197 26189 21445','9558 F','PACORA SALAMINA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO LASSO',2,
       1,0,'-',
       18779553,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PACORA SALAMINA' LIMIT 1),
       92,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 08 – TJR835 – CHINCHINA, 2 aux
        AP 26210 | FEP 21471 | T VALOR: 12.210.047 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'TJR835','26210 21471','9559 F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       12210047,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1),
       80,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJR835' AND v.razon_social='TYM' LIMIT 1;

/* 09 – LJS051 – SUPIA RIOSUCIO SUPER, 1 aux, EXTRA $60.000
        ⚠️ SUPIA RIOSUCIO SUPER no está en precios_fletes — precio fijo $625.000 base + $60.000 = $685.000
        ⚠️ placa nueva — verificar que exista en vehiculos
        AP 26201 | T VALOR: 10.406.346 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'LJS051','26201','9560','SUPIA RIOSUCIO SUPER','CESAR AUGUSTO CASTILLO LONDOÑO',1,
       1,60000,'EXTRA $60.000',
       10406346,685000,
       10,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LJS051' AND v.razon_social='TYM' LIMIT 1;

/* 10 – TUL630 – CHINCHINA, sin aux, VALOR DE FLETE $800.000 (precio fijo)
        ⚠️ precio fijo $800.000 | fac AP826218 AP824632-634 | AP 26205 | T VALOR: 16.754.551 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'TUL630','26205','7002','CHINCHINA',NULL,0,
       1,0,'VALOR DE FLETE $800.000 ENTREGA DE SUPER EN MANIZALES Y CHINCHINA',
       16754551,800000,
       6,'AP826218 AP824632 AP824633 AP824634','TYM'
FROM vehiculos v WHERE v.placa='TUL630' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE ───────────────────────────────────── */

/* 11 – WFV015 – ARMENIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26207 26236 | T VALOR: 13.069.299 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'WFV015','26207 26236','9601 7009','ARMENIA','YEISON DAVID RENDON SOTO',1,
       1,60000,'EXTRA $60.000',
       13069299,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 60000,
       71,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 12 – TRL186 – ARMENIA, 1 aux
        AP 26237 26198 | T VALOR: 11.739.696 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'TRL186','26237 26198','9602','ARMENIA','YERFREY FLORES',1,
       1,0,'-',
       11739696,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 13 – EQN953 – CALARCA, 1 aux, VALOR DE FLETE $600.000 (precio fijo)
        ⚠️ precio fijo $600.000 | AP 26206 26238 | FEP 21463 21466 | T VALOR: 12.828.887 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'EQN953','26206 26238 21463 21466','9603 7008 F','CALARCA','JUAN JOSE CONTRERAS HERNANDEZ',1,
       1,0,'VALOR DE FLETE $600.000 ABONO A PLACA',
       12828887,600000,
       71,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQN953' AND v.razon_social='TYM' LIMIT 1;

/* 14 – SXF257 – MONTENEGRO PTAPAO, 1 aux
        AP 26239 | FEP 21450 | T VALOR: 8.502.645 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'SXF257','26239 21450','9604 F','MONTENEGRO PTAPAO','JOSE ALEXANDER CONSTAIN PERLAZA',1,
       1,0,'-',
       8502645,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 15 – WLS478 – TEBAIDA, 2 aux
        AP 26221 26208 | T VALOR: 13.890.471 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'WLS478','26221 26208','9605 7010','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO, JUAN DAVID RICO SANCHEZ',2,
       1,0,'-',
       13890471,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1),
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 16 – WHM896 – CIRCASIA, 1 aux
        AP 26202 26222 | FEP 21465 | T VALOR: 7.929.890 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'WHM896','26202 26222 21465','9606 9600 F','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'-',
       7929890,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1),
       39,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 17 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26226 | T VALOR: 8.362.817 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'SMO183','26226','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       8362817,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       67,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 18 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26227 | T VALOR: 9.598.229 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'VZD334','26227','9454','PEREIRA - DOSQUEBRADAS','QUEBIN ANDRES LOTERO ZAPATA',1,
       1,0,'-',
       9598229,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 19 – WHN317 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 26228 | T VALOR: 9.191.298 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'WHN317','26228','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'-',
       9191298,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       62,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 20 – TMZ674 – PEREIRA-DOSQUEBRADAS, 1 aux
        ⚠️ auxiliar 'SANTIAGO VELASQUEZ' — pendiente nombre completo
        AP 26181 | T VALOR: 8.269.090 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'TMZ674','26181','9455 TSS','PEREIRA - DOSQUEBRADAS','SANTIAGO VELASQUEZ',1,
       1,0,'-',
       8269090,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       59,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TMZ674' AND v.razon_social='TYM' LIMIT 1;

/* 21 – SPQ814 – SANTA ROSA, 1 aux
        AP 26229 | FEP 21473 | T VALOR: 7.817.162 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'SPQ814','26229 21473','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       7817162,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       67,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 22 – TUL630 – PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000 [2do flete del día]
        precio = tabla + 60.000 | AP 26230 | T VALOR: 9.597.834 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'TUL630','26230','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,60000,'EXTRA $60.000',
       9597834,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TUL630' AND v.razon_social='TYM' LIMIT 1;

/* 23 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26231 | T VALOR: 8.429.310 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'PEK019','26231','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       8429310,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 24 – LUM993 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26232 | T VALOR: 7.394.163 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'LUM993','26232','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS',1,
       1,0,'-',
       7394163,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       53,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LUM993' AND v.razon_social='TYM' LIMIT 1;

/* 25 – WLC133 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 26233 | T VALOR: 15.268.046 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'WLC133','26233','9460','PEREIRA - DOSQUEBRADAS','GEORGE MICHAEL HIGUITA RESTREPO, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       15268046,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       72,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 26 – TNH494 – CARTAGO, 1 aux
        AP 26234 | T VALOR: 12.918.331 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'TNH494','26234','9461 F','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       12918331,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       58,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 27 – EQY944 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26240 | T VALOR: 11.090.798 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'EQY944','26240','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,0,'-',
       11090798,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       63,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 28 – WTN748 – CARTAGO 2T, 1 aux, fac AP824844
        AP 26241 | T VALOR: 10.679.046 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'WTN748','26241','7005 MERCAMOS','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'-',
       10679046,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1),
       44,'AP824844','TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 29 – ERK303 – LA VIRGINIA, 2 aux, fac AP824845-847
        AP 26223 | FEP 21467 21468 | T VALOR: 16.360.201 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'ERK303','26223 21467 21468','7006 F','LA VIRGINIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       16360201,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='LA VIRGINIA' LIMIT 1),
       64,'AP824845 AP824846 AP824847','TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 30 – JVM223 – MISTRATO, 2 aux
        AP 26200 26224 | FEP 21470 | T VALOR: 16.818.587 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','ALPINA',v.conductor,'JVM223','26200 26224 21470','7007 9451 F','MISTRATO','LUIS CARLOS CADAVID RESTREPO, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'-',
       16818587,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MISTRATO' LIMIT 1),
       65,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 31 – SQB119 – FLEISCHMANN ARMENIA
        FEP 21469 21472 | T VALOR: 5.650.307 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-04','Viernes','FLEISCHMANN',v.conductor,'SQB119','21469 21472','FLEISCHMANN','ARMENIA','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       5650307,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-12-04'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TJX795'),
  ('WEP384'),('WGZ876'),('TJR835'),('LJS051'),('TUL630'),
  ('WFV015'),('TRL186'),('EQN953'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('WHN317'),('TMZ674'),('SPQ814'),
  ('PEK019'),('LUM993'),('WLC133'),('TNH494'),('EQY944'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-12-04'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
