/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: SÁBADO 19 DICIEMBRE 2026
   Generado: 2026-12-19
   Notas:
     - WFR160  ADICIONAL $150.000 ENTREGA DE SUPER
     - EYX091  EXTRA $60.000
     - WEP384  ADICIONAL $200.000 ENTREGA EN LA MERCED (QUINCHIA, 2 auxiliares)
     - SXF257  ADICIONAL $150.000 ENTREGA DE SUPER EXTRARUTA
     - WHM896  EXTRA $60.000 (CAIMO BARCELONA)
     - WGZ876  VALOR DE FLETE $320.000 (zona 9459 → PEREIRA, conductor PABLO RAMIREZ)
     - TJR835  sin FEP planilla, fac adicionales AP839972 AP839974 (CHINCHINA, 2 auxiliares)
     - TRL186  2 auxiliares: YERFREY FLOREZ + JOHN UTIMA
     - LJS051  2 auxiliares: JUAN CONTRERAS + ELKIN GARCIA OCAMPO
     - TNH494  2 auxiliares: LUIS CARLOS CADAVID + SAMUEL ANDRES ARIAS
     - SPU120  sin FEP planilla (fac adicionales FEP1202964 FEP1202948 FEP1202956 FEP1202965)
     - SYU652  fac adicionales FEP1202947 FEP1202963
     - TRK507  fac adicionales AP839973 AP839975
     - WLC133  planilla TSS (26639TSS)
     - TTL256  conductor ANDRES QUINTERO (vuelve hoy)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - SAMUEL ARIAS     → SAMUEL ANDRES ARIAS ARCILA
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
     - MARLON MURILLO   → auxiliar extra WLC133
     - JAIDER MARTINEZ  → auxiliar extra TJR835
     - JOHN UTIMA       → auxiliar extra TRL186
     - ELKIN GARCIA OCAMPO → auxiliar extra LJS051
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-19'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 19‑Dic‑2026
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
  ('2026-12-19','Sabado','ALPINA','JOHAN ECHEVERRY','SYU652','26655 21687 21683 FEP1202947 FEP1202963','9552 F','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,0,'-',
   9137802,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 02 – WFR160 – ADICIONAL $150.000 ENTREGA DE SUPER */
  ('2026-12-19','Sabado','ALPINA','LEANDRO LOPEZ','WFR160','26627 26652 26656 21688 21685 21684','9553 9550 7001 F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,150000,'ADICIONAL AL FLETE $150.000 ENTREGA DE SUPER',
   9819970,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 150000,
   35,NULL,'TYM'),

  /* 03 – EYX091 – EXTRA $60.000 (sin FEP planilla, fac adicionales FEP1202966) */
  ('2026-12-19','Sabado','ALPINA','CAMILO COCOMA','EYX091','26651 26657 FEP1202966','9554 7000 F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   8763990,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
   50,NULL,'TYM'),

  /* 04 – SPU120 – sin adicional (sin FEP planilla, fac adicionales FEP) */
  ('2026-12-19','Sabado','ALPINA','OSWALDO IBARRA','SPU120','26658 FEP1202964 FEP1202948 FEP1202956 FEP1202965','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   6512248,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 05 – TRK507 – sin adicional (fac adicionales AP839973 AP839975) */
  ('2026-12-19','Sabado','ALPINA','MIGUEL GONZALES','TRK507','26659 21690 AP839973 AP839975','9556 FUNDACION F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   10676564,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 06 – WEP384 – ADICIONAL $200.000 ENTREGA EN LA MERCED */
  ('2026-12-19','Sabado','ALPINA','YOFER LOPEZ','WEP384','26660 26683 21655','9557 9559 F','QUINCHIA','JUAN MANUEL DELGADO NARVAEZ, MANUEL ALEJANDRO RAMIREZ OVALLE',2,
   2,200000,'ADICIONAL AL FLETE $200.000 ENTREGA EN LA MERCED',
   11989493,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUINCHIA' LIMIT 1) + 200000,
   50,NULL,'TYM'),

  /* 07 – TJR835 – sin adicional (fac adicionales AP839972 AP839974, 2 auxiliares) */
  ('2026-12-19','Sabado','ALPINA','JORGE RIVILLAS','TJR835','26662 AP839972 AP839974','9559 FUNDACION F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'-',
   8094606,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1) + 0,
   84,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 08 – WFV015 – sin adicional */
  ('2026-12-19','Sabado','ALPINA','YONNI VALENCIA','WFV015','26650 26677','9601 9600','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,0,'-',
   5358904,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   55,NULL,'TYM'),

  /* 09 – TRL186 – sin adicional (planilla TSS, 2 auxiliares) */
  ('2026-12-19','Sabado','ALPINA','OSCAR RESTREPO','TRL186','26642TSS 26678 21677','9602 F TSS','ARMENIA','YERFREY FLOREZ, JOHN UTIMA',2,
   2,0,'-',
   7884379,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   57,NULL,'TYM'),

  /* 10 – LJS051 – sin adicional (2 auxiliares) */
  ('2026-12-19','Sabado','ALPINA','ANDRES GOMEZ','LJS051','26654 26679','9603 7010','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   8791194,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 11 – SXF257 – ADICIONAL $150.000 ENTREGA SUPER EXTRARUTA */
  ('2026-12-19','Sabado','ALPINA','FABIO RUIZ','SXF257','26653 26680 21676','9604 7008 F','QUIMBAYA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,150000,'ADICIONAL AL FLETE $150.000 ENTREGA DE SUPER EXTRARUTA',
   8048605,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1) + 150000,
   38,NULL,'TYM'),

  /* 12 – WLS478 – sin adicional (GENOVA) */
  ('2026-12-19','Sabado','ALPINA','HUMBERTO RINCON','WLS478','26663','9605','GENOVA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,0,'-',
   5194439,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GENOVA' LIMIT 1) + 0,
   32,NULL,'TYM'),

  /* 13 – WHM896 – EXTRA $60.000 (CAIMO BARCELONA) */
  ('2026-12-19','Sabado','ALPINA','ALEXANDER CUELLAR','WHM896','26664','9606 F','CAIMO BARCELONA','JHON WILSON GIRALDO CARVAJAL',1,
   1,60000,'WHM896 EXTRA $60.000',
   7723929,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAIMO BARCELONA' LIMIT 1) + 60000,
   47,NULL,'TYM'),

  /* ── ZONA PEREIRA / EJE CAFETERO ─────────────────────────────── */

  /* 14 – SMO183 – sin adicional */
  ('2026-12-19','Sabado','ALPINA','GABRIEL PEREZ','SMO183','26668','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   6549917,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   48,NULL,'TYM'),

  /* 15 – VZD334 – sin adicional */
  ('2026-12-19','Sabado','ALPINA','JULIAN CUELLAR','VZD334','26669','9454','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   5755721,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   36,NULL,'TYM'),

  /* 16 – TMZ674 – sin adicional */
  ('2026-12-19','Sabado','ALPINA','RICARDO LOPEZ','TMZ674','26670','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   6388432,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 17 – SPQ814 – sin adicional */
  ('2026-12-19','Sabado','ALPINA','CARLOS VELASCO','SPQ814','26671','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   5662185,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 18 – WHN317 – sin adicional */
  ('2026-12-19','Sabado','ALPINA','HUMBERTO PARRA','WHN317','26672','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   6429609,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 19 – PEK019 – sin adicional */
  ('2026-12-19','Sabado','ALPINA','MIGUEL TABARES','PEK019','26673','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   5605031,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 20 – WGZ876 – VALOR DE FLETE $320.000 (zona 9459, conductor PABLO RAMIREZ) */
  ('2026-12-19','Sabado','ALPINA','RICARDO PINEDA','WGZ876','26674','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'VALOR DE FLETE $320.000',
   7156271,
   320000,
   56,NULL,'TYM'),

  /* 21 – WLC133 – sin adicional (planilla TSS) */
  ('2026-12-19','Sabado','ALPINA','GABRIEL PEREZ','WLC133','26639TSS 26675','9460 TSS','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, MARLON MURILLO',2,
   2,0,'-',
   7965096,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   64,NULL,'TYM'),

  /* 22 – TTL256 – sin adicional (conductor ANDRES QUINTERO) */
  ('2026-12-19','Sabado','ALPINA','ANDRES QUINTERO','TTL256','26676 21679','9461 F','CARTAGO 2T','OSCAR MAURICIO RESTREPO MORENO',1,
   1,0,'-',
   6443125,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* 23 – EQY944 – sin adicional */
  ('2026-12-19','Sabado','ALPINA','GOBER CRISTANCHO','EQY944','26681','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,0,'-',
   5593219,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 24 – WTN748 – sin adicional (EL AGUILA VILLA NUEVA) */
  ('2026-12-19','Sabado','ALPINA','DIEGO RATIVA','WTN748','26682 21680','7005 F','EL AGUILA VILLA NUEVA','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'-',
   8688044,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='EL AGUILA VILLA NUEVA' LIMIT 1) + 0,
   29,NULL,'TYM'),

  /* 25 – ERK303 – sin adicional (PUEBLO RICO) */
  ('2026-12-19','Sabado','ALPINA','JORGE ALARCON','ERK303','26665 21678','7006 F','PUEBLO RICO','ROVINSON TORRES RIVERA',1,
   1,0,'-',
   9408456,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PUEBLO RICO' LIMIT 1) + 0,
   32,NULL,'TYM'),

  /* 26 – TNH494 – sin adicional (GUATICA ANSERMA, 2 auxiliares) */
  ('2026-12-19','Sabado','ALPINA','ADALBERTO MEJIA','TNH494','26666 21681','7007 F','GUATICA ANSERMA','LUIS CARLOS CADAVID RESTREPO, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'-',
   11216969,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GUATICA ANSERMA' LIMIT 1) + 0,
   60,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 27 – SQB119 – sin adicional (FLEISCHMANN S/ROSA-D/BRADAS → 'SANTA ROSA') */
  ('2026-12-19','Sabado','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21691','FLEISCHMANN','SANTA ROSA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   3987753,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1), 3987753) + 0,
   49,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-19'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
