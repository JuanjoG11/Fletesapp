/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: VIERNES 11 DICIEMBRE 2026
   Generado: 2026-12-11
   Notas:
     - TUL630 (zona 7002 CHINCHINA)   VALOR DE FLETE $900.000 INCLUYE DESCARGUE Y ENTREGA
     - TUL630 (zona 7008 CALARCA)     VALOR DE FLETE $900.000 INCLUYE DESCARGUE Y ENTREGA
       → TUL630 sale DOS VECES: Chinchina y Calarca — se insertan como dos fletes distintos
     - WFR160  ADICIONAL $70.000 POR SUPERMERCADO
     - EYX091  EXTRA $60.000  (zona 9554 → NEIRA)
     - WEP384  ADICIONAL $250.000 ENTREGA DE FLEISCHMANN/BONAFONT
     - TJR835  VALOR DE FLETE $500.000
     - LJS051  EXTRA $60.000  (zona 9560 TSS → RIOSUCIO-SUPIA SUPERMERCADO)
     - WGZ876  ADICIONAL $300.000 ENTREGA DE FLEISCHMANN Y TSS EN AGUADAS
     - WFV015  ADICIONAL $120.000 (extra pendiente + NG)
     - SXF257  ADICIONAL $150.000 ENTREGA DE NEGOCIACION/SOBRECARGO
     - BCS450  VALOR DE FLETE $310.000 (precio fijo, sin auxiliar registrado)
     - VZD334  EXTRA $60.000
     - EQY944  EXTRA $100.000 PENDIENTE (zona 7004 → MARSELLA)
     - MAT480  VALOR DE FLETE $350.000 (precio fijo, sin pedidos registrados)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - SAMUEL ARIAS     → SAMUEL ANDRES ARIAS ARCILA
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE (LJS051)
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
     - ANDRES (LUM993)  → conductor sin apellido en planilla
     - ALBERTO (MAT480) → conductor sin apellido en planilla
     - MARLON MURILLO   → auxiliar extra WLC133
     - YESID PATIÑO     → auxiliar extra WGZ876
     - JAIDER MARTINEZ  → auxiliar extra TJR835
     - MICHAEL HIGUITA  → auxiliar extra WEP384
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-11'
  AND proveedor IN ('ALPINA','FLEISCHMANN','ZENU');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 11‑Dic‑2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES

  /* ── ZONA MANIZALES / OCCIDENTE ──────────────────────────────── */

  /* 01 – TUL630 (CHINCHINA) – VALOR DE FLETE $900.000 */
  ('2026-12-11','Viernes','ALPINA','JUAN DAVID','TUL630','26333 26396','7002','CHINCHINA','NO APLICA',0,
   0,0,'VALOR DE FLETE $900.000 INCLUYE DESCARGUE Y ENTREGA',
   16290401,
   900000,
   5,NULL,'TYM'),

  /* 02 – SYU652 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','JOHAN ECHEVERRY','SYU652','26386 FEP1202061','9552 F','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,0,'-',
   6197270,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 03 – WFR160 – ADICIONAL $70.000 POR SUPERMERCADO */
  ('2026-12-11','Viernes','ALPINA','LEANDRO LOPEZ','WFR160','26387 26383 21558','9553 7001 F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,70000,'ADICIONAL $70.000 POR SUPERMERCADO',
   9139198,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 70000,
   40,NULL,'TYM'),

  /* 04 – EYX091 – EXTRA $60.000 (NEIRA) */
  ('2026-12-11','Viernes','ALPINA','CAMILO COCOMA','EYX091','26388 21553','9554 F','NEIRA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   9909998,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='NEIRA' LIMIT 1) + 60000,
   58,NULL,'TYM'),

  /* 05 – SPU120 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','OSWALDO IBARRA','SPU120','26389 21556','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   8399409,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   55,NULL,'TYM'),

  /* 06 – TRK507 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','MIGUEL GONZALES','TRK507','26390 21557 21555 FEP1202068 AP831984','9556 PALERMO F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   6552860,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   38,NULL,'TYM'),

  /* 07 – WEP384 – ADICIONAL $250.000 ENTREGA FLEISCHMANN/BONAFONT */
  ('2026-12-11','Viernes','ALPINA','YOFER LOPEZ','WEP384','26391 FEP1202081 FEP1202088 AP830223','9557 F','RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, MICHAEL HIGUITA',2,
   2,250000,'ADICIONAL AL FLETE $250.000 ENTREGA DE FLEISCHMANN/BONAFONT',
   14070163,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO' LIMIT 1) + 250000,
   54,NULL,'TYM'),

  /* 08 – TJR835 – VALOR DE FLETE $500.000 */
  ('2026-12-11','Viernes','ALPINA','JORGE RIVILLAS','TJR835','26393 FEP1202084 FEP1202090 FEP1202091 FEP1202093 FEP1202096','9559 F','RDA S JOSE BELALCAZAR','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'VALOR DE FLETE $500.000',
   14161298,
   500000,
   56,NULL,'TYM'),

  /* 09 – LJS051 – EXTRA $60.000 (RIOSUCIO-SUPIA SUPER, zona 9560 TSS) */
  ('2026-12-11','Viernes','ALPINA','ANDRES GOMEZ','LJS051','26339TSS 26377','9560 TSS','RIOSUCIO-SUPIA SUPERMERCADO','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
   1,60000,'LJS051 EXTRA $60.000',
   9283477,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO-SUPIA SUPERMERCADO' LIMIT 1) + 60000,
   9,NULL,'TYM'),

  /* 10 – WGZ876 – ADICIONAL $300.000 ENTREGA FLEISCHMANN Y TSS EN AGUADAS */
  ('2026-12-11','Viernes','ALPINA','RICARDO PINEDA','WGZ876','26340 26392 21518 21547','9558 F','PACORA SALAMINA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO',2,
   2,300000,'ADICIONAL AL FLETE $300.000 ENTREGA DE FLEISCHMANN Y TSS EN AGUADAS',
   15572791,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PACORA SALAMINA' LIMIT 1) + 300000,
   81,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 11 – TUL630 (CALARCA) – VALOR DE FLETE $900.000 */
  ('2026-12-11','Viernes','ALPINA','JUAN DAVID','TUL630','26380','7008','CALARCA','NO APLICA',0,
   0,0,'VALOR DE FLETE $900.000 INCLUYE DESCARGUE Y ENTREGA',
   18817277,
   900000,
   4,NULL,'TYM'),

  /* 12 – WFV015 – ADICIONAL $120.000 (extra pendiente + NG) */
  ('2026-12-11','Viernes','ALPINA','YONNI VALENCIA','WFV015','26330 26409','9601 7009','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,120000,'ADICIONAL $120.000 UN EXTRA PENDIENTE Y UNA NG',
   10104568,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 120000,
   55,NULL,'TYM'),

  /* 13 – TRL186 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','OSCAR RESTREPO','TRL186','26385 26410','9602 7009','ARMENIA','YERFREY FLOREZ',1,
   1,0,'-',
   11551428,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   55,NULL,'TYM'),

  /* 14 – WHM896 – sin adicional (FAC ADICIONALES: AP829454) */
  ('2026-12-11','Viernes','ALPINA','ALEXANDER CUELLAR','WHM896','26360TSS 26411 AP829454','9603 ANDY TSS','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ',1,
   1,0,'-',
   7569968,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   60,NULL,'TYM'),

  /* 15 – SXF257 – ADICIONAL $150.000 NEGOCIACION/SOBRECARGO */
  ('2026-12-11','Viernes','ALPINA','FABIO RUIZ','SXF257','26412 21549','9604 F','ALCALA ULLOA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,150000,'ADICIONAL AL FLETE $150.000 ENTREGA DE NEGOCIACION/SOBRECARGO',
   10000382,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ALCALA ULLOA' LIMIT 1) + 150000,
   42,NULL,'TYM'),

  /* 16 – WLS478 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','HUMBERTO RINCON','WLS478','26394 21551','9605 F','CAICEDONIA','CHRISTIAN DAVID CAICEDO MONTAÑO, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'-',
   15510164,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAICEDONIA' LIMIT 1) + 0,
   70,NULL,'TYM'),

  /* 17 – MAT480 – VALOR DE FLETE $350.000 (precio fijo, sin pedidos) */
  ('2026-12-11','Viernes','ALPINA','ELKIN AGUIRRE','MAT480','','LECHE 9606-9600','FILANDIA','NO APLICA',0,
   0,0,'VALOR DE FLETE $350.000',
   0,
   350000,
   0,NULL,'TYM'),

  /* 18 – TTL256 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','ANDRES QUINTERO','TTL256','26395 26378 21520','9606 9600 F','FILANDIA','JHON WILSON GIRALDO CARVAJAL, JOHN UTIMA',2,
   2,0,'-',
   18974399,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='FILANDIA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* ── ZONA PEREIRA / EJE CAFETERO ─────────────────────────────── */

  /* 19 – BCS450 – VALOR DE FLETE $310.000 (precio fijo, TSS, ZENU) */
  ('2026-12-11','Viernes','ZENU','CRISTIAN ZULUAGA','BCS450','26351TSS 26356TSS','9455TSS 9460TSS','PEREIRA - DOSQUEBRADAS','NO APLICA',0,
   0,0,'VALOR DE FLETE $310.000',
   4610348,
   310000,
   31,NULL,'TYM'),

  /* 20 – SMO183 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','GABRIEL PEREZ','SMO183','26400','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   6316139,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 21 – VZD334 – EXTRA $60.000 */
  ('2026-12-11','Viernes','ALPINA','JULIAN CUELLAR','VZD334','26401 21541','9454 F','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,60000,'VZD334 EXTRA $60.000',
   15201258,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
   62,NULL,'TYM'),

  /* 22 – TMZ674 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','RICARDO LOPEZ','TMZ674','26402','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   6264352,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 23 – SPQ814 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','CARLOS VELASCO','SPQ814','26403 21546','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   6016091,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 24 – WHN317 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','HUMBERTO PARRA','WHN317','26404 21544','9457 F','ARABIA ALTAGRACIA','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   6733673,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARABIA ALTAGRACIA' LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* 25 – PEK019 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','MIGUEL TABARES','PEK019','26405','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   7025697,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 26 – LUM993 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','ANDRES','LUM993','26406','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   7880456,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* 27 – WLC133 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','GABRIEL PEREZ','WLC133','26407','9460','PEREIRA','SANTIAGO HENAO MORALES, MARLON MURILLO',2,
   2,0,'-',
   6676690,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA' LIMIT 1) + 0,
   40,NULL,'TYM'),

  /* 28 – TNH494 – sin adicional (FAC ADICIONALES: AP830843) */
  ('2026-12-11','Viernes','ALPINA','ADALBERTO MEJIA','TNH494','26408 AP830843','9461 MERCAMOS','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
   1,0,'-',
   10782637,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 29 – EQY944 – EXTRA $100.000 PENDIENTE (MARSELLA) */
  ('2026-12-11','Viernes','ALPINA','GOBER CRISTANCHO','EQY944','26413 21528 21543','7004 F','MARSELLA','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,100000,'EXTRA PENDIENTE $100.000',
   14415063,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MARSELLA' LIMIT 1) + 100000,
   56,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 30 – WTN748 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','DIEGO RATIVA','WTN748','26329 26414','7005 9450','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'-',
   8285041,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 31 – ERK303 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','JORGE ALARCON','ERK303','26397 21542 21540','7006 F','APIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   9920956,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='APIA' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 32 – JVM223 – sin adicional */
  ('2026-12-11','Viernes','ALPINA','WILMAR CARDONA','JVM223','26376 26398 21545','7007 9451 F','VITERBO','LUIS CARLOS CADAVID RESTREPO, ABRAHAM RIOS',2,
   2,0,'-',
   15141526,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='VITERBO' LIMIT 1) + 0,
   68,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 33 – SQB119 – sin adicional */
  ('2026-12-11','Viernes','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21552','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   3579672,
   (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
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
WHERE fecha = '2026-12-11'
  AND proveedor IN ('ALPINA','FLEISCHMANN','ZENU')
ORDER BY proveedor, placa;
