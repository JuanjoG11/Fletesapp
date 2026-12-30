/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MIÉRCOLES 16 DICIEMBRE 2026
   Generado: 2026-12-16
   Notas:
     - SYU652  EXTRA $60.000 (sin FEP planilla, fac adicionales AP837186 AP835338TSS)
     - EYX091  EXTRA $60.000
     - TJR835  VALOR DE FLETE $400.000
     - SXF257  ADICIONAL $100.000 POR SUPER EN OTRA CIUDAD
     - WLS478  ADICIONAL $50.000 POR SUPER
     - WHM896  ADICIONAL $100.000 ENTREGA DE PEDIDOS TSS EN PEREIRA
     - EQY944  EXTRA $60.000
     - WFR160  2 auxiliares: CARLOS JIMENEZ + ELKIN GARCIA OCAMPO
     - WGZ876  2 auxiliares: JOHN EDWAR ZAPATA + YESID PATIÑO → AGUADAS PACORA
     - WEP384  2 auxiliares: JUAN MANUEL DELGADO + MANUEL ALEJANDRO RAMIREZ → MARMATO
     - TJR835  2 auxiliares: BRANDON GIL + JAIDER MARTINEZ → PALESTINA ARAUCA
     - TRL186  2 auxiliares: YERFREY FLOREZ + SAMUEL ANDRES ARIAS
     - ERK303  sin segundo auxiliar (solo ROVINSON TORRES)
     - SPU120  sin FEP planilla (fac adicionales FEP1202415TSS)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - SAMUEL ARIAS     → SAMUEL ANDRES ARIAS ARCILA
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
     - ANDRES (LUM993)  → conductor sin apellido en planilla
     - ALBERTO (TRF860) → conductor sin apellido en planilla
     - MARLON MURILLO   → auxiliar extra WLC133
     - YESID PATIÑO     → auxiliar extra WGZ876
     - JAIDER MARTINEZ  → auxiliar extra TJR835
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-16'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 16‑Dic‑2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES

  /* ── ZONA MANIZALES / VILLAMARIA ─────────────────────────────── */

  /* 01 – SYU652 – EXTRA $60.000 (sin FEP planilla) */
  ('2026-12-16','Miercoles','ALPINA','JOHAN ECHEVERRY','SYU652','26539 AP837186 AP835338TSS','9552 UNOAC','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,60000,'SYU652 EXTRA $60.000',
   11098455,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
   41,NULL,'TYM'),

  /* 02 – WFR160 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','LEANDRO LOPEZ','WFR160','26553 26540','9553 7001','MANIZALES VILLAMARIA','CARLOS JIMENEZ, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   11338578,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 03 – EYX091 – EXTRA $60.000 */
  ('2026-12-16','Miercoles','ALPINA','CAMILO COCOMA','EYX091','26541 21626 21624 21623 AP837187','9554 MERCA F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   10590693,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
   53,NULL,'TYM'),

  /* 04 – SPU120 – sin adicional (fac adicionales FEP1202415TSS) */
  ('2026-12-16','Miercoles','ALPINA','OSWALDO IBARRA','SPU120','26542 FEP1202415TSS','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   6792333,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   49,NULL,'TYM'),

  /* 05 – TRK507 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','MIGUEL GONZALES','TRK507','26550 21625 21622','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   8192726,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   36,NULL,'TYM'),

  /* 06 – WEP384 – sin adicional (MARMATO, 2 auxiliares) */
  ('2026-12-16','Miercoles','ALPINA','YOFER LOPEZ','WEP384','26543','9557','MARMATO','JUAN MANUEL DELGADO NARVAEZ, MANUEL ALEJANDRO RAMIREZ OVALLE',2,
   2,0,'-',
   14028334,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MARMATO' LIMIT 1) + 0,
   27,NULL,'TYM'),

  /* 07 – WGZ876 – sin adicional (AGUADAS PACORA, 2 auxiliares) */
  ('2026-12-16','Miercoles','ALPINA','RICARDO PINEDA','WGZ876','26505 26544 21613','9558 F','AGUADAS PACORA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO',2,
   2,0,'-',
   18489128,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='AGUADAS PACORA' LIMIT 1) + 0,
   81,NULL,'TYM'),

  /* 08 – TJR835 – VALOR DE FLETE $400.000 (PALESTINA ARAUCA) */
  ('2026-12-16','Miercoles','ALPINA','JORGE RIVILLAS','TJR835','26545 21612','9559 F','PALESTINA ARAUCA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'VALOR DE FLETE $400.000',
   9711646,
   400000,
   44,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 09 – WFV015 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','YONNI VALENCIA','WFV015','26537 26563','9601 7009','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,0,'-',
   8952265,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 10 – TRL186 – sin adicional (fac adicionales AP836117) */
  ('2026-12-16','Miercoles','ALPINA','OSCAR RESTREPO','TRL186','26565 AP836117','9602','ARMENIA','YERFREY FLOREZ, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'-',
   7132482,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   58,NULL,'TYM'),

  /* 11 – LJS051 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','ANDRES GOMEZ','LJS051','26536 26566','9603 7008 F','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ',1,
   1,0,'-',
   8439950,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 12 – SXF257 – ADICIONAL $100.000 POR SUPER EN OTRA CIUDAD */
  ('2026-12-16','Miercoles','ALPINA','FABIO RUIZ','SXF257','26567 26538','9604 7010 F','QUIMBAYA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,100000,'ADICIONAL $100.000 POR SUPER EN OTRA CIUDAD',
   9928711,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1) + 100000,
   34,NULL,'TYM'),

  /* 13 – WLS478 – ADICIONAL $50.000 POR SUPER */
  ('2026-12-16','Miercoles','ALPINA','HUMBERTO RINCON','WLS478','26546 21629 21617','9605 F','CORDOBA PIJAO BVISTA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,50000,'ADICIONAL $50.000 POR SUPER',
   10241690,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CORDOBA PIJAO BVISTA' LIMIT 1) + 50000,
   40,NULL,'TYM'),

  /* 14 – WHM896 – ADICIONAL $100.000 ENTREGA PEDIDOS TSS EN PEREIRA */
  ('2026-12-16','Miercoles','ALPINA','ALEXANDER CUELLAR','WHM896','26534 26547 21616','9606 9600 F','SALENTO','JHON WILSON GIRALDO CARVAJAL',1,
   1,100000,'ADICIONAL AL FLETE $100.000 ENTREGA DE PEDIDOS TSS EN PEREIRA',
   10217093,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SALENTO' LIMIT 1) + 100000,
   34,NULL,'TYM'),

  /* ── ZONA PEREIRA / EJE CAFETERO ─────────────────────────────── */

  /* 15 – SMO183 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','GABRIEL PEREZ','SMO183','26555','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   5563946,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 16 – VZD334 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','JULIAN CUELLAR','VZD334','26556 21618','9454 F','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   8054204,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 17 – TMZ674 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','RICARDO LOPEZ','TMZ674','26557','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   6008460,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   36,NULL,'TYM'),

  /* 18 – SPQ814 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','CARLOS VELASCO','SPQ814','26558 21628','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   8431942,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   55,NULL,'TYM'),

  /* 19 – WHN317 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','HUMBERTO PARRA','WHN317','26559','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   6872770,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   55,NULL,'TYM'),

  /* 20 – PEK019 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','MIGUEL TABARES','PEK019','26560','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   6097361,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 21 – LUM993 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','ANDRES','LUM993','26561','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   7542987,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 22 – WLC133 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','GABRIEL PEREZ','WLC133','26562','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, MARLON MURILLO',2,
   2,0,'-',
   7572500,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   67,NULL,'TYM'),

  /* 23 – EQY944 – EXTRA $60.000 */
  ('2026-12-16','Miercoles','ALPINA','GOBER CRISTANCHO','EQY944','26568 21619','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,60000,'EQY944 EXTRA $60.000',
   8865214,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
   62,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 24 – WTN748 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','DIEGO RATIVA','WTN748','26569 21611','7005 F','ANSERMA NUEVO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'-',
   5440692,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ANSERMA NUEVO 2T' LIMIT 1) + 0,
   32,NULL,'TYM'),

  /* 25 – ERK303 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','JORGE ALARCON','ERK303','26548 21609','7006 F','BALBOA LA CELIA','ROVINSON TORRES RIVERA',1,
   1,0,'-',
   7950972,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BALBOA LA CELIA' LIMIT 1) + 0,
   35,NULL,'TYM'),

  /* 26 – JVM223 – sin adicional */
  ('2026-12-16','Miercoles','ALPINA','WILMAR CARDONA','JVM223','26533 26549 21620','7007 9451 F','ANSERMA','LUIS CARLOS CADAVID RESTREPO, ABRAHAM RIOS',2,
   2,0,'-',
   20579498,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ANSERMA' LIMIT 1) + 0,
   55,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 27 – SQB119 – sin adicional */
  ('2026-12-16','Miercoles','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21627','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   3673749,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1), 3673749) + 0,
   39,NULL,'TYM'),

  /* 28 – TRF860 – sin adicional */
  ('2026-12-16','Miercoles','FLEISCHMANN','ALBERTO','TRF860','21621 21610','FLEISCHMANN','CARTAGO 2T','JULIAN RODRIGUEZ',1,
   1,0,'-',
   4446735,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1), 4446735) + 0,
   39,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-16'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
