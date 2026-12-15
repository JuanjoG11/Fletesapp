/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MARTES 15 DICIEMBRE 2026
   Generado: 2026-12-15
   Notas:
     - EYX091  EXTRA $60.000
     - TJR835  ADICIONAL $50.000 ENTREGA DE SUPER
     - LJS051  ADICIONAL $100.000 ENTREGA EN LA MERCED DEL VIERNES
     - EQY944  EXTRA $60.000
     - WFV015  VALOR DE FLETE $528.000 (300.000 + 228.000 pdte del 28/11/2026, zona E7001, sin auxiliar)
     - WTN748  VALOR DE FLETE $480.000
     - SQB119  FLEISCHMANN ARMENIA + $100.000 pdtes del 23 y 24 Nov (ruta trocada)
     - WGZ876  zona 9560 → RIOSUCIO-SUPIA SUPERMERCADO (nombre exacto en precios_fletes)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - SAMUEL ARIAS     → SAMUEL ANDRES ARIAS ARCILA
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
     - ANDRES (LUM993)  → conductor sin apellido en planilla
     - JOHN UTIMA       → auxiliar extra TMZ674
     - MARLON MURILLO   → auxiliar extra WLC133
     - YESID PATIÑO     → auxiliar extra WGZ876
     - JAIDER MARTINEZ  → auxiliar extra TJR835
     - JUAN RICO        → auxiliar extra SXF257 y conductor EQY944
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-15'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 15‑Dic‑2026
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
  ('2026-12-15','Martes','ALPINA','JOHAN ECHEVERRY','SYU652','26499 21602 21605 AP834009TSS','9552 F TSS','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,0,'-',
   6049871,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   59,NULL,'TYM'),

  /* 02 – WFR160 – sin adicional */
  ('2026-12-15','Martes','ALPINA','LEANDRO LOPEZ','WFR160','26500','9553','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,0,'-',
   3120115,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   37,NULL,'TYM'),

  /* 03 – EYX091 – EXTRA $60.000 */
  ('2026-12-15','Martes','ALPINA','CAMILO COCOMA','EYX091','26501 21603 AP831983','9554 MANA F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   8446325,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
   56,NULL,'TYM'),

  /* 04 – SPU120 – sin adicional */
  ('2026-12-15','Martes','ALPINA','OSWALDO IBARRA','SPU120','26502 21604','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   5356647,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 05 – TRK507 – sin adicional */
  ('2026-12-15','Martes','ALPINA','MIGUEL GONZALES','TRK507','26495 26503','9556 9550 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   7025695,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   29,NULL,'TYM'),

  /* 06 – WEP384 – sin adicional */
  ('2026-12-15','Martes','ALPINA','YOFER LOPEZ','WEP384','26459 26504 21594','9557 9559','SUPIA','JUAN MANUEL DELGADO NARVAEZ, MANUEL ALEJANDRO RAMIREZ OVALLE',2,
   2,0,'-',
   9934682,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SUPIA' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 07 – TJR835 – ADICIONAL $50.000 ENTREGA DE SUPER */
  ('2026-12-15','Martes','ALPINA','JORGE RIVILLAS','TJR835','26506 26497 21601','9559 7002 F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,50000,'ADICIONAL AL FLETE $50.000 ENTREGA DE SUPER',
   11265417,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1) + 50000,
   61,NULL,'TYM'),

  /* 08 – WGZ876 – sin adicional */
  ('2026-12-15','Martes','ALPINA','RICARDO PINEDA','WGZ876','26496','9560','RIOSUCIO-SUPIA SUPERMERCADO','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO',2,
   2,0,'-',
   14186053,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO-SUPIA SUPERMERCADO' LIMIT 1) + 0,
   8,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 09 – EQN953 – sin adicional */
  ('2026-12-15','Martes','ALPINA','ORLANDO VASQUEZ','EQN953','26522','9601','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,0,'-',
   4571051,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   42,NULL,'TYM'),

  /* 10 – TRL186 – sin adicional */
  ('2026-12-15','Martes','ALPINA','OSCAR RESTREPO','TRL186','26523','9602','ARMENIA','YERFREY FLOREZ',1,
   1,0,'-',
   6522197,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   62,NULL,'TYM'),

  /* 11 – LJS051 – ADICIONAL $100.000 ENTREGA EN LA MERCED DEL VIERNES */
  ('2026-12-15','Martes','ALPINA','ANDRES GOMEZ','LJS051','26524 21597','9603 F','CALARCA','JUAN JOSE CONTRERAS HERNANDEZ',1,
   1,100000,'ADICIONAL AL FLETE $100.000 ENTREGA EN LA MERCED DEL VIERNES',
   5920398,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CALARCA' LIMIT 1) + 100000,
   51,NULL,'TYM'),

  /* 12 – SXF257 – sin adicional */
  ('2026-12-15','Martes','ALPINA','FABIO RUIZ','SXF257','26525 21595 AP836115 AP836116','9604 SUPER F','MONTENEGRO PTAPAO','JOSE ALEXANDER CONSTAIN PERLAZA, JUAN RICO',2,
   2,0,'-',
   8521274,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 13 – WLS478 – sin adicional */
  ('2026-12-15','Martes','ALPINA','HUMBERTO RINCON','WLS478','26507 21596','9605 F','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,0,'-',
   5598218,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 14 – WHM896 – sin adicional */
  ('2026-12-15','Martes','ALPINA','ALEXANDER CUELLAR','WHM896','26508','9606','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'-',
   4485468,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* ── ZONA PEREIRA / EJE CAFETERO ─────────────────────────────── */

  /* 15 – WFV015 – VALOR DE FLETE $528.000 ($300.000 + $228.000 pdte 28/11/2026) */
  ('2026-12-15','Martes','ALPINA','YONNI VALENCIA','WFV015','26511','E7001','PEREIRA - DOSQUEBRADAS','NO APLICA',0,
   0,0,'VALOR DE FLETE $300.000 + $228.000 PENDIENTE DEL 28/11/2026',
   5759619,
   528000,
   1,NULL,'TYM'),

  /* 16 – SMO183 – sin adicional */
  ('2026-12-15','Martes','ALPINA','GABRIEL PEREZ','SMO183','26457TSS 26513','9453 TSS','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   8545901,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 17 – VZD334 – sin adicional */
  ('2026-12-15','Martes','ALPINA','JULIAN CUELLAR','VZD334','26514','9454','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   7578290,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 18 – TMZ674 – sin adicional */
  ('2026-12-15','Martes','ALPINA','RICARDO LOPEZ','TMZ674','26515','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO, JOHN UTIMA',2,
   2,0,'-',
   8301392,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   67,NULL,'TYM'),

  /* 19 – SPQ814 – sin adicional */
  ('2026-12-15','Martes','ALPINA','CARLOS VELASCO','SPQ814','26516 21600','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   5113329,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 20 – WHN317 – sin adicional */
  ('2026-12-15','Martes','ALPINA','HUMBERTO PARRA','WHN317','26517','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   8017019,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   49,NULL,'TYM'),

  /* 21 – PEK019 – sin adicional */
  ('2026-12-15','Martes','ALPINA','MIGUEL TABARES','PEK019','26518','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   7929968,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 22 – LUM993 – sin adicional */
  ('2026-12-15','Martes','ALPINA','ANDRES','LUM993','26519','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'-',
   9609825,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   63,NULL,'TYM'),

  /* 23 – WLC133 – sin adicional */
  ('2026-12-15','Martes','ALPINA','GABRIEL PEREZ','WLC133','26520','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, MARLON MURILLO',2,
   2,0,'-',
   11001075,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   64,NULL,'TYM'),

  /* 24 – TNH494 – sin adicional */
  ('2026-12-15','Martes','ALPINA','ADALBERTO MEJIA','TNH494','26521','9461','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
   1,0,'-',
   5306423,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 25 – EQY944 – EXTRA $60.000 */
  ('2026-12-15','Martes','ALPINA','JUAN RICO','EQY944','26526','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,60000,'EQY944 EXTRA $60.000',
   7564286,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
   49,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 26 – WTN748 – VALOR DE FLETE $480.000 */
  ('2026-12-15','Martes','ALPINA','DIEGO RATIVA','WTN748','26527','7005','ARGELIA EL CAIRO','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'VALOR DE FLETE $480.000',
   11187471,
   480000,
   31,NULL,'TYM'),

  /* 27 – ERK303 – sin adicional */
  ('2026-12-15','Martes','ALPINA','JORGE ALARCON','ERK303','26509 26493 21598 21599','7006 9450 F','SANTUARIO','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   9726114,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTUARIO' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 28 – JVM223 – sin adicional */
  ('2026-12-15','Martes','ALPINA','WILMAR CARDONA','JVM223','26494 26510','7007 9451 F','BELEN DE UMBRIA','LUIS CARLOS CADAVID RESTREPO, ABRAHAM RIOS',2,
   2,0,'-',
   12096755,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BELEN DE UMBRIA' LIMIT 1) + 0,
   58,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 29 – SQB119 – ADICIONAL $100.000 pdtes 23 y 24 Nov */
  ('2026-12-15','Martes','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21606','FLEISCHMANN','ARMENIA','JUAN DIEGO FRANCO VERGARA',1,
   1,100000,'$100.000 PENDIENTES DEL 23 Y 24 NOVIEMBRE, RUTA TROCADA',
   4618456,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1), 4618456) + 100000,
   45,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-15'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
