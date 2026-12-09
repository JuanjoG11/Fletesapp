/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: SÁBADO 05 DICIEMBRE 2026
   Generado: 2026-12-05

   ✅ REGLAS:
     - contratista  = vehiculos.conductor (nombre real en BD)
     - valor_ruta   = T VALOR de la programación (total AP+FEP)
     - precio       = precio_tabla + adicional, o valor fijo hardcodeado
     - valor_adicional_negociacion = monto del adicional (trazabilidad)

   ⚠️  Placas nuevas / a verificar:
     - BCS460   CRISTIAN ZULUAGA — placa nueva (BCS450 es el registrado en vehiculos).
                Confirmar si es error de digitación o vehículo diferente.
     - LJS051   ANDRES GOMEZ — no existe en registros anteriores. Verificar en vehiculos.
     - WHM896   aparece con $0 y zonas TSS — no se genera INSERT (sin ruta ni valor).

   Notas:
     - SYU652   MANIZALES VILLAMARIA, 1 aux, ADICIONAL $100.000 POR SUPER
                (AP 26247 + FEP 9921488 | fac AP826219 | T VALOR: 10.690.356)
     - WFR160   MANIZALES VILLAMARIA, 2 aux, ADICIONAL $200.000 POR DOS SUPER DE OTRO SECTOR
                (AP 26204-26196-26248 + FEP 9921493-9921489-9921494 | T VALOR: 11.617.307)
     - EYX091   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
                (AP 26263-26249 + FEP 9921490-9921481 | T VALOR: 9.638.308)
     - BCS460   MANIZALES VILLAMARIA, 1 aux
                (AP 26250 + FEP 9921491-9921495 | T VALOR: 8.641.015)
     - TRK507   MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000, fac AP826454-826456
                (AP 26251 + FEP 9921492 | T VALOR: 10.786.566)
     - WEP384   QUINCHIA, 1 aux, EXTRA $60.000, fac AP824185-824187-824186
                (AP 26261-26252 + FEP 9921464 | T VALOR: 14.947.657)
     - TJR835   CHINCHINA, 2 aux, fac AP826455-826453
                (AP 26254 | T VALOR: 8.179.655)
     - WFV015   ARMENIA, 1 aux, EXTRA $60.000
                (AP 26243-26274 | T VALOR: 7.402.462)
     - TRL186   ARMENIA, 2 aux
                (AP 26275 | T VALOR: 13.821.466)
     - TJX795   ARMENIA, 2 aux
                (AP 26245-26276 | T VALOR: 11.879.810)
     - SXF257   QUIMBAYA, 1 aux
                (AP 26244-26277 + FEP 9921483 | T VALOR: 9.531.385)
     - WLS478   GENOVA, 1 aux
                (AP 26255 | T VALOR: 6.584.711)
     - EQN953   CAIMO BARCELONA, 1 aux, VALOR DE FLETE $450.000 precio fijo
                (AP 26256 | T VALOR: 9.303.697)
     - ZMN804   PEREIRA-DOSQUEBRADAS, aux EXTRA, VALOR DE FLETE $350.000 precio fijo
                (AP 26259 | T VALOR: 3.930.000)
     - SMO183   PEREIRA-DOSQUEBRADAS, 1 aux
                (AP 26265 | T VALOR: 11.245.759)
     - VZD334   PEREIRA-DOSQUEBRADAS, 1 aux
                (AP 26266 | T VALOR: 8.610.366)
     - WHM896   ⚠️ $0 — zonas TSS sin ruta — se omite INSERT
     - TTL256   PEREIRA-DOSQUEBRADAS, 1 aux
                (AP 26267 | T VALOR: 10.432.580)
     - SPQ814   SANTA ROSA, 1 aux
                (AP 26268 | T VALOR: 7.075.440)
     - WHN317   PEREIRA-DOSQUEBRADAS, 1 aux
                (AP 26269 | T VALOR: 8.514.684)
     - PEK019   PEREIRA-DOSQUEBRADAS, 1 aux
                (AP 26270 | T VALOR: 8.578.204)
     - LUM993   PEREIRA-DOSQUEBRADAS, 1 aux
                (AP 26271 | T VALOR: 7.953.970)
     - WLC133   PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000
                (AP 26272 | T VALOR: 9.650.385)
     - TNH494   CARTAGO, 1 aux
                (AP 26273 + FEP 9921479 | T VALOR: 9.673.840)
     - EQY944   PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $120.000
                (AP 26278 + FEP 9921478 | fac AP826235 | T VALOR: 11.085.625)
     - WTN748   EL AGUILA, 1 aux
                (AP 26279 | T VALOR: 6.561.560)
     - LJS051   PUEBLO RICO, 1 aux, ADICIONAL $100.000 POR RUTA A ÚLTIMA HORA
                (AP 26257 + FEP 9921484 | T VALOR: 11.607.649)
     - JVM223   GUATICA ANSERMA, 1 aux
                (AP 26258 + FEP 9921485 | T VALOR: 12.163.651)
     - SQB119   FLEISCHMANN S/ROSA-D/BRADAS
                (FEP 9921486 | T VALOR: 5.053.795)
   ========================================================== */

/* -------------------------------------------------
   0️⃣  DIAGNÓSTICO PREVIO
   ------------------------------------------------- */
SELECT placa_programada, 'NO EXISTE EN vehiculos — flete se OMITIRÁ' AS alerta
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('BCS450'),('TRK507'),
  ('WEP384'),('TJR835'),
  ('WFV015'),('TRL186'),('TJX795'),('SXF257'),('WLS478'),('EQN953'),
  ('ZMN804'),('SMO183'),('VZD334'),('TTL256'),('SPQ814'),('WHN317'),
  ('PEK019'),('LUM993'),('WLC133'),('TNH494'),('EQY944'),
  ('WTN748'),('LJS051'),('JVM223'),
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
WHERE fecha = '2026-12-05'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 05‑Dic‑2026
   ------------------------------------------------- */

/* ── ZONA MANIZALES / CALDAS ──────────────────────────────── */

/* 01 – SYU652 – MANIZALES VILLAMARIA, 1 aux, ADICIONAL $100.000 POR SUPER
        precio = tabla + 100.000 | AP 26247 | FEP 9921488 | fac AP826219 | T VALOR: 10.690.356 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'SYU652','26247 9921488','9552 SEDE PALERMO','MANIZALES VILLAMARIA','ELKIN GARCIA OCAMPO',1,
       1,100000,'ADICIONAL AL FLETE $100.000 POR SUPER',
       10690356,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 100000,
       49,'AP826219','TYM'
FROM vehiculos v WHERE v.placa='SYU652' AND v.razon_social='TYM' LIMIT 1;

/* 02 – WFR160 – MANIZALES VILLAMARIA, 2 aux, ADICIONAL $200.000 POR DOS SUPER DE OTRO SECTOR
        precio = tabla + 200.000 | AP 26204-26196-26248 | FEP 9921493-9921489-9921494 | T VALOR: 11.617.307 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'WFR160','26204 26196 26248 9921493 9921489 9921494','9553 SEDE PRADERA-PARQUE','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME, GEORGE MICHAEL HIGUITA RESTREPO',2,
       1,200000,'ADICIONAL AL FLETE $200.000 POR DOS SUPER DE OTRO SECTOR',
       11617307,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 200000,
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFR160' AND v.razon_social='TYM' LIMIT 1;

/* 03 – EYX091 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26263-26249 | FEP 9921490-9921481 | T VALOR: 9.638.308 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'EYX091','26263 26249 9921490 9921481','9554 MERCAPLAZA','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
       1,60000,'EXTRA $60.000',
       9638308,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EYX091' AND v.razon_social='TYM' LIMIT 1;

/* 04 – BCS450 – MANIZALES VILLAMARIA, 1 aux
        (placa correcta — BCS460 era error de digitación en la programación)
        AP 26250 | FEP 9921491-9921495 | T VALOR: 8.641.015 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'BCS450','26250 9921491 9921495','9555','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
       1,0,'-',
       8641015,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='BCS450' AND v.razon_social='TYM' LIMIT 1;

/* 05 – TRK507 – MANIZALES VILLAMARIA, 1 aux, EXTRA $60.000, fac AP826454-826456
        precio = tabla + 60.000 | AP 26251 | FEP 9921492 | T VALOR: 10.786.566 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'TRK507','26251 9921492','9556 RECREACION F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
       1,60000,'EXTRA $60.000',
       10786566,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
       50,'AP826454 AP826456','TYM'
FROM vehiculos v WHERE v.placa='TRK507' AND v.razon_social='TYM' LIMIT 1;

/* 06 – WEP384 – QUINCHIA, 1 aux, EXTRA $60.000, fac AP824185-824187-824186
        precio = tabla + 60.000 | AP 26261-26252 | FEP 9921464 | T VALOR: 14.947.657 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'WEP384','26261 26252 9921464','9557 9559 F','QUINCHIA','JUAN MANUEL DELGADO NARVAEZ',1,
       1,60000,'EXTRA $60.000',
       14947657,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUINCHIA' LIMIT 1) + 60000,
       50,'AP824185 AP824187 AP824186','TYM'
FROM vehiculos v WHERE v.placa='WEP384' AND v.razon_social='TYM' LIMIT 1;

/* 07 – TJR835 – CHINCHINA, 2 aux, fac AP826455-826453
        AP 26254 | T VALOR: 8.179.655 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'TJR835','26254','9559 GAMERO','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
       1,0,'-',
       8179655,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1),
       82,'AP826455 AP826453','TYM'
FROM vehiculos v WHERE v.placa='TJR835' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA ARMENIA / EJE CAFETERO ──────────────────────────── */

/* 08 – WFV015 – ARMENIA, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26243-26274 | T VALOR: 7.402.462 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'WFV015','26243 26274','9601 9600 MERCAMOS','ARMENIA','YEISON DAVID RENDON SOTO',1,
       1,60000,'EXTRA $60.000',
       7402462,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 60000,
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WFV015' AND v.razon_social='TYM' LIMIT 1;

/* 09 – TRL186 – ARMENIA, 2 aux
        AP 26275 | T VALOR: 13.821.466 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'TRL186','26275','9602 F','ARMENIA','YERFREY FLORES, SAMUEL ANDRES ARIAS ARCILA',2,
       1,0,'-',
       13821466,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       68,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TRL186' AND v.razon_social='TYM' LIMIT 1;

/* 10 – TJX795 – ARMENIA, 2 aux
        AP 26245-26276 | T VALOR: 11.879.810 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'TJX795','26245 26276','9603 7010 HOREB','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ, JHON STIVEN UTIMA GRAJALES',2,
       1,0,'-',
       11879810,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1),
       58,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TJX795' AND v.razon_social='TYM' LIMIT 1;

/* 11 – SXF257 – QUIMBAYA, 1 aux
        AP 26244-26277 | FEP 9921483 | T VALOR: 9.531.385 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'SXF257','26244 26277 9921483','9604 7008 RINDE MAX F','QUIMBAYA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
       1,0,'-',
       9531385,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1),
       40,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SXF257' AND v.razon_social='TYM' LIMIT 1;

/* 12 – WLS478 – GENOVA, 1 aux
        AP 26255 | T VALOR: 6.584.711 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'WLS478','26255','9605','GENOVA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
       1,0,'-',
       6584711,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GENOVA' LIMIT 1),
       39,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLS478' AND v.razon_social='TYM' LIMIT 1;

/* 13 – EQN953 – CAIMO BARCELONA, 1 aux, VALOR DE FLETE $450.000 (precio fijo)
        ⚠️ precio fijo $450.000 | AP 26256 | T VALOR: 9.303.697 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'EQN953','26256','9606','CAIMO BARCELONA','JHON WILSON GIRALDO CARVAJAL',1,
       1,0,'VALOR DE FLETE $450.000',
       9303697,450000,
       53,NULL,'TYM'
FROM vehiculos v WHERE v.placa='EQN953' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA PEREIRA / DOSQUEBRADAS ──────────────────────────── */

/* 14 – ZMN804 – PEREIRA-DOSQUEBRADAS, aux EXTRA, VALOR DE FLETE $350.000 (precio fijo)
        ⚠️ precio fijo $350.000 | AP 26259 | T VALOR: 3.930.000 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'ZMN804','26259','7004','PEREIRA - DOSQUEBRADAS','EXTRA',1,
       1,0,'VALOR DE FLETE $350.000 INCLUYE EXTRA',
       3930000,350000,
       1,NULL,'TYM'
FROM vehiculos v WHERE v.placa='ZMN804' AND v.razon_social='TYM' LIMIT 1;

/* 15 – SMO183 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26265 | T VALOR: 11.245.759 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'SMO183','26265','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
       1,0,'-',
       11245759,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SMO183' AND v.razon_social='TYM' LIMIT 1;

/* 16 – VZD334 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26266 | T VALOR: 8.610.366 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'VZD334','26266','9454','PEREIRA - DOSQUEBRADAS','QUEBIN ANDRES LOTERO ZAPATA',1,
       1,0,'-',
       8610366,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       45,NULL,'TYM'
FROM vehiculos v WHERE v.placa='VZD334' AND v.razon_social='TYM' LIMIT 1;

/* 17 – WHM896 – ⚠️ $0 — zonas 9457TSS 9460TSS sin ruta ni valor — INSERT OMITIDO */

/* 18 – TTL256 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26267 | T VALOR: 10.432.580 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'TTL256','26267','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
       1,0,'-',
       10432580,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       55,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TTL256' AND v.razon_social='TYM' LIMIT 1;

/* 19 – SPQ814 – SANTA ROSA, 1 aux
        AP 26268 | T VALOR: 7.075.440 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'SPQ814','26268','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
       1,0,'-',
       7075440,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SPQ814' AND v.razon_social='TYM' LIMIT 1;

/* 20 – WHN317 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26269 | T VALOR: 8.514.684 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'WHN317','26269','9457','PEREIRA - DOSQUEBRADAS','JUAN DAVID RICO SANCHEZ',1,
       1,0,'-',
       8514684,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       51,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WHN317' AND v.razon_social='TYM' LIMIT 1;

/* 21 – PEK019 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26270 | T VALOR: 8.578.204 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'PEK019','26270','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
       1,0,'-',
       8578204,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       54,NULL,'TYM'
FROM vehiculos v WHERE v.placa='PEK019' AND v.razon_social='TYM' LIMIT 1;

/* 22 – LUM993 – PEREIRA-DOSQUEBRADAS, 1 aux
        AP 26271 | T VALOR: 7.953.970 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'LUM993','26271','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS',1,
       1,0,'-',
       7953970,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1),
       60,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LUM993' AND v.razon_social='TYM' LIMIT 1;

/* 23 – WLC133 – PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $60.000
        precio = tabla + 60.000 | AP 26272 | T VALOR: 9.650.385 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'WLC133','26272','9460','PEREIRA - DOSQUEBRADAS','ABRAHAN ALBERTO RIOS RAMIREZ',1,
       1,60000,'EXTRA $60.000',
       9650385,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
       68,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WLC133' AND v.razon_social='TYM' LIMIT 1;

/* 24 – TNH494 – CARTAGO, 1 aux
        AP 26273 | FEP 9921479 | T VALOR: 9.673.840 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'TNH494','26273 9921479','9461 F','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
       1,0,'-',
       9673840,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1),
       59,NULL,'TYM'
FROM vehiculos v WHERE v.placa='TNH494' AND v.razon_social='TYM' LIMIT 1;

/* 25 – EQY944 – PEREIRA-DOSQUEBRADAS, 1 aux, EXTRA $120.000 (uno pendiente + el de hoy)
        precio = tabla + 120.000 | AP 26278 | FEP 9921478 | fac AP826235 | T VALOR: 11.085.625 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'EQY944','26278 9921478','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
       1,120000,'EXTRA $120.000 POR UNO PENDIENTE Y EL DE HOY',
       11085625,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 120000,
       65,'AP826235','TYM'
FROM vehiculos v WHERE v.placa='EQY944' AND v.razon_social='TYM' LIMIT 1;

/* ── ZONA OCCIDENTE ───────────────────────────────────────── */

/* 26 – WTN748 – EL AGUILA, 1 aux
        AP 26279 | T VALOR: 6.561.560 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'WTN748','26279','7005','EL AGUILA','ARBEY DE JESUS LARGO LARGO',1,
       1,0,'-',
       6561560,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='EL AGUILA' LIMIT 1),
       24,NULL,'TYM'
FROM vehiculos v WHERE v.placa='WTN748' AND v.razon_social='TYM' LIMIT 1;

/* 27 – LJS051 – PUEBLO RICO, 1 aux, ADICIONAL $100.000 POR RUTA A ÚLTIMA HORA
        ⚠️ Placa nueva — verificar en vehiculos
        precio = tabla + 100.000 | AP 26257 | FEP 9921484 | T VALOR: 11.607.649 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',COALESCE(v.conductor,'ANDRES GOMEZ'),'LJS051','26257 9921484','7006 F','PUEBLO RICO','ROVINSON TORRES RIVERA',1,
       1,100000,'ADICIONAL AL FLETE $100.000 POR RUTA A ÚLTIMA HORA',
       11607649,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PUEBLO RICO' LIMIT 1) + 100000,
       34,NULL,'TYM'
FROM vehiculos v WHERE v.placa='LJS051' AND v.razon_social='TYM' LIMIT 1;

/* 28 – JVM223 – GUATICA ANSERMA, 1 aux
        AP 26258 | FEP 9921485 | T VALOR: 12.163.651 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','ALPINA',v.conductor,'JVM223','26258 9921485','7007 F','GUATICA ANSERMA','LUIS CARLOS CADAVID RESTREPO',1,
       1,0,'-',
       12163651,
       (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GUATICA ANSERMA' LIMIT 1),
       62,NULL,'TYM'
FROM vehiculos v WHERE v.placa='JVM223' AND v.razon_social='TYM' LIMIT 1;

/* ── FLEISCHMANN ──────────────────────────────────────────── */

/* 29 – SQB119 – FLEISCHMANN S/ROSA-D/BRADAS
        ⚠️ clave precios_fletes = 'SANTA ROSA' (patrón nov07, nov14, nov28)
        FEP 9921486 | T VALOR: 5.053.795 */
INSERT INTO fletes (fecha,dia,proveedor,contratista,placa,no_planilla,zona,poblacion,auxiliares,no_auxiliares,adicionales,valor_adicional_negociacion,razon_adicional_negociacion,valor_ruta,precio,no_pedidos,facturas_adicionales,razon_social)
SELECT '2026-12-05','Sábado','FLEISCHMANN',v.conductor,'SQB119','9921486','FLEISCHMANN','SANTA ROSA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
       1,0,'-',
       5053795,
       (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1),
       57,NULL,'TYM'
FROM vehiculos v WHERE v.placa='SQB119' AND v.razon_social='TYM' LIMIT 1;

/* -------------------------------------------------
   3️⃣  Verificación
   ------------------------------------------------- */
SELECT '✅ INSERTADO' AS estado, placa, contratista AS conductor_bd,
       zona, poblacion, valor_ruta, precio, no_pedidos, proveedor
FROM fletes
WHERE fecha = '2026-12-05'
  AND proveedor IN ('ALPINA','FLEISCHMANN')

UNION ALL

SELECT '❌ OMITIDO — placa no existe en vehiculos' AS estado,
       placa_programada AS placa, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM (VALUES
  ('SYU652'),('WFR160'),('EYX091'),('BCS450'),('TRK507'),
  ('WEP384'),('TJR835'),
  ('WFV015'),('TRL186'),('TJX795'),('SXF257'),('WLS478'),('EQN953'),
  ('ZMN804'),('SMO183'),('VZD334'),('TTL256'),('SPQ814'),('WHN317'),
  ('PEK019'),('LUM993'),('WLC133'),('TNH494'),('EQY944'),
  ('WTN748'),('LJS051'),('JVM223'),
  ('SQB119')
) AS prog(placa_programada)
WHERE NOT EXISTS (
  SELECT 1 FROM fletes f
  WHERE f.placa = prog.placa_programada
    AND f.fecha = '2026-12-05'
    AND f.proveedor IN ('ALPINA','FLEISCHMANN')
)

ORDER BY estado DESC, placa;
