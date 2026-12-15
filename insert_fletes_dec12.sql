/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: SÁBADO 12 DICIEMBRE 2026
   Generado: 2026-12-12
   Notas:
     - WFV015  EXTRA $60.000
     - WTN748  VALOR DE FLETE $480.000 (precio fijo)
     - WEP384  2 auxiliares: JUAN MANUEL DELGADO + MANUEL ALEJANDRO RAMIREZ OVALLE
     - TJR835  2 auxiliares: BRANDON GIL + JAIDER MARTINEZ
     - ERK303  2 auxiliares: ROVINSON TORRES + ELKIN GARCIA, fac adicionales AP830844/845/846
     - JVM223  2 auxiliares: LUIS CARLOS CADAVID + ABRAHAM RIOS
     - WLS478  fac adicionales: AP833552 AP833553 AP833554 AP833555 (sin FEP planilla)
     - EQY944  FEP: 21528TSS (sin pedidos FEP)
     - SYU652  sin planilla FEP (solo AP 26431)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - SAMUEL ARIAS     → SAMUEL ANDRES ARIAS ARCILA
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
     - ANDRES (LUM993)  → conductor sin apellido en planilla
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-12'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 12‑Dic‑2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES

  /* ── ZONA MANIZALES / VILLAMARIA ─────────────────────────────── */

  /* 01 – SYU652 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','JOHAN ECHEVERRY','SYU652','26431','9552 F','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,0,'-',
   4705655,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 02 – WFR160 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','LEANDRO LOPEZ','WFR160','26382 26432 21574','9553 9550 F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,0,'-',
   7577420,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 03 – EYX091 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','CAMILO COCOMA','EYX091','26426 26433 21575 AP831983','9554 7000 MANA F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,0,'-',
   11626590,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 04 – SPU120 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','OSWALDO IBARRA','SPU120','26434 21576','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   8381098,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   64,NULL,'TYM'),

  /* 05 – TRK507 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','MIGUEL GONZALES','TRK507','26435 21577','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   4914001,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   33,NULL,'TYM'),

  /* 06 – WEP384 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','YOFER LOPEZ','WEP384','26436 26459 21563','9557 F','QUINCHIA','JUAN MANUEL DELGADO NARVAEZ, MANUEL ALEJANDRO RAMIREZ OVALLE',2,
   2,0,'-',
   13736626,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUINCHIA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 07 – TJR835 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','JORGE RIVILLAS','TJR835','26399 26438 21569','9559 F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'-',
   11053641,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1) + 0,
   74,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 08 – WFV015 – EXTRA $60.000 */
  ('2026-12-12','Sabado','ALPINA','YONNI VALENCIA','WFV015','26453','9601','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,60000,'WFV015 EXTRA $60.000',
   8929249,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 60000,
   61,NULL,'TYM'),

  /* 09 – TRL186 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','OSCAR RESTREPO','TRL186','26429 26454','9602 7008','ARMENIA','YERFREY FLOREZ',1,
   1,0,'-',
   10611280,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 10 – LJS051 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','ANDRES GOMEZ','LJS051','26455 21565','9603 F','CALARCA','JUAN JOSE CONTRERAS HERNANDEZ',1,
   1,0,'-',
   3955995,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CALARCA' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 11 – SXF257 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','FABIO RUIZ','SXF257','26456 21550','9604 F','MONTENEGRO PTAPAO','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,0,'-',
   8733784,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1) + 0,
   59,NULL,'TYM'),

  /* 12 – WLS478 – sin adicional (fac adicionales AP833552-55) */
  ('2026-12-12','Sabado','ALPINA','HUMBERTO RINCON','WLS478','26439 AP833552 AP833553 AP833554 AP833555','9605 SUPER','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'-',
   12433012,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 13 – WHM896 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','ALEXANDER CUELLAR','WHM896','26425 26440 21566','9606 9600 F','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'-',
   4925442,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1) + 0,
   30,NULL,'TYM'),

  /* ── ZONA PEREIRA / EJE CAFETERO ─────────────────────────────── */

  /* 14 – SMO183 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','GABRIEL PEREZ','SMO183','26444','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   7516141,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   55,NULL,'TYM'),

  /* 15 – VZD334 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','JULIAN CUELLAR','VZD334','26445','9454','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   9153697,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 16 – TMZ674 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','RICARDO LOPEZ','TMZ674','26446','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   7509169,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 17 – SPQ814 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','CARLOS VELASCO','SPQ814','26447 26428','9456 7002','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   7539278,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 18 – WHN317 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','HUMBERTO PARRA','WHN317','26448','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   7567928,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   49,NULL,'TYM'),

  /* 19 – PEK019 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','MIGUEL TABARES','PEK019','26449','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   7110917,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 20 – LUM993 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','ANDRES','LUM993','26450','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   7900573,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 21 – WLC133 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','GABRIEL PEREZ','WLC133','26451','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, MARLON MURILLO',2,
   2,0,'-',
   12985241,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   62,NULL,'TYM'),

  /* 22 – TNH494 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','ADALBERTO MEJIA','TNH494','26408TSS 26452','9461 F','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
   1,0,'-',
   9267690,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 23 – EQY944 – sin adicional (FEP 21528TSS sin pedidos) */
  ('2026-12-12','Sabado','ALPINA','GOBER CRISTANCHO','EQY944','26457 21528TSS','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS, JOHN UTIMA',2,
   2,0,'-',
   8840812,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 24 – WTN748 – VALOR DE FLETE $480.000 */
  ('2026-12-12','Sabado','ALPINA','DIEGO RATIVA','WTN748','26458','7005','EL AGUILA VILLA NUEVA','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'VALOR DE FLETE $480.000',
   7062471,
   480000,
   17,NULL,'TYM'),

  /* 25 – ERK303 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','JORGE ALARCON','ERK303','26441 21567 AP830844 AP830845 AP830846','7006 F','LA VIRGINIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   13061952,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='LA VIRGINIA' LIMIT 1) + 0,
   67,NULL,'TYM'),

  /* 26 – JVM223 – sin adicional */
  ('2026-12-12','Sabado','ALPINA','WILMAR CARDONA','JVM223','26424 26442 21568','7007 9451 F','MISTRATO','LUIS CARLOS CADAVID RESTREPO, ABRAHAM RIOS',2,
   2,0,'-',
   13523118,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MISTRATO' LIMIT 1) + 0,
   63,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 27 – SQB119 – sin adicional */
  ('2026-12-12','Sabado','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21571','FLEISCHMANN','ARMENIA','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   5220759,
   (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   53,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-12'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
