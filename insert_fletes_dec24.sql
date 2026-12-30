/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: JUEVES 24 DICIEMBRE 2026
   Generado: 2026-12-24
   Notas:
     - SYU652  ADICIONAL AL FLETE $120.000 POR SUPER (fac adicionales FEP1203319 AP845005)
     - EYX091  ADICIONAL AL FLETE $300.000 DOBLE RUTA (zona 9553 9554 F, 2 planillas AP + FEP)
     - WFR160  sin adicional
     - TRK507  ADICIONAL AL FLETE $220.000 ADICIONAL QUE DEBIA SEBASTIAN (fac adicionales FEP1203320)
     - WEP384  EXTRA $60.000 (zona 9557 9559, IRRA LA FELISA VER RIOSUCIO, solo planilla AP)
     - TJR835  ADICIONAL AL FLETE $300.000 ENTREGA DE SUPER (CHINCHINA, 2 auxiliares, fac adicionales AP843558-559-560-561-564)
     - WGZ876  EXTRA $60.000 (zona 9560, SUPIA RIOSUCIO SUPER, 2 planillas AP)
     - JVM223  VALOR DE FLETE $500.000 (zona 7008, CALARCA, solo planilla AP)
     - WFV015  ADICIONAL AL FLETE $50.000 SE DEBIAN (zona 9601, ARMENIA)
     - TRL186  sin adicional (zona 9602, ARMENIA)
     - SPU120  sin adicional (zona 9603 F, CALARCA)
     - SXF257  sin adicional (zona 9604 F, MONTENEGRO PTAPAO, fac adicionales AP845016)
     - WLS478  ADICIONAL AL FLETE $100.000 ENTREGA DE NEG (zona 9605 7010 F, TEBAIDA, 2 auxiliares, fac adicionales AP845015-017-018)
     - WHM896  sin adicional (zona 9606 9600, CIRCASIA, 2 planillas AP + FEP)
     - SMO183  sin adicional (zona 9453)
     - VZD334  sin adicional (zona 9454)
     - TMZ674  sin adicional (zona 9455)
     - SPQ814  sin adicional (zona 9456, SANTA ROSA)
     - WHN317  sin adicional (zona 9457)
     - PEK019  sin adicional (zona 9458)
     - TTL256  sin adicional (zona 9459)
     - WLC133  sin adicional (zona 9460 TSS, 2 auxiliares, 2 planillas AP)
     - BCS450  sin adicional (zona 9461 9450, CARTAGO 2T, 2 planillas AP)
     - EQY944  sin adicional (zona 7004 F, 2 auxiliares)
     - WTN748  VALOR DE FLETE $600.000 ENTREGA DE SUPER Y EXTRA PENDIENTE (zona 7005 9450 F, CARTAGO 2T, 2 planillas AP)
     - ERK303  EXTRA $60.000 (zona 7006 F, LA VIRGINIA)
     - TNH494  sin adicional (zona 7007 9451 F, MISTRATO, 2 auxiliares, 2 planillas AP + FEP)
     - SQB119  FLEISCHMANN (solo FEP, PEREIRA - DOSQUEBRADAS)
     - TRF860  FLEISCHMANN ALBERTO (CARTAGO 2T, 2 planillas FEP)
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-24'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 24‑Dic‑2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES

  /* ── ZONA MANIZALES / VILLAMARIA ─────────────────────────────── */

  /* 01 – SYU652 – ADICIONAL AL FLETE $120.000 POR SUPER */
  ('2026-12-24','Jueves','ALPINA','JOHAN ECHEVERRY','SYU652','26810','9552 DELCENTRO F','MANIZALES VILLAMARIA','CESAR CASTILLO LONDOÑO',1,
   1,120000,'ADICIONAL AL FLETE $120.000 POR SUPER',
   18524785,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 120000,
   42,'FEP1203319 AP845005','TYM'),

  /* 02 – EYX091 – ADICIONAL AL FLETE $300.000 DOBLE RUTA */
  ('2026-12-24','Jueves','ALPINA','CAMILO COCOMA','EYX091','26811 26812 21757','9553 9554 F','MANIZALES VILLAMARIA','JHONNY LOPEZ',1,
   1,300000,'ADICIONAL AL FLETE $300.000 DOBLE RUTA',
   10945445,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 300000,
   75,NULL,'TYM'),

  /* 03 – WFR160 – sin adicional */
  ('2026-12-24','Jueves','ALPINA','LEANDRO LOPEZ','WFR160','26813 21758','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   9751420,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   62,NULL,'TYM'),

  /* 04 – TRK507 – ADICIONAL AL FLETE $220.000 ADICIONAL QUE DEBIA SEBASTIAN */
  ('2026-12-24','Jueves','ALPINA','MIGUEL GONZALES','TRK507','26814 21759','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,220000,'ADICIONAL AL FLETE $220.000 ADICIONAL QUE DEBIA SEBASTIAN',
   8613499,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 220000,
   48,'FEP1203320','TYM'),

  /* 05 – WEP384 – EXTRA $60.000 (IRRA LA FELISA VER RIOSUCIO, solo planilla AP) */
  ('2026-12-24','Jueves','ALPINA','YOFER LOPEZ','WEP384','26815','9557 9559','IRRA LA FELISA VER RIOSUCIO','CARLOS JIMENEZ',1,
   1,60000,'WEP384 EXTRA $60.000',
   12275811,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='IRRA LA FELISA VER RIOSUCIO' LIMIT 1) + 60000,
   33,NULL,'TYM'),

  /* 06 – TJR835 – ADICIONAL AL FLETE $300.000 ENTREGA DE SUPER (CHINCHINA, 2 auxiliares) */
  ('2026-12-24','Jueves','ALPINA','JORGE RIVILLAS','TJR835','26817 21768','9559 SUPER F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,300000,'ADICIONAL AL FLETE $300.000 ENTREGA DE SUPER',
   12416760,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1) + 300000,
   81,'AP843558-559-560-561-564','TYM'),

  /* 07 – WGZ876 – EXTRA $60.000 (SUPIA RIOSUCIO SUPER, 2 planillas AP) */
  ('2026-12-24','Jueves','ALPINA','RICARDO PINEDA','WGZ876','26764 26721','9560','SUPIA RIOSUCIO SUPER','JOHN EDWAR ZAPATA ACEVEDO',1,
   1,60000,'WGZ876 EXTRA $60.000',
   15850146,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SUPIA RIOSUCIO' LIMIT 1) + 60000,
   18,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 08 – JVM223 – VALOR DE FLETE $500.000 (CALARCA) */
  ('2026-12-24','Jueves','ALPINA','WILMAR','JVM223','26769','7008','CALARCA','JEISON MARIN',1,
   1,0,'VALOR DE FLETE $500.000',
   20716028,
   500000,
   3,NULL,'TYM'),

  /* 09 – WFV015 – ADICIONAL AL FLETE $50.000 SE DEBIAN */
  ('2026-12-24','Jueves','ALPINA','YONI VALENCIA','WFV015','26842','9601','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,50000,'ADICIONAL AL FLETE $50.000 SE DEBIAN',
   7507638,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 50000,
   55,NULL,'TYM'),

  /* 10 – TRL186 – sin adicional */
  ('2026-12-24','Jueves','ALPINA','OSCAR RESTREPO','TRL186','26843','9602','ARMENIA','YERFREY FLOREZ',1,
   1,0,'-',
   4278527,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   37,NULL,'TYM'),

  /* 11 – SPU120 – sin adicional (CALARCA) */
  ('2026-12-24','Jueves','ALPINA','OSWALDO IBARRA','SPU120','26844 21764','9603 F','CALARCA','JUAN CONTRERAS HERNANDEZ',1,
   1,0,'-',
   3845089,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CALARCA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 12 – SXF257 – sin adicional (MONTENEGRO PTAPAO, fac adicionales AP845016) */
  ('2026-12-24','Jueves','ALPINA','FABIO RUIZ','SXF257','26845 21741 21761','9604 F','MONTENEGRO PTAPAO','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,0,'-',
   7589559,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1) + 0,
   51,'AP845016','TYM'),

  /* 13 – WLS478 – ADICIONAL AL FLETE $100.000 ENTREGA DE NEG (TEBAIDA, 2 auxiliares) */
  ('2026-12-24','Jueves','ALPINA','HUMBERTO RINCON','WLS478','26829 26818 21762','9605 7010 F','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO, ELKIN GARCIA OCAMPO',2,
   2,100000,'ADICIONAL AL FLETE $100.000 ENTREGA DE NEG',
   11841466,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1) + 100000,
   41,'AP845015-017-018','TYM'),

  /* 14 – WHM896 – sin adicional (CIRCASIA, 2 planillas AP + FEP) */
  ('2026-12-24','Jueves','ALPINA','ALEXANDER CUELLAR','WHM896','26819 26807 21763','9606 9600','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'-',
   6215326,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1) + 0,
   33,NULL,'TYM'),

  /* ── ZONA PEREIRA / DOSQUEBRADAS ─────────────────────────────── */

  /* 15 – SMO183 – sin adicional */
  ('2026-12-24','Jueves','ALPINA','GABRIEL PEREZ','SMO183','26833','9453','PEREIRA - DOSQUEBRADAS','JUAN QUINTERO GRAJALES',1,
   1,0,'-',
   7386652,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 16 – VZD334 – sin adicional */
  ('2026-12-24','Jueves','ALPINA','JULIAN CUELLAR','VZD334','26834','9454','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   6875462,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 17 – TMZ674 – sin adicional */
  ('2026-12-24','Jueves','ALPINA','RICARDO LOPEZ','TMZ674','26835','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   6301632,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   49,NULL,'TYM'),

  /* 18 – SPQ814 – sin adicional (SANTA ROSA) */
  ('2026-12-24','Jueves','ALPINA','CARLOS VELASCO','SPQ814','26836','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   6060340,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 19 – WHN317 – sin adicional */
  ('2026-12-24','Jueves','ALPINA','HUMBERTO PARRA','WHN317','26837','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   8672988,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   59,NULL,'TYM'),

  /* 20 – PEK019 – sin adicional */
  ('2026-12-24','Jueves','ALPINA','MIGUEL TABARES','PEK019','26838','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   5737954,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 21 – TTL256 – sin adicional */
  ('2026-12-24','Jueves','ALPINA','ANDRES QUINTERO','TTL256','26839','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   6656655,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   49,NULL,'TYM'),

  /* 22 – WLC133 – sin adicional (zona 9460 TSS, 2 auxiliares, 2 planillas AP) */
  ('2026-12-24','Jueves','ALPINA','GABRIEL PEREZ','WLC133','26750TSS 26840','9460 TSS','PEREIRA - DOSQUEBRADAS','MARLON MURILLO, ABRAHAM RIOS',2,
   2,0,'-',
   10678383,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   58,NULL,'TYM'),

  /* 23 – BCS450 – sin adicional (CARTAGO 2T, zona 9461 9450, 2 planillas AP) */
  ('2026-12-24','Jueves','ALPINA','CRISTIAN ZULUAGA','BCS450','26804 26841','9461 9450','CARTAGO 2T','OSCAR RESTREPO MORENO',1,
   1,0,'-',
   8917483,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 24 – EQY944 – sin adicional (zona 7004 F, 2 auxiliares) */
  ('2026-12-24','Jueves','ALPINA','GOBER CRISTANCHO','EQY944','26847','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS, JOHN UTIMA',2,
   2,0,'-',
   7490962,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 25 – WTN748 – VALOR DE FLETE $600.000 ENTREGA DE SUPER Y EXTRA PENDIENTE (CARTAGO 2T) */
  ('2026-12-24','Jueves','ALPINA','DIEGO RATIVA','WTN748','26762 26848','7005 9450 F','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'VALOR DE FLETE $600.000 ENTREGA DE SUPER Y EXTRA PENDIENTE',
   7892550,
   600000,
   36,NULL,'TYM'),

  /* 26 – ERK303 – EXTRA $60.000 (LA VIRGINIA) */
  ('2026-12-24','Jueves','ALPINA','JORGE ALARCON','ERK303','26820 21765','7006 F','LA VIRGINIA','ROVINSON TORRES RIVERA',1,
   1,60000,'ERK303 EXTRA $60.000',
   9359513,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='LA VIRGINIA' LIMIT 1) + 60000,
   51,NULL,'TYM'),

  /* 27 – TNH494 – sin adicional (MISTRATO, 2 auxiliares, 2 planillas AP + FEP) */
  ('2026-12-24','Jueves','ALPINA','ADALBERTO MEJIA','TNH494','26821 26805 21766','7007 9451 F','MISTRATO','LUIS CARLOS CADAVID RESTREPO, SAMUEL ARIAS',2,
   2,0,'-',
   14534991,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MISTRATO' LIMIT 1) + 0,
   58,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 28 – SQB119 – FLEISCHMANN (solo FEP, PEREIRA - DOSQUEBRADAS) */
  ('2026-12-24','Jueves','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21769','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','DIEGO FRANCO',1,
   1,0,'-',
   6066912,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1), 6066912) + 0,
   51,NULL,'TYM'),

  /* 29 – TRF860 – FLEISCHMANN ALBERTO (CARTAGO 2T, 2 planillas FEP) */
  ('2026-12-24','Jueves','FLEISCHMANN','ALBERTO','TRF860','21767 21770','FLEISCHMANN','CARTAGO 2T','JULIAN RODRIGUEZ',1,
   1,0,'-',
   5786100,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1), 5786100) + 0,
   41,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-24'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
