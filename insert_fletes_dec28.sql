/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: LUNES 28 DICIEMBRE 2026
   Generado: 2026-12-28
   Notas:
     - TJX795  VALOR DE FLETE $800.000 INCLUYE DESCARGUE (zona 7001, MANIZALES VILLAMARIA, fac adicionales AP844780 AP844782)
     - SMH182  VALOR DE FLETE $900.000 ENTREGA EN MERCAMOS LA19, INCLUYE DESCARGUE (zona 9550, ARMENIA)
     - SYU652  ADICIONAL AL FLETE $200.000 DOBLE RUTA PENDIENTE (zona 9552 F, solo planilla AP)
     - WFR160  ADICIONAL AL FLETE $420.000 ENTREGA DE NEGO Y EXTRA (zona 9553 PARQUE F, fac adicionales AP844781)
     - EYX091  sin adicional (zona 9554 F)
     - TRK507  ADICIONAL AL FLETE $200.000 DOBLE RUTA (zona 9555 9556 F, 2 auxiliares, 2 planillas AP + 2 FEP)
     - WEP384  ADICIONAL AL FLETE $400.000 ENTREGA DE TSS-EXTRA Y BONAFONT (zona 9557 F, RIOSUCIO, solo planilla AP)
     - WGZ876  sin adicional (zona 9558 F, AGUADAS PACORA, 2 planillas AP)
     - TJR835  VALOR DE FLETE $400.000 (zona 9559 F, PALESTINA ARAUCA, 2 auxiliares)
     - WFV015  ADICIONAL AL FLETE $150.000 EXTRA Y SOBRECARGO (zona 9560, SUPIA RIOSUCIO, solo planilla AP)
     - TRL186  ADICIONAL AL FLETE $300.000 DOBLE RUTA (zona 9601 9602 F, ARMENIA, 2 auxiliares, fac adicionales AP849575)
     - JVM223  sin adicional (zona 9603 7008 F, ARMENIA, planilla AP + planilla FEP TSS)
     - SXF257  ADICIONAL AL FLETE $150.000 SOBRECARGO LECHE (zona 9604 F, QUIMBAYA, 2 auxiliares, fac adicionales AP849576 AP849577)
     - WLS478  sin adicional (zona 9605 F, CORDOBA PIJAO BVISTA)
     - WHM896  EXTRA $60.000 (zona 9606 9600 F, SALENTO, 2 planillas AP + FEP)
     - SMO183  sin adicional (zona 9453)
     - VZD334  sin adicional (zona 9454 F)
     - TMZ674  ADICIONAL AL FLETE $200.000 DOBLE RUTA (zona 9455 TSS, 2 auxiliares: JHON FREDY + SAMUEL ARIAS)
     - SPQ814  sin adicional (zona 9456 F, SANTA ROSA)
     - WHN317  sin adicional (zona 9457 F)
     - PEK019  sin adicional (zona 9458)
     - TTL256  sin adicional (zona 9459)
     - WLC133  sin adicional (zona 9460, 2 auxiliares: MARLON MURILLO + ABRAHAM RIOS)
     - EQY944  sin adicional (zona 9461, CARTAGO 2T)
     - TJQ840  VALOR DE FLETE $300.000 (zona 7004 F, 2 auxiliares: BRAHIAN VALENCIA + JOHN UTIMA) — vehículo nuevo
     - WTN748  sin adicional (zona 7005 F, ANSERMA NUEVO 2T)
     - ERK303  sin adicional (zona 7006 F, BALBOA LA CELIA)
     - TNH494  sin adicional (zona 7007 9451, ANSERMA, 2 auxiliares: LUIS CADAVID + ELKIN GARCIA, 2 planillas AP)
     - SQB119  FLEISCHMANN (1 planilla AP: P5545 + 2 planillas FEP, PEREIRA - DOSQUEBRADAS)
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-28'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 28‑Dic‑2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES

  /* ── ZONA MANIZALES / VILLAMARIA ─────────────────────────────── */

  /* 01 – TJX795 – VALOR DE FLETE $800.000 INCLUYE DESCARGUE */
  ('2026-12-28','Lunes','ALPINA','ANDRES QUINTERO','TJX795',NULL,'7001','MANIZALES VILLAMARIA','NO APLICA',0,
   0,0,'VALOR DE FLETE $800.000 INCLUYE DESCARGUE',
   18864000,
   800000,
   2,'AP844780 AP844782','TYM'),

  /* 02 – SMH182 – VALOR DE FLETE $900.000 ENTREGA EN MERCAMOS LA19, INCLUYE DESCARGUE */
  ('2026-12-28','Lunes','ALPINA','ANDRES QUINTERO','SMH182','26828','9550','ARMENIA','NO APLICA',0,
   0,0,'VALOR DE FLETE $900.000 ENTREGA EN MERCAMOS LA19, INCLUYE DESCARGUE',
   18205350,
   900000,
   1,NULL,'TYM'),

  /* 03 – SYU652 – ADICIONAL AL FLETE $200.000 DOBLE RUTA PENDIENTE */
  ('2026-12-28','Lunes','ALPINA','JOHAN ECHEVERRY','SYU652','26929','9552 F','MANIZALES VILLAMARIA','CESAR CASTILLO LONDOÑO',1,
   1,200000,'ADICIONAL AL FLETE $200.000 DOBLE RUTA PENDIENTE',
   4918220,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 200000,
   29,NULL,'TYM'),

  /* 04 – WFR160 – ADICIONAL AL FLETE $420.000 ENTREGA DE NEGO Y EXTRA */
  ('2026-12-28','Lunes','ALPINA','LEANDRO LOPEZ','WFR160','26930 21805 21806','9553 PARQUE F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,420000,'ADICIONAL AL FLETE $420.000 ENTREGA DE NEGO Y EXTRA',
   11683045,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 420000,
   38,'AP844781','TYM'),

  /* 05 – EYX091 – sin adicional */
  ('2026-12-28','Lunes','ALPINA','CAMILO COCOMA','EYX091','26931 21807','9554 F','MANIZALES VILLAMARIA','JHONNY LOPEZ',1,
   1,0,'-',
   6925909,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   48,NULL,'TYM'),

  /* 06 – TRK507 – ADICIONAL AL FLETE $200.000 DOBLE RUTA (2 auxiliares, 2 planillas AP + 2 FEP) */
  ('2026-12-28','Lunes','ALPINA','MIGUEL GONZALES','TRK507','26932 26933 21804 21808','9555 9556 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN, MILTON GILMER OSORIO CALLE',2,
   2,200000,'ADICIONAL AL FLETE $200.000 DOBLE RUTA',
   12491777,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 200000,
   71,NULL,'TYM'),

  /* 07 – WEP384 – ADICIONAL AL FLETE $400.000 ENTREGA DE TSS-EXTRA Y BONAFONT (RIOSUCIO) */
  ('2026-12-28','Lunes','ALPINA','YOFER LOPEZ','WEP384','26934','9557 F','RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ',1,
   1,400000,'ADICIONAL AL FLETE $400.000 ENTREGA DE TSS-EXTRA Y BONAFONT',
   10550862,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO' LIMIT 1) + 400000,
   27,NULL,'TYM'),

  /* 08 – WGZ876 – sin adicional (AGUADAS PACORA, 2 planillas AP) */
  ('2026-12-28','Lunes','ALPINA','RICARDO PINEDA','WGZ876','26935 26914 21810','9558 F','AGUADAS PACORA','JOHN EDWAR ZAPATA ACEVEDO',1,
   1,0,'-',
   18638618,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='AGUADAS PACORA' LIMIT 1) + 0,
   70,NULL,'TYM'),

  /* 09 – TJR835 – VALOR DE FLETE $400.000 (PALESTINA ARAUCA, 2 auxiliares) */
  ('2026-12-28','Lunes','ALPINA','JORGE RIVILLAS','TJR835','26936 21809','9559 F','PALESTINA ARAUCA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'VALOR DE FLETE $400.000',
   13032989,
   400000,
   42,NULL,'TYM'),

  /* 10 – WFV015 – ADICIONAL AL FLETE $150.000 EXTRA Y SOBRECARGO (SUPIA RIOSUCIO) */
  ('2026-12-28','Lunes','ALPINA','YONI VALENCIA','WFV015','26927','9560','SUPIA RIOSUCIO','JEISON MARIN',1,
   1,150000,'ADICIONAL AL FLETE $150.000 EXTRA Y SOBRECARGO',
   20485635,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SUPIA RIOSUCIO' LIMIT 1) + 150000,
   8,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 11 – TRL186 – ADICIONAL AL FLETE $300.000 DOBLE RUTA (2 auxiliares, fac adicionales AP849575) */
  ('2026-12-28','Lunes','ALPINA','OSCAR RESTREPO','TRL186','26950 26951 21813','9601 9602 F','ARMENIA','YEISON DAVID RENDON SOTO, YERFREY FLOREZ',2,
   2,300000,'ADICIONAL AL FLETE $300.000 DOBLE RUTA',
   11047108,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 300000,
   78,'AP849575','TYM'),

  /* 12 – JVM223 – sin adicional (zona 9603 7008 F, planilla AP + FEP TSS) */
  ('2026-12-28','Lunes','ALPINA','WILMAR','JVM223','26872 26952 21798TSS','9603 7008 F','ARMENIA','JUAN CONTRERAS HERNANDEZ',1,
   1,0,'-',
   9452979,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   34,NULL,'TYM'),

  /* 13 – SXF257 – ADICIONAL AL FLETE $150.000 SOBRECARGO LECHE (QUIMBAYA, 2 auxiliares) */
  ('2026-12-28','Lunes','ALPINA','FABIO RUIZ','SXF257','26953','9604 F','QUIMBAYA','JOSE ALEXANDER CONSTAIN PERLAZA, MANUEL RAMIREZ',2,
   2,150000,'ADICIONAL AL FLETE $150.000 SOBRECARGO LECHE',
   14818290,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1) + 150000,
   41,'AP849576 AP849577','TYM'),

  /* 14 – WLS478 – sin adicional (CORDOBA PIJAO BVISTA) */
  ('2026-12-28','Lunes','ALPINA','HUMBERTO RINCON','WLS478','26937 21814','9605 F','CORDOBA PIJAO BVISTA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,0,'-',
   6955407,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CORDOBA PIJAO BVISTA' LIMIT 1) + 0,
   32,NULL,'TYM'),

  /* 15 – WHM896 – EXTRA $60.000 (SALENTO, 2 planillas AP + FEP) */
  ('2026-12-28','Lunes','ALPINA','ALEXANDER CUELLAR','WHM896','26926 26938 21811','9606 9600 F','SALENTO','JHON WILSON GIRALDO CARVAJAL',1,
   1,60000,'WHM896 EXTRA $60.000',
   13475230,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SALENTO' LIMIT 1) + 60000,
   31,NULL,'TYM'),

  /* ── ZONA PEREIRA / DOSQUEBRADAS ─────────────────────────────── */

  /* 16 – SMO183 – sin adicional */
  ('2026-12-28','Lunes','ALPINA','GABRIEL PEREZ','SMO183','26941','9453','PEREIRA - DOSQUEBRADAS','JUAN QUINTERO GRAJALES',1,
   1,0,'-',
   7764069,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   49,NULL,'TYM'),

  /* 17 – VZD334 – sin adicional (zona 9454 F) */
  ('2026-12-28','Lunes','ALPINA','JULIAN CUELLAR','VZD334','26942 21816','9454 F','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   7321198,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 18 – TMZ674 – ADICIONAL AL FLETE $200.000 DOBLE RUTA (zona 9455 TSS, 2 auxiliares) */
  ('2026-12-28','Lunes','ALPINA','RICARDO LOPEZ','TMZ674','26943 F5472','9455 TSS','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO, SAMUEL ARIAS',2,
   2,200000,'ADICIONAL AL FLETE $200.000 DOBLE RUTA',
   4868359,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 200000,
   22,NULL,'TYM'),

  /* 19 – SPQ814 – sin adicional (SANTA ROSA) */
  ('2026-12-28','Lunes','ALPINA','CARLOS VELASCO','SPQ814','26944 21820','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   5258058,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   40,NULL,'TYM'),

  /* 20 – WHN317 – sin adicional (zona 9457 F) */
  ('2026-12-28','Lunes','ALPINA','HUMBERTO PARRA','WHN317','26945 21819','9457 F','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   5452054,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 21 – PEK019 – sin adicional */
  ('2026-12-28','Lunes','ALPINA','MIGUEL TABARES','PEK019','26946','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   8518926,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 22 – TTL256 – sin adicional */
  ('2026-12-28','Lunes','ALPINA','ANDRES QUINTERO','TTL256','26947','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   6331268,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   42,NULL,'TYM'),

  /* 23 – WLC133 – sin adicional (zona 9460, 2 auxiliares) */
  ('2026-12-28','Lunes','ALPINA','GABRIEL PEREZ','WLC133','26948','9460','PEREIRA - DOSQUEBRADAS','MARLON MURILLO, ABRAHAM RIOS',2,
   2,0,'-',
   8915093,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   61,NULL,'TYM'),

  /* 24 – EQY944 – sin adicional (zona 9461, CARTAGO 2T) */
  ('2026-12-28','Lunes','ALPINA','GOBER CRISTANCHO','EQY944','26949','9461','CARTAGO 2T','OSCAR RESTREPO MORENO',1,
   1,0,'-',
   8288736,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   42,NULL,'TYM'),

  /* 25 – TJQ840 – VALOR DE FLETE $300.000 (zona 7004 F, 2 auxiliares) */
  ('2026-12-28','Lunes','ALPINA','JAMES','TJQ840','26954 21817','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS, JOHN UTIMA',2,
   2,0,'VALOR DE FLETE $300.000',
   9807209,
   300000,
   57,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 26 – WTN748 – sin adicional (ANSERMA NUEVO 2T) */
  ('2026-12-28','Lunes','ALPINA','DIEGO RATIVA','WTN748','26955 21818','7005 F','ANSERMA NUEVO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'-',
   6368431,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ANSERMA NUEVO 2T' LIMIT 1) + 0,
   28,NULL,'TYM'),

  /* 27 – ERK303 – sin adicional (BALBOA LA CELIA) */
  ('2026-12-28','Lunes','ALPINA','JORGE ALARCON','ERK303','26939 21815','7006 F','BALBOA LA CELIA','ROVINSON TORRES RIVERA',1,
   1,0,'-',
   7819474,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BALBOA LA CELIA' LIMIT 1) + 0,
   38,NULL,'TYM'),

  /* 28 – TNH494 – sin adicional (ANSERMA, 2 auxiliares, 2 planillas AP) */
  ('2026-12-28','Lunes','ALPINA','ADALBERTO MEJIA','TNH494','26924 26940','7007 9451','ANSERMA','LUIS CARLOS CADAVID RESTREPO, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   20842919,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ANSERMA' LIMIT 1) + 0,
   48,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 29 – SQB119 – FLEISCHMANN (1 planilla AP: P5545 + 2 planillas FEP, PEREIRA - DOSQUEBRADAS) */
  ('2026-12-28','Lunes','FLEISCHMANN','CARLOS CASTAÑO','SQB119','P5545 21821 21803','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','DIEGO FRANCO',1,
   1,0,'-',
   5268228,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1), 5268228) + 0,
   51,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-28'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
