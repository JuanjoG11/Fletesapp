/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: LUNES 14 DICIEMBRE 2026
   Generado: 2026-12-14
   Notas:
     - WFV015  EXTRA $60.000
     - EQN953  VALOR DE FLETE $600.000 ENTREGA DE SUPER EXTRARUTA Y ABONO
     - SXF257  ADICIONAL $150.000 ENTREGA DE SUPER EN ARMENIA
     - ERK303  ADICIONAL $50.000 POR VUELTA ACCIDENTE VIA LA VIRGINIA
     - JVM223  ADICIONAL $50.000 POR VUELTA ACCIDENTE VIA LA VIRGINIA
     - TJR835  sin FEP, fac adicionales AP832199
     - LJS051  fac adicionales AP833556, 2 auxiliares
     - TRK507  fac adicionales AP832200 (duplicado en planilla — se registra tal cual)
     - WLC133  auxiliar principal: MARLON MURILLO (sin segundo auxiliar)
     - SQB119  FLEISCHMANN SANTA ROSA / DOSQUEBRADAS (dos planillas FEP)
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
WHERE fecha = '2026-12-14'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 14‑Dic‑2026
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
  ('2026-12-14','Lunes','ALPINA','JOHAN ECHEVERRY','SYU652','26463 21585 FEP1202370','9552 F','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,0,'-',
   11034322,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* 02 – WFR160 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','LEANDRO LOPEZ','WFR160','26464 21590 21586','9553 F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,0,'-',
   9522192,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 03 – EYX091 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','CAMILO COCOMA','EYX091','26465 21587','9554','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,0,'-',
   5380739,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 04 – TUL630 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','JUAN DAVID PINEDA','TUL630','26466 21576 21591 21588 FEP1202379','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   7124811,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   57,NULL,'TYM'),

  /* 05 – TRK507 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','MIGUEL GONZALES','TRK507','26467 21589 AP832200','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   6788550,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   31,NULL,'TYM'),

  /* 06 – WEP384 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','YOFER LOPEZ','WEP384','26459 26468 21564','9557 9559 F','IRRA LA FELISA VER RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, MANUEL ALEJANDRO RAMIREZ OVALLE',2,
   2,0,'-',
   9635946,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='IRRA LA FELISA VER RIOSUCIO' LIMIT 1) + 0,
   29,NULL,'TYM'),

  /* 07 – TRL186 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','OSCAR RESTREPO','TRL186','26437 21561','9558 F','ARANZAZU FILADELFIA','JOHN EDWAR ZAPATA ACEVEDO',1,
   1,0,'-',
   7852293,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARANZAZU FILADELFIA' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 08 – TJR835 – sin adicional (fac adicionales AP832199) */
  ('2026-12-14','Lunes','ALPINA','JORGE RIVILLAS','TJR835','26469 AP832199','9559','CHINCHINA','BRANDON STEVEN GIL BAEZ, JUAN RICO',2,
   2,0,'-',
   6495212,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1) + 0,
   80,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 09 – WFV015 – EXTRA $60.000 */
  ('2026-12-14','Lunes','ALPINA','YONNI VALENCIA','WFV015','26485 26462 21583','9601 9600 F','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,60000,'WFV015 EXTRA $60.000',
   8154039,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 60000,
   63,NULL,'TYM'),

  /* 10 – EQN953 – VALOR DE FLETE $600.000 */
  ('2026-12-14','Lunes','ALPINA','ORLANDO VASQUEZ','EQN953','26486 21578','9602 F','ARMENIA','YERFREY FLOREZ, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'VALOR DE FLETE $600.000 ENTREGA DE SUPER EXTRARUTA Y ABONO',
   11861931,
   600000,
   59,NULL,'TYM'),

  /* 11 – LJS051 – sin adicional (fac adicionales AP833556, 2 auxiliares) */
  ('2026-12-14','Lunes','ALPINA','ANDRES GOMEZ','LJS051','26487 AP833556','9603 HOREB','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ, JOHN UTIMA',2,
   2,0,'-',
   9943863,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 12 – SXF257 – ADICIONAL $150.000 ENTREGA DE SUPER EN ARMENIA */
  ('2026-12-14','Lunes','ALPINA','FABIO RUIZ','SXF257','26429 26488 21582','9604 7008 F','QUIMBAYA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,150000,'ADICIONAL AL FLETE $150.000 ENTREGA DE SUPER EN ARMENIA',
   8153210,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1) + 150000,
   48,NULL,'TYM'),

  /* 13 – WLS478 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','HUMBERTO RINCON','WLS478','26470','9605','GENOVA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,0,'-',
   5474058,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GENOVA' LIMIT 1) + 0,
   30,NULL,'TYM'),

  /* 14 – WHM896 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','ALEXANDER CUELLAR','WHM896','26471','9606','CAIMO BARCELONA','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'-',
   7187846,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAIMO BARCELONA' LIMIT 1) + 0,
   48,NULL,'TYM'),

  /* ── ZONA PEREIRA / EJE CAFETERO ─────────────────────────────── */

  /* 15 – SMO183 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','GABRIEL PEREZ','SMO183','26476','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   6860056,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 16 – VZD334 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','JULIAN CUELLAR','VZD334','26477','9454','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   7771296,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 17 – TMZ674 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','RICARDO LOPEZ','TMZ674','26478','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   6310036,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 18 – SPQ814 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','CARLOS VELASCO','SPQ814','26479','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   5554452,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   57,NULL,'TYM'),

  /* 19 – WHN317 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','HUMBERTO PARRA','WHN317','26480','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   5798231,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 20 – PEK019 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','MIGUEL TABARES','PEK019','26481','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   5913010,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 21 – LUM993 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','ANDRES','LUM993','26482','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   7447390,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 22 – WLC133 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','GABRIEL PEREZ','WLC133','26483','9460','PEREIRA - DOSQUEBRADAS','MARLON MURILLO',1,
   1,0,'-',
   6687242,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 23 – TNH494 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','ADALBERTO MEJIA','TNH494','26484 21580','9461 F','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
   1,0,'-',
   4738438,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 24 – EQY944 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','GOBER CRISTANCHO','EQY944','26489','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,0,'-',
   10262465,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   60,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 25 – WTN748 – sin adicional */
  ('2026-12-14','Lunes','ALPINA','DIEGO RATIVA','WTN748','26490','7005','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'-',
   5811276,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   31,NULL,'TYM'),

  /* 26 – ERK303 – ADICIONAL $50.000 ACCIDENTE VIA LA VIRGINIA */
  ('2026-12-14','Lunes','ALPINA','JORGE ALARCON','ERK303','26472 21579 AP833476','7006 F','SANTA CECILIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
   2,50000,'ADICIONAL $50.000 POR VUELTA DEBIDO A UN ACCIDENTE EN LA VIA DE LA VIRGINIA',
   14123948,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA CECILIA' LIMIT 1) + 50000,
   42,NULL,'TYM'),

  /* 27 – JVM223 – ADICIONAL $50.000 ACCIDENTE VIA LA VIRGINIA */
  ('2026-12-14','Lunes','ALPINA','WILMAR CARDONA','JVM223','26473 21581','7007 F','GUATICA ANSERMA','LUIS CARLOS CADAVID RESTREPO, ABRAHAM RIOS',2,
   2,50000,'ADICIONAL $50.000 POR VUELTA DEBIDO A UN ACCIDENTE EN LA VIA DE LA VIRGINIA',
   10848824,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GUATICA ANSERMA' LIMIT 1) + 50000,
   51,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 28 – SQB119 – sin adicional */
  ('2026-12-14','Lunes','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21584 21570','FLEISCHMANN','SANTA ROSA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   5268681,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1), 5268681) + 0,
   52,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-14'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
