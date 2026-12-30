/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MARTES 22 DICIEMBRE 2026
   Generado: 2026-12-22
   Notas:
     - WFR160  VALOR DE FLETE $820.000 (MILPAS 7001, fac adicionales AP843554 AP843562-563 AP843555-556)
     - EYX091  EXTRA $60.000 (zona 9554 F, FEP planilla 27760 + 21713 21715)
     - TRK507  ADICIONAL $100.000 ENTREGA DE SUPER (zona 9556 9550 F, planillas 26720 26752 + 21712 21714)
     - WEP384  ADICIONAL $200.000 ENTREGA EN LA MERCED (zona 9557, 2 auxiliares: JUAN MANUEL DELGADO + MANUEL RAMIREZ, planillas 26620TSS 26732)
     - WGZ876  sin adicional (zona 9558 F, planilla 26733 + 21710)
     - TJR835  VALOR DE FLETE $400.000 (zona 9559 F, planilla 26734 + 21709, 2 auxiliares: BRANDON GIL + JAIDER MARTINEZ)
     - WFV015  sin adicional (zona 9601 7009, planillas 26725 26753)
     - WLS478  sin adicional (zona 9605 F, planilla 26735 + 21716, CORDOBA PIJAO BVISTA)
     - WHM896  sin adicional (zona 9606 9600 F, planillas 26722 26736 + 21711, SALENTO)
     - SMO183  ADICIONAL $50.000 ENTREGA POSTOBON (zona 9453, planillas P5479 26743 + 21720)
     - VZD334  sin adicional (zona 9454 F, planilla 26744 + 21717)
     - TMZ674  ADICIONAL $200.000 ENTREGA DOBLE RUTA AYER (zona 9455, planilla 26702TSS 26745)
     - ERK303  fac adicionales AP842425-426-428 (zona 7006 SUPER F, planilla 26737 + 21706)
     - EQN953  VALOR DE FLETE $550.000 (zona 7007 9451 F, planillas 26738 26719 + 21707)
     - WEF511  FLEISCHMANN - RICHARD - PEREIRA (planilla 21721)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - SAMUEL ARIAS     → SAMUEL ANDRES ARIAS ARCILA
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-22'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 22‑Dic‑2026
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
  ('2026-12-22','Martes','ALPINA','JOHAN ECHEVERRY','SYU652','26728','9552 UNOAC F','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,0,'-',
   10245589,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   37,'AP843553','TYM'),

  /* 02 – WFR160 – VALOR DE FLETE $820.000 */
  ('2026-12-22','Martes','ALPINA','LEANDRO LOPEZ','WFR160',NULL,'MILPAS 7001','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,0,'VALOR DE FLETE $820.000',
   31241280,
   820000,
   5,'AP843554 AP843562-563 AP843555-556','TYM'),

  /* 03 – EYX091 – EXTRA $60.000 */
  ('2026-12-22','Martes','ALPINA','CAMILO COCOMA','EYX091','27760 21713 21715','9554 F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   5176183,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
   48,NULL,'TYM'),

  /* 04 – SPU120 – sin adicional */
  ('2026-12-22','Martes','ALPINA','OSWALDO IBARRA','SPU120','26731','9555','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   7285722,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 05 – TRK507 – ADICIONAL $100.000 ENTREGA DE SUPER */
  ('2026-12-22','Martes','ALPINA','MIGUEL GONZALES','TRK507','26720 26752 21712 21714','9556 9550 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,100000,'ADICIONAL AL FLETE $100.000 ENTREGA DE SUPER',
   13799144,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 100000,
   39,NULL,'TYM'),

  /* 06 – WEP384 – ADICIONAL $200.000 ENTREGA EN LA MERCED */
  ('2026-12-22','Martes','ALPINA','YOFER LOPEZ','WEP384','26620TSS 26732','9557','MARMATO','JUAN MANUEL DELGADO NARVAEZ, MANUEL ALEJANDRO RAMIREZ OVALLE',2,
   2,200000,'ADICIONAL AL FLETE $200.000 ENTREGA EN LA MERCED',
   11921851,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MARMATO' LIMIT 1) + 200000,
   30,NULL,'TYM'),

  /* 07 – WGZ876 – sin adicional (AGUADAS PACORA) */
  ('2026-12-22','Martes','ALPINA','RICARDO PINEDA','WGZ876','26733 21710','9558 F','AGUADAS PACORA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO',2,
   2,0,'-',
   14858223,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='AGUADAS PACORA' LIMIT 1) + 0,
   69,NULL,'TYM'),

  /* 08 – TJR835 – VALOR DE FLETE $400.000 (PALESTINA ARAUCA, 2 auxiliares) */
  ('2026-12-22','Martes','ALPINA','JORGE RIVILLAS','TJR835','26734 21709','9559 F','PALESTINA ARAUCA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'VALOR DE FLETE $400.000',
   11140341,
   400000,
   50,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 09 – WFV015 – sin adicional */
  ('2026-12-22','Martes','ALPINA','YONI VALENCIA','WFV015','26725 26753','9601 7009','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,0,'-',
   7083750,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   35,NULL,'TYM'),

  /* 10 – TRL186 – sin adicional (ARMENIA, 2 auxiliares) */
  ('2026-12-22','Martes','ALPINA','OSCAR RESTREPO','TRL186','26754','9602','ARMENIA','YERFREY FLOREZ, JOHN UTIMA',2,
   2,0,'-',
   8490312,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 11 – WTN748 – sin adicional (ARMENIA) */
  ('2026-12-22','Martes','ALPINA','DIEGO RATIVA','WTN748','26755','9603','ARMENIA','JUAN CONTRERAS HERNANDEZ',1,
   1,0,'-',
   7962620,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 12 – SXF257 – sin adicional (QUIMBAYA, 2 auxiliares) */
  ('2026-12-22','Martes','ALPINA','FABIO RUIZ','SXF257','26726 26756','9604 7010 F','QUIMBAYA','JOSE ALEXANDER CONSTAIN PERLAZA, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   11111371,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1) + 0,
   29,NULL,'TYM'),

  /* 13 – WLS478 – sin adicional (CORDOBA PIJAO BVISTA) */
  ('2026-12-22','Martes','ALPINA','HUMBERTO RINCON','WLS478','26735 21716','9605 F','CORDOBA PIJAO BVISTA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,0,'-',
   8831477,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CORDOBA PIJAO BVISTA' LIMIT 1) + 0,
   40,NULL,'TYM'),

  /* 14 – WHM896 – sin adicional (SALENTO) */
  ('2026-12-22','Martes','ALPINA','ALEXANDER CUELLAR','WHM896','26722 26736 21711','9606 9600 F','SALENTO','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'-',
   8236750,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SALENTO' LIMIT 1) + 0,
   31,NULL,'TYM'),

  /* ── ZONA PEREIRA / DOSQUEBRADAS ─────────────────────────────── */

  /* 15 – SMO183 – ADICIONAL $50.000 ENTREGA POSTOBON */
  ('2026-12-22','Martes','ALPINA','GABRIEL PEREZ','SMO183','P5479 26743 21720','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES, SANTIAGO HENAO MORALES',2,
   2,50000,'ADICIONAL AL FLETE $50.000 ENTREGA POSTOBON',
   7714753,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 50000,
   66,NULL,'TYM'),

  /* 16 – VZD334 – sin adicional */
  ('2026-12-22','Martes','ALPINA','JULIAN CUELLAR','VZD334','26744 21717','9454 F','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   7137211,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 17 – TMZ674 – ADICIONAL $200.000 ENTREGA DOBLE RUTA AYER */
  ('2026-12-22','Martes','ALPINA','RICARDO LOPEZ','TMZ674','26702TSS 26745','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,200000,'ADICIONAL AL FLETE $200.000 ENTREGA DOBLE RUTA AYER',
   7790779,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 200000,
   42,NULL,'TYM'),

  /* 18 – SPQ814 – sin adicional (SANTA ROSA) */
  ('2026-12-22','Martes','ALPINA','CARLOS VELASCO','SPQ814','26746 21719','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   11386515,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   58,NULL,'TYM'),

  /* 19 – WHN317 – sin adicional */
  ('2026-12-22','Martes','ALPINA','HUMBERTO PARRA','WHN317','26747','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   9324416,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 20 – PEK019 – sin adicional */
  ('2026-12-22','Martes','ALPINA','MIGUEL TABARES','PEK019','26748','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   6311716,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   55,NULL,'TYM'),

  /* 21 – TTL256 – sin adicional */
  ('2026-12-22','Martes','ALPINA','ANDRES QUINTERO','TTL256','26749','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   9854521,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 22 – WLC133 – sin adicional (zona 9460TSS) */
  ('2026-12-22','Martes','ALPINA','GABRIEL PEREZ','WLC133','26707','9460TSS','PEREIRA - DOSQUEBRADAS','MARLON MURILLO, ABRAHAM RIOS',2,
   2,0,'-',
   9453621,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   57,NULL,'TYM'),

  /* 23 – SQB119 – sin adicional (CARTAGO 2T) */
  ('2026-12-22','Martes','ALPINA','CARLOS CASTAÑO','SQB119','26751','9461','CARTAGO 2T','OSCAR RESTREPO MORENO',1,
   1,0,'-',
   8632655,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 24 – EQY944 – sin adicional */
  ('2026-12-22','Martes','ALPINA','GOBER CRISTANCHO','EQY944','26757 21718','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,0,'-',
   8762863,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   60,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 25 – ERK303 – sin adicional (BALBOA LA CELIA, fac adicionales AP842425-426-428) */
  ('2026-12-22','Martes','ALPINA','JORGE ALARCON','ERK303','26737 21706','7006 SUPER F','BALBOA LA CELIA','ROVINSON TORRES RIVERA, ARBEY DE JESUS LARGO LARGO',2,
   2,0,'-',
   10216501,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BALBOA LA CELIA' LIMIT 1) + 0,
   34,'AP842425-426-428','TYM'),

  /* 26 – EQN953 – VALOR DE FLETE $550.000 (ANSERMA, 2 auxiliares) */
  ('2026-12-22','Martes','ALPINA','ORLANDO VASQUEZ','EQN953','26738 26719 21707','7007 9451 F','ANSERMA','LUIS CARLOS CADAVID RESTREPO, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'VALOR DE FLETE $550.000',
   19174920,
   550000,
   59,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 27 – WEF511 – FLEISCHMANN RICHARD (PEREIRA - DOSQUEBRADAS) */
  ('2026-12-22','Martes','FLEISCHMANN','RICHARD','WEF511','21721','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   3583166,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1), 3583166) + 0,
   35,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-22'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
