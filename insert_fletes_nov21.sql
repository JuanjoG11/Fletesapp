/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: SÁBADO 21 NOVIEMBRE 2026
   Generado: 2026-11-21

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SMH182   MANIZALES VILLAMARIA, sin aux, VALOR DE FLETE $700.000 (precio fijo), fac AP812877-879-899-900 (AP 25767 7001)
     - SYU652   MANIZALES VILLAMARIA, 1 aux (AP 25770 + FEP1200404)
     - WFR160   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $50.000 NEGOCIACION, fac AP812878 (AP 25771 + FEP 21289)
     - EYX091   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $120.000 ENTREGA NEGOCIACION+DERIVADOS, fac AP812898 (AP 25772 + FEP 21290)
     - SPU120   MANIZALES VILLAMARIA, 1 aux (AP 25725TSS 25773 + FEP 21291)
     - TRK507   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $350.000 NEGOCIACION+DERIVADOS, fac FEP1200412 (AP 25774 25786 + FEP 21293 21292)
     - WEP384   QUINCHIA, 2 aux (AP 25775 25787 + FEP 21264)
     - MAT480   CHINCHINA, 2 aux (AP 25777 + FEP 21283)
     - WFV015   ARMENIA, 1 aux, EXTRA $60.000 (AP 25796)
     - TRL186   ARMENIA, 1 aux (AP 25767 25797)
     - EQN953   CALARCA, 2 aux, VALOR DE FLETE $700.000 NEGOCIACION (precio fijo) (AP 25755 25798 + FEP 21279)
     - SXF257   MONTENEGRO PTAPAO, 2 aux, fac AP810399 (AP 25752TSS 25799 + FEP 21269)
     - WLS478   TEBAIDA, 2 aux, fac AP813079 AP813081 AP813082 (AP 25778)
     - WHM896   CIRCASIA, 1 aux (AP 25764 25779 + FEP 21280)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25788)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux, EXTRAS PENDIENTES 2 $120.000 (AP 25739TSS 25789)
     - WGZ876   PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000 NO CONOCEN RUTA (AP 25740TSS 25790)
     - SPQ814   SANTA ROSA, 1 aux (AP 25791 + FEP 21285)
     - WHN317   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25792)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25743TSS 25793)
     - TTL256   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25794)
     - WLC133   PEREIRA-DOSQUEBRADAS, 2 aux (AP 25795)
     - EQY944   PEREIRA-DOSQUEBRADAS, 1 aux, 0 pedidos (AP 25702TSS)
     - TJX795   CARTAGO, 2 aux (AP 25761 + FEP 21275)
     - SXE499   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25800)
     - WTN748   EL AGUILA VILLA NUEVA, 1 aux, VALOR DE FLETE $480.000 (precio fijo) (AP 25801)
     - ERK303   LA VIRGINIA, 2 aux, fac AP810411 AP810412 AP810413 (AP 25780 + FEP 21281)
     - JVM223   MISTRATO, 2 aux (AP 25763 25781 + FEP 21274)
     - SQB119   FLEISCHMANN ARMENIA (FEP 21286 21284)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SMH182'),('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('MAT480'),
  ('WFV015'),('TRL186'),('EQN953'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('WGZ876'),('SPQ814'),('WHN317'),('PEK019'),
  ('TTL256'),('WLC133'),('EQY944'),('TJX795'),('SXE499'),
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
WHERE fecha = '2026-11-21'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 21‑Nov‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SMH182 – MANIZALES VILLAMARIA, sin aux, VALOR DE FLETE $700.000 (precio fijo)
        fac AP812877-879-899-900 | AP 25767 7001 | T VALOR: 17.448.034 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'SMH182','7001 PARQUE/PRADERA','7001 PARQUE/PRADERA','MANIZALES VILLAMARIA',NULL,0,
       1,0,'VALOR DE FLETE $700.000',
       17448034,700000,
       2,'AP812877-879-899-900','TYM'
FROM vehiculos v WHERE v.placa='SMH182' AND v.razon_social='TYM' LIMIT 1;

/* 02 – SYU652 – MANIZALES VILLAMARIA, 1 aux
        AP 25770 | FEP1200404 | T VALOR: 5.352.052 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'SYU652','25770 FEP1200404','9552 F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,0,'-',
       5352052,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 03 – WFR160 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $50.000 NEGOCIACION
        precio = tabla + 50.000 | fac AP812878 | AP 25771 | FEP 21289 | T VALOR: 13.363.916 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'WFR160','25771 21289','9553 FLORIDA F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,50000,'ADICIONAL AL FLETE $50.000 NEGOCIACION',
       13363916,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 50000,
       45,'AP812878','TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 04 – EYX091 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $120.000 ENTREGA NEGOCIACION+DERIVADOS
        precio = tabla + 120.000 | fac AP812898 | AP 25772 | FEP 21290 | T VALOR: 10.631.443 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'EYX091','25772 21290','9554 PALERMO F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,120000,'ADICIONAL AL FLETE $120.000 ENTREGA NEGOCIACION+DERIVADOS',
       10631443,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 120000,
       52,'AP812898','TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 05 – SPU120 – MANIZALES VILLAMARIA, 1 aux
        AP 25725TSS 25773 | FEP 21291 | T VALOR: 8.718.967 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'SPU120','25725TSS 25773 21291','9555 F TSS','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       8718967,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       64,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 06 – TRK507 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $350.000 NEGOCIACION+DERIVADOS
        precio = tabla + 350.000 | fac FEP1200412 | AP 25774 25786 | FEP 21293 21292 | T VALOR: 21.385.292 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'TRK507','25774 25786 21293 21292','9556 9550 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,350000,'ADICIONAL AL FLETE $350.000 ENTREGA DE NEGOCIACION + DERIVADOS',
       21385292,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 350000,
       29,'FEP1200412','TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 07 – WEP384 – QUINCHIA, 2 aux
        AP 25775 25787 | FEP 21264 | T VALOR: 12.821.267 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'WEP384','25775 25787 21264','9557 9559 F','QUINCHIA','JUAN MANUEL DELGADO NARVAEZ, CESAR AUGUSTO CASTILLO LONDOÑO',2,
       1,0,'-',
       12821267,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUINCHIA' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 08 – MAT480 – CHINCHINA, 2 aux
        AP 25777 | FEP 21283 | T VALOR: 11.741.129 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'MAT480','25777 21283','9559 F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       11741129,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1),
       78,NULL,'TYM'
FROM vehiculos v WHERE v.placa='MAT480' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE ───────────────────────────────────── */

/* 09 – WFV015 – ARMENIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25796 | T VALOR: 7.467.269 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'WFV015','25796','9601','ARMENIA','YEISON DAVID RENDON SOTO',1,
       1,60000,'EXTRA $60.000',
       7467269,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 60000,
       61,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 10 – TRL186 – ARMENIA, 1 aux
        AP 25767 25797 | T VALOR: 8.569.750 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'TRL186','25767 25797','9602 7008','ARMENIA','YERFREY FLORES',1,
       1,0,'-',
       8569750,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       44,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 11 – EQN953 – CALARCA, 2 aux, VALOR DE FLETE $700.000 NEGOCIACION (precio fijo)
        ⚠️ precio fijo $700.000 | AP 25755 25798 | FEP 21279 | T VALOR: 12.110.838 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'EQN953','25755 25798 21279','9603 7008 F','CALARCA','JUAN JOSE CONTRERAS HERNANDEZ, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'VALOR DE FLETE $700.000 NEGOCIACION',
       12110838,700000,
       60,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQN953' AND v.razon_social='TYM' LIMIT 1;

/* 12 – SXF257 – MONTENEGRO PTAPAO, 2 aux, fac AP810399
        AP 25752TSS 25799 | FEP 21269 | T VALOR: 12.213.745 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'SXF257','25752TSS 25799 21269','9604 F','MONTENEGRO PTAPAO','JOSE ALEXANDER CONSTAIN PERLAZA, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'-',
       12213745,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1),
       64,'AP810399','TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 13 – WLS478 – TEBAIDA, 2 aux, fac AP813079 AP813081 AP813082
        AP 25778 | T VALOR: 11.615.747 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'WLS478','25778','9605','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO, JORGE RIVILLAS',2,
       1,0,'-',
       11615747,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1),
       41,'AP813079 AP813081 AP813082','TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 14 – WHM896 – CIRCASIA, 1 aux
        AP 25764 25779 | FEP 21280 | T VALOR: 7.425.195 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'WHM896','25764 25779 21280','9606 9600 F','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'-',
       7425195,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 15 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25788 | T VALOR: 5.687.815 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'SMO183','25788','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       5687815,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 16 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux, EXTRAS PENDIENTES 2 $120.000
        precio = tabla + 120.000 | AP 25739TSS 25789 | T VALOR: 8.268.925 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'VZD334','25739TSS 25789','9454 TSS','PEREIRA - DOSQUEBRADAS','JUAN DAVID RICO SANCHEZ',1,
       1,120000,'EXTRAS PENDIENTES 2 $120.000',
       8268925,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 120000,
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 17 – WGZ876 – PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000 NO CONOCEN RUTA
        precio = tabla + 60.000 | AP 25740TSS 25790 | T VALOR: 6.913.722 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'WGZ876','25740TSS 25790','9455 TSS','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,60000,'EXTRA $60.000 NO CONOCEN RUTA',
       6913722,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
       57,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 18 – SPQ814 – SANTA ROSA, 1 aux
        AP 25791 | FEP 21285 | T VALOR: 5.784.725 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'SPQ814','25791 21285','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       5784725,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 19 – WHN317 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25792 | T VALOR: 6.686.019 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'WHN317','25792','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       6686019,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 20 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25743TSS 25793 | T VALOR: 6.883.863 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'PEK019','25743TSS 25793','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       6883863,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 21 – TTL256 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25794 | T VALOR: 6.444.441 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'TTL256','25794','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS',1,
       1,0,'-',
       6444441,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 22 – WLC133 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 25795 | T VALOR: 12.740.501 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'WLC133','25795','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, JOHN EDWAR GIL GOMEZ',2,
       1,0,'-',
       12740501,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       63,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 23 – EQY944 – PEREIRA-DOSQUEBRADAS, 1 aux, 0 pedidos (solo planilla TSS)
        AP 25702TSS | T VALOR: $0 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'EQY944','25702TSS','9460 TSS','PEREIRA - DOSQUEBRADAS','MARLON MOISES MURILLO RAMIREZ',1,
       1,0,'-',
       0,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       0,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* 24 – TJX795 – CARTAGO, 2 aux
        AP 25761 | FEP 21275 | T VALOR: 10.532.374 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'TJX795','25761 21275','9461 F','CARTAGO','OSCAR MAURICIO RESTREPO MORENO, GEORGE MICHAEL HIGUITA RESTREPO',2,
       1,0,'-',
       10532374,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       59,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 25 – SXE499 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25800 | T VALOR: 8.225.657 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'SXE499','25800','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,0,'-',
       8225657,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXE499' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 26 – WTN748 – EL AGUILA VILLA NUEVA, 1 aux, VALOR DE FLETE $480.000 (precio fijo)
        ⚠️ precio fijo $480.000 | AP 25801 | T VALOR: 5.094.194 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'WTN748','25801','7005','EL AGUILA VILLA NUEVA','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'VALOR DE FLETE $480.000',
       5094194,480000,
       15,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 27 – ERK303 – LA VIRGINIA, 2 aux, fac AP810411 AP810412 AP810413
        AP 25780 | FEP 21281 | T VALOR: 12.912.654 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'ERK303','25780 21281','7006 F','LA VIRGINIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       12912654,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='LA VIRGINIA' LIMIT 1),
       64,'AP810411 AP810412 AP810413','TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 28 – JVM223 – MISTRATO, 2 aux
        AP 25763 25781 | FEP 21274 | T VALOR: 15.409.090 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','ALPINA',v.conductor,'JVM223','25763 25781 21274','7007 9451 F','MISTRATO','LUIS CARLOS CADAVID RESTREPO, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       15409090,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MISTRATO' LIMIT 1),
       66,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 29 – SQB119 – FLEISCHMANN ARMENIA
        FEP 21286 21284 | T VALOR: 7.323.923 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-21','Sábado','FLEISCHMANN',v.conductor,'SQB119','21286 21284','FLEISCHMANN','ARMENIA','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       7323923,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-11-21'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SMH182'),('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('MAT480'),
  ('WFV015'),('TRL186'),('EQN953'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('WGZ876'),('SPQ814'),('WHN317'),('PEK019'),
  ('TTL256'),('WLC133'),('EQY944'),('TJX795'),('SXE499'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-11-21'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
