/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MIÉRCOLES 23 DICIEMBRE 2026
   Generado: 2026-12-23
   Notas:
     - SYU652  ADICIONAL $120.000 DOBLE RUTA (zona 9552 9553 F, 2 planillas AP + 2 FEP)
     - WFR160  VALOR DE FLETE $530.000 SUPER Y TSS (zona 9553TSS FLORIDA 9550 F, fac adicionales AP843557)
     - EYX091  ADICIONAL $180.000 3 EXTRAS PENDIENTES (zona 9554 F, NEIRA)
     - WGZ876  ADICIONAL $200.000 ENTREGA DE MAYORISTA Y CROSSDOCKING (zona 9555 E7000 F, 2 planillas AP + FEP)
     - WEP384  ADICIONAL $200.000 BONAFONT (zona 9557 F, RIOSUCIO, 2 auxiliares: JUAN MANUEL DELGADO + MANUEL RAMIREZ)
     - TJR835  VALOR DE FLETE $500.000 (zona 9559 F, RDA S JOSE BELALCAZAR, 2 auxiliares: BRANDON GIL + JAIDER MARTINEZ)
     - WFV015  sin adicional (zona 9601 P/ESPEJO, fac adicionales AP844995)
     - BCS450  sin adicional (zona 9603 ANDY, fac adicionales AP844994) — vehículo nuevo
     - WLS478  sin adicional (zona 9605 F, CAICEDONIA, 2 auxiliares: CHRISTIAN CAICEDO + JOHN UTIMA)
     - VZD334  EXTRA $60.000
     - SPQ814  sin adicional (zonas 9456 7002 F, 2 planillas AP)
     - EQY944  ADICIONAL AL FLETE (monto no especificado — valor total $13.505.019)
     - WTN748  ADICIONAL $320.000 DOBLE RUTA DE CARTAGO A ANSERMA NUEVO (3 planillas AP + FEP, 2 auxiliares: ARBEY LARGO + ELKIN GARCIA)
     - ERK303  EXTRA $60.000 (zona 7006 F, APIA)
     - DQA454  VALOR DE FLETE $400.000 INCLUYE EXTRA (zona 7007 9451 F, VITERBO) — vehículo nuevo
     - SQB119  FLEISCHMANN (1 planilla AP + 2 FEP)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-23'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 23‑Dic‑2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES

  /* ── ZONA MANIZALES / VILLAMARIA ─────────────────────────────── */

  /* 01 – SYU652 – ADICIONAL $120.000 DOBLE RUTA */
  ('2026-12-23','Miercoles','ALPINA','JOHAN ECHEVERRY','SYU652','26770 26771 21752 21748','9552 9553 F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,120000,'ADICIONAL AL FLETE $120.000 DOBLE RUTA',
   10640288,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 120000,
   71,NULL,'TYM'),

  /* 02 – WFR160 – VALOR DE FLETE $530.000 SUPER Y TSS */
  ('2026-12-23','Miercoles','ALPINA','LEANDRO LOPEZ','WFR160','26729 26784 21749','9553TSS FLORIDA 9550 F','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,0,'VALOR DE FLETE $530.000 SUPER Y TSS',
   15832448,
   530000,
   31,'AP843557','TYM'),

  /* 03 – EYX091 – ADICIONAL $180.000 3 EXTRAS PENDIENTES (NEIRA) */
  ('2026-12-23','Miercoles','ALPINA','CAMILO COCOMA','EYX091','26772 21739','9554 F','NEIRA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,180000,'ADICIONAL $180.000 3 EXTRAS PENDIENTES',
   9105813,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='NEIRA' LIMIT 1) + 180000,
   52,NULL,'TYM'),

  /* 04 – WGZ876 – ADICIONAL $200.000 ENTREGA DE MAYORISTA Y CROSSDOCKING */
  ('2026-12-23','Miercoles','ALPINA','RICARDO PINEDA','WGZ876','26326 26773 21750','9555 E7000 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,200000,'ADICIONAL AL FLETE $200.000 ENTREGA DE MAYORISTA Y CROSSDOCKING',
   17419412,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 200000,
   52,NULL,'TYM'),

  /* 05 – TRK507 – sin adicional */
  ('2026-12-23','Miercoles','ALPINA','MIGUEL GONZALES','TRK507','26774 21732 21751','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   7649599,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   57,NULL,'TYM'),

  /* 06 – WEP384 – ADICIONAL $200.000 BONAFONT (RIOSUCIO, 2 auxiliares) */
  ('2026-12-23','Miercoles','ALPINA','YOFER LOPEZ','WEP384','26775 21735','9557 F','RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, MANUEL ALEJANDRO RAMIREZ OVALLE',2,
   2,200000,'ADICIONAL AL FLETE $200.000 BONAFONT',
   12839203,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO' LIMIT 1) + 200000,
   51,NULL,'TYM'),

  /* 07 – TJR835 – VALOR DE FLETE $500.000 (RDA S JOSE BELALCAZAR, 2 auxiliares) */
  ('2026-12-23','Miercoles','ALPINA','JORGE RIVILLAS','TJR835','26777 21734 21744','9559 F','RDA S JOSE BELALCAZAR','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'VALOR DE FLETE $500.000',
   12642580,
   500000,
   53,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 08 – WFV015 – sin adicional (fac adicionales AP844995) */
  ('2026-12-23','Miercoles','ALPINA','YONI VALENCIA','WFV015','26778','9601 P/ESPEJO','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,0,'-',
   8191978,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   55,'AP844995','TYM'),

  /* 09 – TRL186 – sin adicional */
  ('2026-12-23','Miercoles','ALPINA','OSCAR RESTREPO','TRL186','26796 21728 21730 21733','9602 F','ARMENIA','YERFREY FLOREZ',1,
   1,0,'-',
   11193406,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   65,NULL,'TYM'),

  /* 10 – BCS450 – sin adicional (fac adicionales AP844994) */
  ('2026-12-23','Miercoles','ALPINA','CRISTIAN ZULUAGA','BCS450','26797','9603 ANDY','ARMENIA','JUAN CONTRERAS HERNANDEZ',1,
   1,0,'-',
   6371945,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   52,'AP844994','TYM'),

  /* 11 – SXF257 – sin adicional (ALCALA ULLOA) */
  ('2026-12-23','Miercoles','ALPINA','FABIO RUIZ','SXF257','26798 21740','9604 F','ALCALA ULLOA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,0,'-',
   8343468,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ALCALA ULLOA' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 12 – WLS478 – sin adicional (CAICEDONIA, 2 auxiliares) */
  ('2026-12-23','Miercoles','ALPINA','HUMBERTO RINCON','WLS478','26779 21729 21742','9605 F','CAICEDONIA','CHRISTIAN DAVID CAICEDO MONTAÑO, JOHN UTIMA',2,
   2,0,'-',
   13902550,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAICEDONIA' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 13 – WHM896 – sin adicional (FILANDIA) */
  ('2026-12-23','Miercoles','ALPINA','ALEXANDER CUELLAR','WHM896','26765 26780','9606 9600','FILANDIA','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'-',
   11032521,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='FILANDIA' LIMIT 1) + 0,
   35,NULL,'TYM'),

  /* ── ZONA PEREIRA / DOSQUEBRADAS ─────────────────────────────── */

  /* 14 – SMO183 – sin adicional */
  ('2026-12-23','Miercoles','ALPINA','GABRIEL PEREZ','SMO183','26787','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   6641272,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 15 – VZD334 – EXTRA $60.000 */
  ('2026-12-23','Miercoles','ALPINA','JULIAN CUELLAR','VZD334','26788 21724','9454 F','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,60000,'VZD334 EXTRA $60.000',
   10627577,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
   57,NULL,'TYM'),

  /* 16 – TMZ674 – sin adicional */
  ('2026-12-23','Miercoles','ALPINA','RICARDO LOPEZ','TMZ674','26789','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   5438553,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   49,NULL,'TYM'),

  /* 17 – SPQ814 – sin adicional (SANTA ROSA, zonas 9456 7002 F) */
  ('2026-12-23','Miercoles','ALPINA','CARLOS VELASCO','SPQ814','26790 26767 21745','9456 7002 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   7368710,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 18 – WHN317 – sin adicional */
  ('2026-12-23','Miercoles','ALPINA','HUMBERTO PARRA','WHN317','26791 21731','9457 F','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   7023901,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 19 – PEK019 – sin adicional */
  ('2026-12-23','Miercoles','ALPINA','MIGUEL TABARES','PEK019','26792','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   6848117,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 20 – TTL256 – sin adicional */
  ('2026-12-23','Miercoles','ALPINA','ANDRES QUINTERO','TTL256','26793','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   7795573,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 21 – WLC133 – sin adicional (zona 9460TSS, 2 auxiliares) */
  ('2026-12-23','Miercoles','ALPINA','GABRIEL PEREZ','WLC133','26750','9460TSS','PEREIRA - DOSQUEBRADAS','MARLON MURILLO, ABRAHAM RIOS',2,
   2,0,'-',
   9886574,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   77,NULL,'TYM'),

  /* 22 – SPU120 – sin adicional (CARTAGO 2T, zona 9461 PETRO, fac adicionales AP842427) */
  ('2026-12-23','Miercoles','ALPINA','OSWALDO IBARRA','SPU120','26795','9461 PETRO','CARTAGO 2T','OSCAR RESTREPO MORENO',1,
   1,0,'-',
   8171089,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   47,'AP842427','TYM'),

  /* 23 – EQY944 – ADICIONAL AL FLETE (monto implícito en valor total) */
  ('2026-12-23','Miercoles','ALPINA','GOBER CRISTANCHO','EQY944','26799 21725','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS, SANTIAGO HENAO MORALES',2,
   2,355971,'ADICIONAL AL FLETE',
   13505019,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 355971,
   48,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 24 – WTN748 – ADICIONAL $320.000 DOBLE RUTA DE CARTAGO A ANSERMA NUEVO (2 auxiliares) */
  ('2026-12-23','Miercoles','ALPINA','DIEGO RATIVA','WTN748','26758 26781 26800 21708','7005 F','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO, ELKIN GARCIA OCAMPO',2,
   2,320000,'ADICIONAL AL FLETE $320.000 DOBLE RUTA DE CARTAGO A ANSERMA NUEVO',
   11736815,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 320000,
   68,NULL,'TYM'),

  /* 25 – ERK303 – EXTRA $60.000 (APIA) */
  ('2026-12-23','Miercoles','ALPINA','JORGE ALARCON','ERK303','26782 21723 21727','7006 F','APIA','ROVINSON TORRES RIVERA',1,
   1,60000,'ERK303 EXTRA $60.000',
   11686182,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='APIA' LIMIT 1) + 60000,
   47,NULL,'TYM'),

  /* 26 – DQA454 – VALOR DE FLETE $400.000 INCLUYE EXTRA (VITERBO, 2 auxiliares) */
  ('2026-12-23','Miercoles','ALPINA','LUIS MONTOYA','DQA454','26783 26763 21743','7007 9451 F','VITERBO','LUIS CARLOS CADAVID RESTREPO',1,
   1,0,'VALOR DE FLETE $400.000 INCLUYE EXTRA',
   14944182,
   400000,
   66,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 27 – SQB119 – FLEISCHMANN (1 planilla AP + 2 FEP, PEREIRA) */
  ('2026-12-23','Miercoles','FLEISCHMANN','CARLOS CASTAÑO','SQB119','26749 21747 21726','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   5592116,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1), 5592116) + 0,
   43,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-23'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
