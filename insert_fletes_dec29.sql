/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MARTES 29 DICIEMBRE 2026
   Generado: 2026-12-29
   Notas:
     - EQN953  VALOR DE FLETE $600.000 + EXTRA (zona 7002, CHINCHINA, solo planilla AP)
     - MAT480  VALOR DE FLETE $800.000 (zona 9550, MANIZALES VILLAMARIA, fac adicionales AP845004) — sin auxiliar
     - SYU652  ADICIONAL AL FLETE $500.000 ENTREGA DE SUPER Y DE NEGOCIACION (zona 9552 PALERMO F, fac adicionales AP850621)
     - WFR160  ADICIONAL AL FLETE $150.000 ENTREGA DE EXTRARUTA (zona 9553 PUNTOM F, fac adicionales AP849997)
     - EYX091  EXTRA $60.000 (zona 9554 F, NEIRA)
     - SPU120  sin adicional (zona 9555 RECREAC F, fac adicionales AP848533 AP848535)
     - TRK507  sin adicional (zona 9556 UNOAG F, fac adicionales AP849998, solo planilla AP)
     - WEP384  ADICIONAL AL FLETE $400.000 ENTREGA DE EXTRARUTA DE FLEISCHMANN Y EXTRA (zona 9557 F, 2 auxiliares)
     - TJR835  VALOR DE FLETE $500.000 (zona 9559 F, RDA S JOSE BELALCAZAR, 2 auxiliares)
     - TJX795  VALOR DE FLETE $800.000 ENTREGA EN CALARCA Y MONTENEGRO (zona 7010 7008, 3 planillas AP) — sin auxiliar
     - JVM223  ADICIONAL AL FLETE $200.000 ENTREGA DE NEGOCIACION Y EXTRA (zona 9601 7009, 2 planillas AP)
     - TRL186  sin adicional (zona 9602, ARMENIA, solo planilla AP)
     - WHM896  sin adicional (zona 9603 7009, ARMENIA, 2 planillas AP)
     - SXF257  sin adicional (zona 9604 F, ALCALA ULLOA)
     - WLS478  sin adicional (zona 9605 F, CAICEDONIA, 2 auxiliares: CHRISTIAN CAICEDO + SAMUEL ARIAS)
     - WFV015  ADICIONAL AL FLETE $150.000 EXTRA Y NEGOCIACION (zona 9606 9600 F, FILANDIA, 2 planillas AP + FEP)
     - SMO183  sin adicional (zona 9453)
     - VZD334  EXTRA $60.000 (zona 9454)
     - TMZ674  sin adicional (zona 9455)
     - SPQ814  sin adicional (zona 9456 F, SANTA ROSA)
     - WHN317  sin adicional (zona 9457)
     - PEK019  sin adicional (zona 9458)
     - WLC133  EXTRA $60.000 (zona 9460 TSS, 2 planillas AP)
     - DQA454  sin adicional (zona 9461, CARTAGO 2T)
     - EQY944  EXTRA $60.000 (zona 7004 F, MARSELLA)
     - MAT480  VALOR DE FLETE $600.000 ENTREGA 4 CLIENTES DE CARTAGO Y NEGO (zona 9450, CARTAGO 2T, 2 planillas AP) — aparece 2 veces
     - WTN748  sin adicional (zona 7005 F, CARTAGO 2T)
     - ERK303  sin adicional (zona 7006 F, APIA, 2 auxiliares: ROVINSON TORRES + ELKIN GARCIA)
     - TNH494  EXTRA $60.000 (zona 7007 9451 F, VITERBO, 2 planillas AP + FEP)
     - SQB119  FLEISCHMANN — ADICIONAL AL FLETE $150.000 ENTREGA MERCASA ALPINA Y POSTOBON
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-29'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 29‑Dic‑2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES

  /* ── ZONA MANIZALES / VILLAMARIA ─────────────────────────────── */

  /* 01 – EQN953 – VALOR DE FLETE $600.000 + EXTRA (CHINCHINA) */
  ('2026-12-29','Martes','ALPINA','ORLANDO VASQUEZ','EQN953','26989','7002','CHINCHINA','JEISON MARIN',1,
   1,0,'VALOR DE FLETE $600.000 + EXTRA',
   15879965,
   600000,
   2,NULL,'TYM'),

  /* 02 – MAT480 – VALOR DE FLETE $800.000 (MANIZALES VILLAMARIA, fac adicionales AP845004) */
  ('2026-12-29','Martes','ALPINA','ELKIN AGUIRRE','MAT480',NULL,'9550','MANIZALES VILLAMARIA','NO APLICA',0,
   0,0,'VALOR DE FLETE $800.000',
   23580000,
   800000,
   1,'AP845004','TYM'),

  /* 03 – SYU652 – ADICIONAL AL FLETE $500.000 ENTREGA DE SUPER Y DE NEGOCIACION */
  ('2026-12-29','Martes','ALPINA','JOHAN ECHEVERRY','SYU652','26785 26961 21825 21823','9552 PALERMO F','MANIZALES VILLAMARIA','CESAR CASTILLO LONDOÑO',1,
   1,500000,'ADICIONAL AL FLETE $500.000 ENTREGA DE SUPER Y DE NEGOCIACION',
   21421545,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 500000,
   48,'AP850621','TYM'),

  /* 04 – WFR160 – ADICIONAL AL FLETE $150.000 ENTREGA DE EXTRARUTA */
  ('2026-12-29','Martes','ALPINA','LEANDRO LOPEZ','WFR160','26962 21824','9553 PUNTOM F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,150000,'ADICIONAL AL FLETE $150.000 ENTREGA DE EXTRARUTA',
   8414709,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 150000,
   37,'AP849997','TYM'),

  /* 05 – EYX091 – EXTRA $60.000 (NEIRA) */
  ('2026-12-29','Martes','ALPINA','CAMILO COCOMA','EYX091','26963 21822','9554 F','NEIRA','JHONNY LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   12038219,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='NEIRA' LIMIT 1) + 60000,
   62,NULL,'TYM'),

  /* 06 – SPU120 – sin adicional (zona 9555 RECREAC F, fac adicionales AP848533 AP848535) */
  ('2026-12-29','Martes','ALPINA','OSWALDO IBARRA','SPU120','26964 21826','9555 RECREAC F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   8358479,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   53,'AP848533 AP848535','TYM'),

  /* 07 – TRK507 – sin adicional (zona 9556 UNOAG F, fac adicionales AP849998, solo planilla AP) */
  ('2026-12-29','Martes','ALPINA','MIGUEL GONZALES','TRK507','26965','9556 UNOAG F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   11800763,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   45,'AP849998','TYM'),

  /* 08 – WEP384 – ADICIONAL AL FLETE $400.000 ENTREGA DE EXTRARUTA DE FLEISCHMANN Y EXTRA (2 auxiliares) */
  ('2026-12-29','Martes','ALPINA','YOFER LOPEZ','WEP384','26966 21830 21829','9557 F','IRRA LA FELISA VER RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, MANUEL RAMIREZ',2,
   2,400000,'ADICIONAL AL FLETE $400.000 ENTREGA DE EXTRARUTA DE FLEISCHMANN Y EXTRA',
   18229437,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='IRRA LA FELISA VER RIOSUCIO' LIMIT 1) + 400000,
   35,NULL,'TYM'),

  /* 09 – TJR835 – VALOR DE FLETE $500.000 (RDA S JOSE BELALCAZAR, 2 auxiliares) */
  ('2026-12-29','Martes','ALPINA','JORGE RIVILLAS','TJR835','26968 21828','9559 F','RDA S JOSE BELALCAZAR','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'VALOR DE FLETE $500.000',
   15040202,
   500000,
   56,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 10 – TJX795 – VALOR DE FLETE $800.000 ENTREGA EN CALARCA Y MONTENEGRO (3 planillas AP) */
  ('2026-12-29','Martes','ALPINA','ANDRES QUINTERO','TJX795','26830 26825 26824','7010 7008','CALARCA','NO APLICA',0,
   0,0,'VALOR DE FLETE $800.000 ENTREGA EN CALARCA Y MONTENEGRO',
   17715310,
   800000,
   3,NULL,'TYM'),

  /* 11 – JVM223 – ADICIONAL AL FLETE $200.000 ENTREGA DE NEGOCIACION Y EXTRA (2 planillas AP) */
  ('2026-12-29','Martes','ALPINA','WILMAR','JVM223','26826 26985','9601 7009','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,200000,'ADICIONAL AL FLETE $200.000 ENTREGA DE NEGOCIACION Y EXTRA',
   12521189,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 200000,
   51,NULL,'TYM'),

  /* 12 – TRL186 – sin adicional (solo planilla AP) */
  ('2026-12-29','Martes','ALPINA','OSCAR RESTREPO','TRL186','26986','9602','ARMENIA','YERFREY FLOREZ',1,
   1,0,'-',
   7210424,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 13 – WHM896 – sin adicional (zona 9603 7009, 2 planillas AP) */
  ('2026-12-29','Martes','ALPINA','ALEXANDER CUELLAR','WHM896','26959 26987','9603 7009','ARMENIA','JUAN CONTRERAS HERNANDEZ',1,
   1,0,'-',
   6916131,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 14 – SXF257 – sin adicional (ALCALA ULLOA) */
  ('2026-12-29','Martes','ALPINA','FABIO RUIZ','SXF257','26988 21831','9604 F','ALCALA ULLOA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,0,'-',
   6559938,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ALCALA ULLOA' LIMIT 1) + 0,
   35,NULL,'TYM'),

  /* 15 – WLS478 – sin adicional (CAICEDONIA, 2 auxiliares) */
  ('2026-12-29','Martes','ALPINA','HUMBERTO RINCON','WLS478','26969 21833','9605 F','CAICEDONIA','CHRISTIAN DAVID CAICEDO MONTAÑO, SAMUEL ARIAS',2,
   2,0,'-',
   13393513,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAICEDONIA' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 16 – WFV015 – ADICIONAL AL FLETE $150.000 EXTRA Y NEGOCIACION (FILANDIA, 2 planillas AP + FEP) */
  ('2026-12-29','Martes','ALPINA','YONI VALENCIA','WFV015','26970 26958 21812','9606 9600 F','FILANDIA','JHON WILSON GIRALDO CARVAJAL',1,
   1,150000,'ADICIONAL AL FLETE $150.000 EXTRA Y NEGOCIACION',
   17995471,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='FILANDIA' LIMIT 1) + 150000,
   34,NULL,'TYM'),

  /* ── ZONA PEREIRA / DOSQUEBRADAS ─────────────────────────────── */

  /* 17 – SMO183 – sin adicional */
  ('2026-12-29','Martes','ALPINA','GABRIEL PEREZ','SMO183','26976','9453','PEREIRA - DOSQUEBRADAS','JUAN QUINTERO GRAJALES',1,
   1,0,'-',
   6467406,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 18 – VZD334 – EXTRA $60.000 */
  ('2026-12-29','Martes','ALPINA','JULIAN CUELLAR','VZD334','26977','9454','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,60000,'VZD334 EXTRA $60.000',
   8672737,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
   47,NULL,'TYM'),

  /* 19 – TMZ674 – sin adicional */
  ('2026-12-29','Martes','ALPINA','RICARDO LOPEZ','TMZ674','26978','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   5520818,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 20 – SPQ814 – sin adicional (SANTA ROSA) */
  ('2026-12-29','Martes','ALPINA','CARLOS VELASCO','SPQ814','26979 21838','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   4698658,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   37,NULL,'TYM'),

  /* 21 – WHN317 – sin adicional */
  ('2026-12-29','Martes','ALPINA','HUMBERTO PARRA','WHN317','26980','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   9817264,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 22 – PEK019 – sin adicional */
  ('2026-12-29','Martes','ALPINA','MIGUEL TABARES','PEK019','26981','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   8079195,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 23 – WLC133 – EXTRA $60.000 (zona 9460 TSS, 2 planillas AP) */
  ('2026-12-29','Martes','ALPINA','GABRIEL PEREZ','WLC133','26948TSS 26983','9460 TSS','PEREIRA - DOSQUEBRADAS','ABRAHAM RIOS',1,
   1,60000,'WLC133 EXTRA $60.000',
   4763724,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
   36,NULL,'TYM'),

  /* 24 – DQA454 – sin adicional (CARTAGO 2T) */
  ('2026-12-29','Martes','ALPINA','LUIS MONTOYA','DQA454','26984','9461','CARTAGO 2T','OSCAR RESTREPO MORENO',1,
   1,0,'-',
   7460694,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   48,NULL,'TYM'),

  /* 25 – EQY944 – EXTRA $60.000 (MARSELLA) */
  ('2026-12-29','Martes','ALPINA','GOBER CRISTANCHO','EQY944','26990 21835','7004 F','MARSELLA','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,60000,'EQY944 EXTRA $60.000',
   11712091,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MARSELLA' LIMIT 1) + 60000,
   46,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 26 – MAT480 – VALOR DE FLETE $600.000 ENTREGA 4 CLIENTES DE CARTAGO Y NEGO (zona 9450, CARTAGO 2T, 2 planillas AP) */
  ('2026-12-29','Martes','ALPINA','ELKIN AGUIRRE','MAT480','26822 26956','9450','CARTAGO 2T','YESID PATIÑO',1,
   1,0,'VALOR DE FLETE $600.000 ENTREGA 4 CLIENTES DE CARTAGO Y NEGO',
   10612983,
   600000,
   4,NULL,'TYM'),

  /* 27 – WTN748 – sin adicional (CARTAGO 2T) */
  ('2026-12-29','Martes','ALPINA','DIEGO RATIVA','WTN748','26991','7005 F','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'-',
   7235074,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   33,NULL,'TYM'),

  /* 28 – ERK303 – sin adicional (APIA, 2 auxiliares) */
  ('2026-12-29','Martes','ALPINA','JORGE ALARCON','ERK303','26971 21834','7006 F','APIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   11859586,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='APIA' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 29 – TNH494 – EXTRA $60.000 (VITERBO, 2 planillas AP + FEP) */
  ('2026-12-29','Martes','ALPINA','ADALBERTO MEJIA','TNH494','26957 26972 21836','7007 9451 F','VITERBO','LUIS CARLOS CADAVID RESTREPO',1,
   1,60000,'TNH494 EXTRA $60.000',
   16924743,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='VITERBO' LIMIT 1) + 60000,
   64,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 30 – SQB119 – FLEISCHMANN – ADICIONAL AL FLETE $150.000 ENTREGA MERCASA ALPINA Y POSTOBON */
  ('2026-12-29','Martes','FLEISCHMANN','CARLOS CASTAÑO','SQB119','26973 21839','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','DIEGO FRANCO',1,
   1,150000,'ADICIONAL AL FLETE $150.000 ENTREGA MERCASA ALPINA Y POSTOBON',
   9139255,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1), 9139255) + 150000,
   38,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-29'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
