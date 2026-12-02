/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: LUNES 23 NOVIEMBRE 2026
   Generado: 2026-11-23

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux, fac AP812881 (AP 25808 + FEP 21298)
     - WFR160   MANIZALES VILLAMARIA, 1 aux (AP 25809 + FEP 21296 21299)
     - EYX091   MANIZALES VILLAMARIA, 1 aux (AP 25810 + FEP 21300)
     - TJX795   MANIZALES VILLAMARIA, 1 aux (AP 25811 + FEP 21291TSS)
     - TRK507   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $30.000 NEGOCIACION, fac AP811731 AP811735 (AP 25812 + FEP 21297)
     - WEP384   IRRA LA FELISA VER RIOSUCIO, 2 aux (AP 25813 + FEP 21265)
     - WGZ876   ARANZAZU FILADELFIA, 1 aux (AP 25776 + FEP 21278)
     - MAT480   CHINCHINA, 2 aux, fac AP811729 AP811730 (AP 25814)
     - WFV015   ARMENIA, 1 aux (AP 25796TSS 25835 25807)
     - TRL186   ARMENIA, 2 aux (AP 25806 25836)
     - EQY944   ARMENIA, 2 aux, fac AP813080 (AP 25798TSS 25837)
     - SXF257   QUIMBAYA, 1 aux, fac AP810399 (AP 25799TSS 25838 + FEP 21294)
     - WLS478   GENOVA, 1 aux (AP 25815)
     - WHM896   CAIMO BARCELONA, 1 aux (AP 25779TSS 25816)
     - TUL630   PEREIRA-DOSQUEBRADAS, sin aux, VALOR DE FLETE $500.000 (precio fijo) (AP 25794TSS 25820)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25826)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25827)
     - TTL256   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25828)
     - SPQ814   SANTA ROSA, 1 aux (AP 25829)
     - ZMN804   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25830)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25831)
     - LUM993   PEREIRA-DOSQUEBRADAS, 2 aux (AP 25832)
     - WLC133   PEREIRA-DOSQUEBRADAS, 2 aux (AP 25833)
     - TNH494   CARTAGO, 1 aux (AP 25834)
     - SXE499   PEREIRA-DOSQUEBRADAS, 1 aux (AP 25800TSS 25839)
     - WTN748   CARTAGO 2T, 1 aux, fac AP813097 (AP 25824)
     - ERK303   PUEBLO RICO, 2 aux (AP 25780TSS 25817 + FEP 21295)
     - JVM223   GUATICA ANSERMA, 2 aux (AP 25818 + FEP 21282)
     - SQB119   FLEISCHMANN PEREIRA-DOSQUEBRADAS (FEP 21287 21301)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('TJX795'),('TRK507'),
  ('WEP384'),('WGZ876'),('MAT480'),
  ('WFV015'),('TRL186'),('EQY944'),('SXF257'),('WLS478'),('WHM896'),
  ('TUL630'),('SMO183'),('VZD334'),('TTL256'),('SPQ814'),('ZMN804'),
  ('PEK019'),('LUM993'),('WLC133'),('TNH494'),('SXE499'),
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
WHERE fecha = '2026-11-23'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 23‑Nov‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux, fac AP812881
        AP 25808 | FEP 21298 | T VALOR: 10.083.565 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'SYU652','25808 21298','9552 PALERMO F','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
       1,0,'-',
       10083565,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       32,'AP812881','TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 1 aux
        AP 25809 | FEP 21296 21299 | T VALOR: 4.893.224 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'WFR160','25809 21296 21299','9553 F','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME',1,
       1,0,'-',
       4893224,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 – MANIZALES VILLAMARIA, 1 aux
        AP 25810 | FEP 21300 | T VALOR: 5.992.072 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'EYX091','25810 21300','9554 F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,0,'-',
       5992072,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – TJX795 – MANIZALES VILLAMARIA, 1 aux
        AP 25811 | FEP 21291TSS | T VALOR: 6.979.556 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'TJX795','25811 21291TSS','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       6979556,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TRK507 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $30.000 NEGOCIACION
        precio = tabla + 30.000 | fac AP811731 AP811735 | AP 25812 | FEP 21297 | T VALOR: 9.358.198 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'TRK507','25812 21297','9556 RECREACION F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,30000,'ADICIONAL $30.000 NEGOCIACION',
       9358198,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 30000,
       39,'AP811731 AP811735','TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – IRRA LA FELISA VER RIOSUCIO, 2 aux
        AP 25813 | FEP 21265 | T VALOR: 12.681.136 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'WEP384','25813 21265','9557 F','IRRA LA FELISA VER RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, JOHN EDWAR GIL GOMEZ',2,
       1,0,'-',
       12681136,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='IRRA LA FELISA VER RIOSUCIO' LIMIT 1),
       27,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – WGZ876 – ARANZAZU FILADELFIA, 1 aux
        AP 25776 | FEP 21278 | T VALOR: 6.079.722 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'WGZ876','25776 21278','9558 F','ARANZAZU FILADELFIA','YESID PATIÑO LASSO',1,
       1,0,'-',
       6079722,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARANZAZU FILADELFIA' LIMIT 1),
       35,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WGZ876' AND v.razon_social='TYM' LIMIT 1;

/* 08 – MAT480 – CHINCHINA, 2 aux, fac AP811729 AP811730
        AP 25814 | T VALOR: 4.912.666 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'MAT480','25814','9559 GAMERO','CHINCHINA','BRANDON STEVEN GIL BAEZ, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'-',
       4912666,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1),
       75,'AP811729 AP811730','TYM'
FROM vehiculos v WHERE v.placa='MAT480' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE ───────────────────────────────────── */

/* 09 – WFV015 – ARMENIA, 1 aux
        AP 25796TSS 25835 25807 | T VALOR: 7.384.683 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'WFV015','25796TSS 25835 25807','9601 7010','ARMENIA','YEISON DAVID RENDON SOTO',1,
       1,0,'-',
       7384683,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       59,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 10 – TRL186 – ARMENIA, 2 aux
        AP 25806 25836 | T VALOR: 9.459.686 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'TRL186','25806 25836','9602 7009','ARMENIA','YERFREY FLORES, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'-',
       9459686,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       62,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 11 – EQY944 – ARMENIA, 2 aux, fac AP813080
        AP 25798TSS 25837 | T VALOR: 9.557.814 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'EQY944','25798TSS 25837','9603 HOREB','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ, GEORGE MICHAEL HIGUITA RESTREPO',2,
       1,0,'-',
       9557814,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       50,'AP813080','TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* 12 – SXF257 – QUIMBAYA, 1 aux, fac AP810399
        AP 25799TSS 25838 | FEP 21294 | T VALOR: 6.749.442 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'SXF257','25799TSS 25838 21294','9604 MERCAMOS F','QUIMBAYA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
       1,0,'-',
       6749442,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1),
       45,'AP810399','TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 13 – WLS478 – GENOVA, 1 aux
        AP 25815 | T VALOR: 4.040.495 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'WLS478','25815','9605','GENOVA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
       1,0,'-',
       4040495,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GENOVA' LIMIT 1),
       22,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 14 – WHM896 – CAIMO BARCELONA, 1 aux
        AP 25779TSS 25816 | T VALOR: 6.204.708 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'WHM896','25779TSS 25816','9606','CAIMO BARCELONA','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'-',
       6204708,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAIMO BARCELONA' LIMIT 1),
       43,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHM896' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 15 – TUL630 – PEREIRA-DOSQUEBRADAS, sin aux, VALOR DE FLETE $500.000 (precio fijo)
        ⚠️ precio fijo $500.000 | AP 25794TSS 25820 | T VALOR: 12.264.400 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'TUL630','25794TSS 25820','E7001','PEREIRA - DOSQUEBRADAS',NULL,0,
       1,0,'VALOR DE FLETE $500.000 ENTREGA EN COMBIA/VIOLETAS/LOS ROSALES INCLUYE DESCARGUE',
       12264400,500000,
       2,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TUL630' AND v.razon_social='TYM' LIMIT 1;

/* 16 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25826 | T VALOR: 7.984.837 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'SMO183','25826','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       7984837,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       52,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 17 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25827 | T VALOR: 7.003.981 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'VZD334','25827','9454','PEREIRA - DOSQUEBRADAS','JUAN DAVID RICO SANCHEZ',1,
       1,0,'-',
       7003981,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 18 – TTL256 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25828 | T VALOR: 6.058.863 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'TTL256','25828','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       6058863,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 19 – SPQ814 – SANTA ROSA, 1 aux
        AP 25829 | T VALOR: 4.724.410 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'SPQ814','25829','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       4724410,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 20 – ZMN804 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25830 | T VALOR: 6.484.824 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'ZMN804','25830','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
       1,0,'-',
       6484824,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       47,NULL,'TYM'
FROM vehiculos v WHERE v.placa='ZMN804' AND v.razon_social='TYM' LIMIT 1;

/* 21 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25831 | T VALOR: 5.543.340 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'PEK019','25831','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       5543340,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       41,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 22 – LUM993 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 25832 | T VALOR: 7.316.938 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'LUM993','25832','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS, QUEBIN ANDRES LOTERO ZAPATA',2,
       1,0,'-',
       7316938,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LUM993' AND v.razon_social='TYM' LIMIT 1;

/* 23 – WLC133 – PEREIRA-DOSQUEBRADAS, 2 aux
        AP 25833 | T VALOR: 5.847.324 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'WLC133','25833','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, MARLON MOISES MURILLO RAMIREZ',2,
       1,0,'-',
       5847324,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 24 – TNH494 – CARTAGO, 1 aux
        AP 25834 | T VALOR: 6.538.236 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'TNH494','25834','9461','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       6538236,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       49,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 25 – SXE499 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 25800TSS 25839 | T VALOR: 8.101.119 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'SXE499','25800TSS 25839','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,0,'-',
       8101119,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       50,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXE499' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 26 – WTN748 – CARTAGO 2T, 1 aux, fac AP813097
        AP 25824 | T VALOR: 3.732.750 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'WTN748','25824','7005 SUPERMISCELANIA F','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'-',
       3732750,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1),
       29,'AP813097','TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 27 – ERK303 – PUEBLO RICO, 2 aux
        AP 25780TSS 25817 | FEP 21295 | T VALOR: 8.694.804 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'ERK303','25780TSS 25817 21295','7006 F','PUEBLO RICO','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
       1,0,'-',
       8694804,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PUEBLO RICO' LIMIT 1),
       29,NULL,'TYM'
FROM vehiculos v WHERE v.placa='ERK303' AND v.razon_social='TYM' LIMIT 1;

/* 28 – JVM223 – GUATICA ANSERMA, 2 aux
        AP 25818 | FEP 21282 | T VALOR: 12.939.948 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','ALPINA',v.conductor,'JVM223','25818 21282','7007 F','GUATICA ANSERMA','LUIS CARLOS CADAVID RESTREPO, ABRAHAN ALBERTO RIOS RAMIREZ',2,
       1,0,'-',
       12939948,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GUATICA ANSERMA' LIMIT 1),
       56,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 29 – SQB119 – FLEISCHMANN S/ROSA-D/BRADAS
        FEP 21287 21301 | T VALOR: 5.223.098 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-11-23','Lunes','FLEISCHMANN',v.conductor,'SQB119','21287 21301','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       5223098,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-11-23'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('TJX795'),('TRK507'),
  ('WEP384'),('WGZ876'),('MAT480'),
  ('WFV015'),('TRL186'),('EQY944'),('SXF257'),('WLS478'),('WHM896'),
  ('TUL630'),('SMO183'),('VZD334'),('TTL256'),('SPQ814'),('ZMN804'),
  ('PEK019'),('LUM993'),('WLC133'),('TNH494'),('SXE499'),
  ('WTN748'),('ERK303'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-11-23'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
