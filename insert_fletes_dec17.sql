/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: JUEVES 17 DICIEMBRE 2026
   Generado: 2026-12-17
   Notas:
     - EYX091  EXTRA $60.000 (zona 9554 → NEIRA)
     - TUL630  VALOR DE FLETE $600.000 INCLUYE EXTRA PARA ENTREGA (RDA S JOSE BELALCAZAR)
     - WFV015  VALOR DE FLETE $600.000 INCLUYE EXTRA ENTREGA Y DESCARGUE (zona 7008 → CALARCA, sin auxiliar)
     - EQN953  VALOR DE FLETE $500.000 (zona 9601 P/ESPEJO → ARMENIA)
     - TJR835  VALOR DE FLETE $500.000 (zona 9461 9450TSS → CARTAGO 2T, auxiliar MARLON MURILLO)
     - WTN748  ADICIONAL $120.000 EXTRAS PENDIENTES Y ENTREGA DE SUPER (conductor SAMUEL ARIAS)
     - TTL256 y TJR835 van ambos a CARTAGO 2T
     - TNH494 toma zona 7007 9451 F → VITERBO (con LUIS CARLOS CADAVID + ABRAHAM RIOS)
     - SYU652  sin FEP planilla (fac adicionales AP837186 FEP1202692)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - SAMUEL ARIAS     → SAMUEL ANDRES ARIAS ARCILA (hoy conductor de WTN748)
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
     - ANDRES GIRALDO (LUM993) → conductor con apellido esta vez
     - JOHN UTIMA       → auxiliar extra WLS478
     - MARLON MURILLO   → conductor TJR835 hoy
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-17'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 17‑Dic‑2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES

  /* ── ZONA MANIZALES / VILLAMARIA ─────────────────────────────── */

  /* 01 – SYU652 – sin adicional (sin FEP, fac adicionales AP837186 FEP1202692) */
  ('2026-12-17','Jueves','ALPINA','JOHAN ECHEVERRY','SYU652','26575 AP837186 FEP1202692','9552 UNOAC F','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,0,'-',
   8652561,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 02 – WFR160 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','LEANDRO LOPEZ','WFR160','26576 21649 21647','9553 F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,0,'-',
   4375791,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   37,NULL,'TYM'),

  /* 03 – EYX091 – EXTRA $60.000 (NEIRA) */
  ('2026-12-17','Jueves','ALPINA','CAMILO COCOMA','EYX091','26577 21632','9554 F','NEIRA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   8353030,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='NEIRA' LIMIT 1) + 60000,
   58,NULL,'TYM'),

  /* 04 – SPU120 – sin adicional (fac adicionales FEP1202685) */
  ('2026-12-17','Jueves','ALPINA','OSWALDO IBARRA','SPU120','26578 21650 FEP1202685','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   6696883,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 05 – TRK507 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','MIGUEL GONZALES','TRK507','26579 21651','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   4733317,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 06 – WEP384 – sin adicional (RIOSUCIO, 2 auxiliares) */
  ('2026-12-17','Jueves','ALPINA','YOFER LOPEZ','WEP384','26580 21614 21635','9557 F','RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, MANUEL ALEJANDRO RAMIREZ OVALLE',2,
   2,0,'-',
   14690067,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 07 – TUL630 – VALOR DE FLETE $600.000 (RDA S JOSE BELALCAZAR) */
  ('2026-12-17','Jueves','ALPINA','JUAN DAVID PINEDA','TUL630','26582 21634','9559 F','RDA S JOSE BELALCAZAR','BRANDON STEVEN GIL BAEZ',1,
   1,0,'VALOR DE FLETE $600.000 INCLUYE EXTRA PARA ENTREGA',
   12492517,
   600000,
   57,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 08 – WFV015 – VALOR DE FLETE $600.000 (CALARCA, sin auxiliar) */
  ('2026-12-17','Jueves','ALPINA','YONNI VALENCIA','WFV015','26574','7008','CALARCA','NO APLICA',0,
   0,0,'VALOR DE FLETE $600.000 INCLUYE EXTRA PARA ENTREGA Y DESCARGUE',
   10054948,
   600000,
   3,NULL,'TYM'),

  /* 09 – EQN953 – VALOR DE FLETE $500.000 (fac adicionales AP838640) */
  ('2026-12-17','Jueves','ALPINA','ORLANDO VASQUEZ','EQN953','26599 AP838640','9601 P/ESPEJO','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,0,'VALOR DE FLETE $500.000',
   7059446,
   500000,
   51,NULL,'TYM'),

  /* 10 – TRL186 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','OSCAR RESTREPO','TRL186','26600','9602','ARMENIA','YERFREY FLOREZ',1,
   1,0,'-',
   6521965,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   58,NULL,'TYM'),

  /* 11 – LJS051 – sin adicional (fac adicionales AP838638 AP838639) */
  ('2026-12-17','Jueves','ALPINA','ANDRES GOMEZ','LJS051','26601 AP838638 AP838639','9603 ANDY','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ',1,
   1,0,'-',
   6496603,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 12 – SXF257 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','FABIO RUIZ','SXF257','26602 21636','9604 F','ALCALA ULLOA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,0,'-',
   7869370,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ALCALA ULLOA' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 13 – WLS478 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','HUMBERTO RINCON','WLS478','26583 21639','9605 F','CAICEDONIA','CHRISTIAN DAVID CAICEDO MONTAÑO, JOHN UTIMA',2,
   2,0,'-',
   10072788,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAICEDONIA' LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* 14 – WHM896 – sin adicional (FILANDIA) */
  ('2026-12-17','Jueves','ALPINA','ALEXANDER CUELLAR','WHM896','26584 26573 21615 21638','9606 9600 F','FILANDIA','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'-',
   10289248,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='FILANDIA' LIMIT 1) + 0,
   39,NULL,'TYM'),

  /* ── ZONA PEREIRA / EJE CAFETERO ─────────────────────────────── */

  /* 15 – SMO183 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','GABRIEL PEREZ','SMO183','26589','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   4221413,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   42,NULL,'TYM'),

  /* 16 – VZD334 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','JULIAN CUELLAR','VZD334','26590 21641','9454 F','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   7920794,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 17 – TMZ674 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','RICARDO LOPEZ','TMZ674','26591','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   5116688,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 18 – SPQ814 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','CARLOS VELASCO','SPQ814','26592 26605','9456 7002','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   6467857,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 19 – WHN317 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','HUMBERTO PARRA','WHN317','26593 21644','9457 F','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   6324525,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* 20 – PEK019 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','MIGUEL TABARES','PEK019','26594','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   7350963,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 21 – LUM993 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','ANDRES GIRALDO','LUM993','26595','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   5682246,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   40,NULL,'TYM'),

  /* 22 – WLC133 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','GABRIEL PEREZ','WLC133','26596','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES',1,
   1,0,'-',
   6237855,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 23 – TTL256 – sin adicional (CARTAGO 2T, conductor HECTOR MARIN) */
  ('2026-12-17','Jueves','ALPINA','HECTOR MARIN','TTL256','26597','9461','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'-',
   8103878,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 24 – TJR835 – VALOR DE FLETE $500.000 (CARTAGO 2T, conductor MARLON MURILLO) */
  ('2026-12-17','Jueves','ALPINA','MARLON MURILLO','TJR835','26563 26552','9461 9450TSS','CARTAGO 2T','NO APLICA',0,
   0,0,'VALOR DE FLETE $500.000',
   12437888,
   500000,
   40,NULL,'TYM'),

  /* 25 – EQY944 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','GOBER CRISTANCHO','EQY944','26603 21642','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,0,'-',
   13056594,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 26 – WTN748 – ADICIONAL $120.000 EXTRAS PENDIENTES Y ENTREGA SUPER */
  ('2026-12-17','Jueves','ALPINA','SAMUEL ANDRES ARIAS ARCILA','WTN748','26571 26604','7005 9450 F','CARTAGO 2T','NO APLICA',0,
   0,120000,'ADICIONAL AL FLETE $120.000 EXTRAS PENDIENTES Y ENTREGA DE SUPER',
   10296179,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 120000,
   41,NULL,'TYM'),

  /* 27 – ERK303 – sin adicional */
  ('2026-12-17','Jueves','ALPINA','JORGE ALARCON','ERK303','26585 21640','7006 F','APIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   10867533,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='APIA' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 28 – TNH494 – sin adicional (zona 7007 9451 F → VITERBO, 2 auxiliares) */
  ('2026-12-17','Jueves','ALPINA','ADALBERTO MEJIA','TNH494','26586 26572 21645','7007 9451 F','VITERBO','LUIS CARLOS CADAVID RESTREPO, ABRAHAM RIOS',2,
   2,0,'-',
   14930249,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='VITERBO' LIMIT 1) + 0,
   65,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 29 – SQB119 – sin adicional */
  ('2026-12-17','Jueves','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21652 21643','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   3877116,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1), 3877116) + 0,
   40,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-17'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
