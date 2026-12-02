/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MIÉRCOLES 25 NOVIEMBRE 2026
   Generado: 2026-11-25

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux (AP 25889 + FEP 21333)
     - WFR160   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $100.000 ENTREGA SUPER (AP 25890 25907 + FEP 21334)
     - EYX091   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000 (AP 25904 25891 + FEP 21335)
     - SPU120   MANIZALES VILLAMARIA, 1 aux (AP 25892 + FEP 21336)
     - TRK507   MANIZALES VILLAMARIA, 1 aux (AP 25893 + FEP 21337)
     - WEP384   MARMATO LA MERCED, 2 aux (AP 25894)
     - WGZ876   AGUADAS PACORA, 2 aux (AP 25858 25895 + FEP 21320)
     - TJX795   PALESTINA ARAUCA, 2 aux (AP 25896 + FEP 21321 21322)
     - WFV015   ARMENIA, 1 aux (AP 25806 25919)
     - TRL186   ARMENIA, 1 aux, fac AP815589 (AP 25920)
     - EQY944   ARMENIA, 2 aux (AP 25837TSS 25901)
     - SXF257   QUIMBAYA, 2 aux (AP 25906 25921)
     - WLS478   CORDOBA PIJAO BVISTA, 1 aux (AP 25897 + FEP 21325)
     - WHM896   SALENTO, 1 aux (AP 25905 25898 + FEP 21323)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25910)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25869TSS)
     - MAT480   PEREIRA-DOSQUEBRADAS, aux APOYO VENDEDOR ⚠️ confirmar nombre (AP 25911)
     - LUM993   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25912)
     - SPQ814   SANTA ROSA, 1 aux (AP 25913)
     - WHN317   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25914)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25915)
     - TTL256   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25916)
     - WLC133   PEREIRA-DOSQUEBRADAS, 2 aux (AP 25917)
     - TNH494   CARTAGO, 1 aux (AP 25902 25918)
     - SXE499   PEREIRA-DOSQUEBRADAS, 1 aux, fac AP815528 (AP 25922 + FEP 21331)
     - WTN748   ANSERMA NUEVO 2T, 1 aux (AP 25923 + FEP 21314)
     - ERK303   BALBOA LA CELIA, 1 aux (AP 25899 + FEP 21329)
     - JVM223   ANSERMA, 2 aux (AP 25900 25903 + FEP 21326)
     - TRF860   FLEISCHMANN CARTAGO 2T, VALOR DE FLETE $350.000 (precio fijo) (FEP 21328 21327)
     - SQB119   FLEISCHMANN PEREIRA-DOSQUEBRADAS (FEP 21338 + FEP1200716)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('WGZ876'),('TJX795'),
  ('WFV015'),('TRL186'),('EQY944'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('MAT480'),('LUM993'),('SPQ814'),('WHN317'),
  ('PEK019'),('TTL256'),('WLC133'),('TNH494'),('SXE499'),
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
WHERE fecha = '2026-11-25'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 25‑Nov‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux
        AP 25889 | FEP 21333 | T VALOR: 9.596.840 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'SYU652','25889 21333','9552 F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,0,'-',
       9596840,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $100.000 ENTREGA SUPER
        precio = tabla + 100.000 | AP 25890 25907 | FEP 21334 | T VALOR: 12.410.650 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'WFR160','25890 25907 21334','9553 7001 F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,100000,'ADICIONAL AL FLETE $100.000 ENTREGA DE SUPER',
       12410650,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 100000,
       61,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 25904 25891 | FEP 21335 | T VALOR: 9.483.545 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'EYX091','25904 25891 21335','9554 7000 F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,60000,'EXTRA $60.000',
       9483545,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       57,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – SPU120 – MANIZALES VILLAMARIA, 1 aux
        AP 25892 | FEP 21336 | T VALOR: 6.104.519 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'SPU120','25892 21336','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       6104519,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPU120' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TRK507 – MANIZALES VILLAMARIA, 1 aux
        AP 25893 | FEP 21337 | T VALOR: 7.774.885 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'TRK507','25893 21337','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,0,'-',
       7774885,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       42,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – MARMATO LA MERCED, 2 aux
        AP 25894 | T VALOR: 13.376.840 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'WEP384','25894','9557','MARMATO LA MERCED','JUAN MANUEL DELGADO NARVAEZ, JOHN EDWAR GIL GOMEZ',2,
       1,0,'-',
       13376840,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MARMATO LA MERCED' LIMIT 1),
       38,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – WGZ876 – AGUADAS PACORA, 2 aux
        AP 25858 25895 | FEP 21320 | T VALOR: 17.357.945 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'WGZ876','25858 25895 21320','9558 F','AGUADAS PACORA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO LASSO',2,
       1,0,'-',
       17357945,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='AGUADAS PACORA' LIMIT 1),
       78,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 08 – TJX795 – PALESTINA ARAUCA, 2 aux
        AP 25896 | FEP 21321 21322 | T VALOR: 9.723.638 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'TJX795','25896 21321 21322','9559 F','PALESTINA ARAUCA','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       9723638,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PALESTINA ARAUCA' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE ───────────────────────────────────── */

/* 09 – WFV015 – ARMENIA, 1 aux
        AP 25806 25919 | T VALOR: 7.384.143 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'WFV015','25806 25919','9601 7009 TSS','ARMENIA','YEISON DAVID RENDON SOTO',1,
       1,0,'-',
       7384143,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       53,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 10 – TRL186 – ARMENIA, 1 aux, fac AP815589
        AP 25920 | T VALOR: 6.397.133 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'TRL186','25920','9602 LA16','ARMENIA','YERFREY FLORES',1,
       1,0,'-',
       6397133,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       59,'AP815589','TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 11 – EQY944 – ARMENIA, 2 aux
        AP 25837TSS 25901 | T VALOR: 7.832.306 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'EQY944','25837TSS 25901','9603 TSS','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       7832306,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* 12 – SXF257 – QUIMBAYA, 2 aux
        AP 25906 25921 | T VALOR: 12.084.541 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'SXF257','25906 25921','9604 7010','QUIMBAYA','CESAR AUGUSTO CASTILLO LONDOÑO, GEORGE MICHAEL HIGUITA RESTREPO',2,
       1,0,'-',
       12084541,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1),
       32,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 13 – WLS478 – CORDOBA PIJAO BVISTA, 1 aux
        AP 25897 | FEP 21325 | T VALOR: 6.168.698 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'WLS478','25897 21325','9605 F','CORDOBA PIJAO BVISTA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
       1,0,'-',
       6168698,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CORDOBA PIJAO BVISTA' LIMIT 1),
       40,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 14 – WHM896 – SALENTO, 1 aux
        AP 25905 25898 | FEP 21323 | T VALOR: 7.929.435 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'WHM896','25905 25898 21323','9606 9600 F','SALENTO','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'-',
       7929435,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SALENTO' LIMIT 1),
       33,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 15 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25910 | T VALOR: 5.943.941 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'SMO183','25910','9453','PEREIRA - DOSQUEBRADAS','MARLON MOISES MURILLO RAMIREZ',1,
       1,0,'-',
       5943941,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 16 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25869TSS | T VALOR: 7.254.341 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'VZD334','25869TSS','9454 TSS','PEREIRA - DOSQUEBRADAS','QUEBIN ANDRES LOTERO ZAPATA',1,
       1,0,'-',
       7254341,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       44,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 17 – MAT480 – PEREIRA-DOSQUEBRADAS, 1 aux
        ⚠️ auxiliar registrado como 'APOYO VENDEDOR' — pendiente confirmar nombre real
        AP 25911 | T VALOR: 6.251.373 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'MAT480','25911','9454','PEREIRA - DOSQUEBRADAS','APOYO VENDEDOR',1,
       1,0,'-',
       6251373,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       38,NULL,'TYM'
FROM vehiculos v WHERE v.placa='MAT480' AND v.razon_social='TYM' LIMIT 1;

/* 18 – LUM993 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25912 | T VALOR: 5.099.249 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'LUM993','25912','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       5099249,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       48,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LUM993' AND v.razon_social='TYM' LIMIT 1;

/* 19 – SPQ814 – SANTA ROSA, 1 aux
        AP 25913 | T VALOR: 5.866.208 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'SPQ814','25913','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       5866208,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 20 – WHN317 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25914 | T VALOR: 7.069.781 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'WHN317','25914','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       7069781,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 21 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25915 | T VALOR: 6.510.711 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'PEK019','25915','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       6510711,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       57,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 22 – TTL256 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25916 | T VALOR: 6.755.630 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'TTL256','25916','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS',1,
       1,0,'-',
       6755630,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 23 – WLC133 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 25917 | T VALOR: 6.404.977 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'WLC133','25917','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'-',
       6404977,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       67,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 24 – TNH494 – CARTAGO, 1 aux
        AP 25902 25918 | T VALOR: 8.178.725 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'TNH494','25902 25918','9461 9450','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       8178725,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 25 – SXE499 – PEREIRA-DOSQUEBRADAS, 1 aux, fac AP815528
        AP 25922 | FEP 21331 | T VALOR: 8.029.709 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'SXE499','25922 21331','7004 TSS F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,0,'-',
       8029709,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       61,'AP815528','TYM'
FROM vehiculos v WHERE v.placa='SXE499' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 26 – WTN748 – ANSERMA NUEVO 2T, 1 aux
        AP 25923 | FEP 21314 | T VALOR: 5.828.541 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'WTN748','25923 21314','7005 F','ANSERMA NUEVO 2T','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'-',
       5828541,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ANSERMA NUEVO 2T' LIMIT 1),
       34,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 27 – ERK303 – BALBOA LA CELIA, 1 aux
        AP 25899 | FEP 21329 | T VALOR: 7.838.287 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'ERK303','25899 21329','7006 F','BALBOA LA CELIA','ROVINSON TORRES RIVERA',1,
       1,0,'-',
       7838287,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BALBOA LA CELIA' LIMIT 1),
       39,NULL,'TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 28 – JVM223 – ANSERMA, 2 aux
        AP 25900 25903 | FEP 21326 | T VALOR: 17.223.101 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','ALPINA',v.conductor,'JVM223','25900 25903 21326','7007 9451 F','ANSERMA','LUIS CARLOS CADAVID RESTREPO, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       17223101,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ANSERMA' LIMIT 1),
       57,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 29 – TRF860 – FLEISCHMANN CARTAGO 2T, VALOR DE FLETE $350.000 (precio fijo)
        ⚠️ precio fijo $350.000 | FEP 21328 21327 | T VALOR: 5.550.800 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','FLEISCHMANN',v.conductor,'TRF860','21328 21327','FLEISCHMANN','CARTAGO 2T','JULIAN DAVID RODRIGUEZ MONTOYA',1,
       1,0,'VALOR DE FLETE $350.000',
       5550800,350000,
       38,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRF860' AND v.razon_social='TYM' LIMIT 1;

/* 30 – SQB119 – FLEISCHMANN PEREIRA-DOSQUEBRADAS
        FEP 21338 | FEP1200716 | T VALOR: 4.856.479 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-25','Miércoles','FLEISCHMANN',v.conductor,'SQB119','21338 FEP1200716','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       4856479,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-11-25'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('SPU120'),('TRK507'),
  ('WEP384'),('WGZ876'),('TJX795'),
  ('WFV015'),('TRL186'),('EQY944'),('SXF257'),('WLS478'),('WHM896'),
  ('SMO183'),('VZD334'),('MAT480'),('LUM993'),('SPQ814'),('WHN317'),
  ('PEK019'),('TTL256'),('WLC133'),('TNH494'),('SXE499'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('TRF860'),('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-11-25'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
