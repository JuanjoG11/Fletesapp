/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: SÁBADO 26 DICIEMBRE 2026
   Generado: 2026-12-26
   Notas:
     - SYU652  sin adicional (fac adicionales AP845009, FEP1203481-486-490 FEP1203489)
     - WFR160  sin adicional (2 planillas AP, 2 planillas FEP)
     - EYX091  EXTRA $60.000 (fac adicionales AP845008)
     - SPU120  sin adicional (fac adicionales FEP1203475 FEP1203480)
     - TRK507  sin adicional (1 planilla FEP)
     - WEP384  EXTRA $60.000 (QUINCHIA)
     - WGZ876  sin adicional (2 planillas AP)
     - TJR835  sin adicional (2 auxiliares: BRANDON GIL + JAIDER MARTINEZ, 2 planillas FEP)
     - TJX795  VALOR DE FLETE $800.000 (zona 7009, ARMENIA, solo planilla AP)
     - JVM223  sin adicional (3 planillas AP, 1 FEP, 2 auxiliares: YEISON RENDON + MANUEL RAMIREZ)
     - TRL186  VALOR DE FLETE $450.000 (zona 9602 7009, 2 planillas AP)
     - EQN953  sin adicional (zona 9603 7010, 2 planillas AP)
     - SXF257  sin adicional (fac adicionales 21779, 2 planillas AP + 1 FEP)
     - WLS478  sin adicional (zona 9605, GENOVA)
     - WHM896  ADICIONAL AL FLETE $100.000 ENTREGA EN LA TEBAIDA (zona 9606 TSS, 2 planillas AP)
     - WEF511  EXTRA $60.000 (zona TSS9460 POSTOBON, planilla TSS)
     - WFV015  sin adicional (zona 9453)
     - VZD334  sin adicional (zona 9454)
     - TMZ674  sin adicional (zona 9455)
     - SMO183  sin adicional (zona 9456, SANTA ROSA)
     - WHN317  sin adicional (zona 9457)
     - PEK019  sin adicional (zona 9458)
     - TTL256  sin adicional (zona 9459)
     - WLC133  sin adicional (zona 9460, 2 auxiliares: MARLON MURILLO + ABRAHAM RIOS)
     - SPQ814  EXTRA $60.000 (zona 9460TSS)
     - BCS450  sin adicional (zona 9461, CARTAGO 2T)
     - EQY944  sin adicional (zona 7004, 2 auxiliares: BRAHIAN VALENCIA + JOHN UTIMA)
     - WTN748  VALOR DE FLETE $480.000 (zona 7005 F, EL AGUILA VILLA NUEVA)
     - ERK303  EXTRA $60.000 (zona 7006 F, SANTA CECILIA, 2 auxiliares: ROVINSON TORRES + ELKIN GARCIA)
     - TNH494  sin adicional (zona 7007 F, GUATICA ANSERMA, 2 auxiliares: LUIS CADAVID + SAMUEL ARIAS, 2 planillas FEP)
     - SQB119  FLEISCHMANN — ADICIONAL AL FLETE $150.000 PENDIENTE POR ENTREGA DE TSS Y MAYORISTA
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-26'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 26‑Dic‑2026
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
  ('2026-12-26','Sabado','ALPINA','JOHAN ECHEVERRY','SYU652','26857 21772 21776','9552 UNOAC F','MANIZALES VILLAMARIA','CESAR CASTILLO LONDOÑO',1,
   1,0,'-',
   9160953,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   40,'AP845009 FEP1203481-486-490 FEP1203489','TYM'),

  /* 02 – WFR160 – sin adicional */
  ('2026-12-26','Sabado','ALPINA','LEANDRO LOPEZ','WFR160','26766 26858 21772 21776','9553 7001 F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,0,'-',
   10151092,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 03 – EYX091 – EXTRA $60.000 */
  ('2026-12-26','Sabado','ALPINA','CAMILO COCOMA','EYX091','26859 21773','9554 MERCAPLAZA F','MANIZALES VILLAMARIA','JHONNY LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   7438338,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
   42,'AP845008','TYM'),

  /* 04 – SPU120 – sin adicional */
  ('2026-12-26','Sabado','ALPINA','OSWALDO IBARRA','SPU120','26860 21777','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   7684214,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   47,'FEP1203475 FEP1203480','TYM'),

  /* 05 – TRK507 – sin adicional */
  ('2026-12-26','Sabado','ALPINA','MIGUEL GONZALES','TRK507','26861 21775','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   8540486,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   42,NULL,'TYM'),

  /* 06 – WEP384 – EXTRA $60.000 (QUINCHIA) */
  ('2026-12-26','Sabado','ALPINA','YOFER LOPEZ','WEP384','26862 21760','9557 F','QUINCHIA','JUAN MANUEL DELGADO NARVAEZ',1,
   1,60000,'WEP384 EXTRA $60.000',
   13633093,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUINCHIA' LIMIT 1) + 60000,
   35,NULL,'TYM'),

  /* 07 – WGZ876 – sin adicional (PACORA SALAMINA) */
  ('2026-12-26','Sabado','ALPINA','RICARDO PINEDA','WGZ876','26816 26776 21736','9558 F','PACORA SALAMINA','JOHN EDWAR ZAPATA ACEVEDO',1,
   1,0,'-',
   11443841,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PACORA SALAMINA' LIMIT 1) + 0,
   73,NULL,'TYM'),

  /* 08 – TJR835 – sin adicional (CHINCHINA, 2 auxiliares) */
  ('2026-12-26','Sabado','ALPINA','JORGE RIVILLAS','TJR835','26864 21783 21768TSS','9559 F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'-',
   5862085,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1) + 0,
   68,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 09 – TJX795 – VALOR DE FLETE $800.000 (ARMENIA) */
  ('2026-12-26','Sabado','ALPINA','ANDRES QUINTERO','TJX795','26827','7009','ARMENIA','NO APLICA',0,
   0,0,'VALOR DE FLETE $800.000',
   20958540,
   800000,
   1,NULL,'TYM'),

  /* 10 – JVM223 – sin adicional (2 auxiliares) */
  ('2026-12-26','Sabado','ALPINA','WILMAR','JVM223','26823 26855 26884 21780','9601 9600 F','ARMENIA','YEISON DAVID RENDON SOTO, MANUEL RAMIREZ',2,
   2,0,'-',
   11167167,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   49,NULL,'TYM'),

  /* 11 – TRL186 – VALOR DE FLETE $450.000 (ARMENIA) */
  ('2026-12-26','Sabado','ALPINA','OSCAR RESTREPO','TRL186','26873 26885','9602 7009','ARMENIA','YERFREY FLOREZ, YESID PATIÑO',2,
   2,0,'VALOR DE FLETE $450.000',
   11079009,
   450000,
   53,NULL,'TYM'),

  /* 12 – EQN953 – sin adicional (ARMENIA) */
  ('2026-12-26','Sabado','ALPINA','ORLANDO VASQUEZ','EQN953','26856 26886','9603 7010','ARMENIA','JUAN CONTRERAS HERNANDEZ',1,
   1,0,'-',
   7011953,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 13 – SXF257 – sin adicional (QUIMBAYA) */
  ('2026-12-26','Sabado','ALPINA','FABIO RUIZ','SXF257','26831 26887 21779','9604 7010 F','QUIMBAYA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,0,'-',
   7004711,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 14 – WLS478 – sin adicional (GENOVA) */
  ('2026-12-26','Sabado','ALPINA','HUMBERTO RINCON','WLS478','26865','9605','GENOVA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,0,'-',
   4582633,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GENOVA' LIMIT 1) + 0,
   26,NULL,'TYM'),

  /* 15 – WHM896 – ADICIONAL AL FLETE $100.000 ENTREGA EN LA TEBAIDA */
  ('2026-12-26','Sabado','ALPINA','ALEXANDER CUELLAR','WHM896','26818TSS 26866','9606 TSS','CAIMO BARCELONA','JHON WILSON GIRALDO CARVAJAL',1,
   1,100000,'ADICIONAL AL FLETE $100.000 ENTREGA EN LA TEBAIDA',
   6884665,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CAIMO BARCELONA' LIMIT 1) + 100000,
   41,NULL,'TYM'),

  /* ── ZONA PEREIRA / DOSQUEBRADAS ─────────────────────────────── */

  /* 16 – WEF511 – EXTRA $60.000 (TSS POSTOBON) */
  ('2026-12-26','Sabado','ALPINA','RICHARD','WEF511','TSS5502/5503/5505 26840TSS','TSS9460 POSTOBON','PEREIRA - DOSQUEBRADAS','NO APLICA',0,
   0,60000,'WEF511 EXTRA $60.000',
   2197639,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
   22,NULL,'TYM'),

  /* 17 – WFV015 – sin adicional */
  ('2026-12-26','Sabado','ALPINA','YONI VALENCIA','WFV015','26875','9453','PEREIRA - DOSQUEBRADAS','JUAN QUINTERO GRAJALES',1,
   1,0,'-',
   6541322,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   38,NULL,'TYM'),

  /* 18 – VZD334 – sin adicional */
  ('2026-12-26','Sabado','ALPINA','JULIAN CUELLAR','VZD334','26876','9454','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   5117599,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   31,NULL,'TYM'),

  /* 19 – TMZ674 – sin adicional */
  ('2026-12-26','Sabado','ALPINA','RICARDO LOPEZ','TMZ674','26877','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   5852978,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   39,NULL,'TYM'),

  /* 20 – SMO183 – sin adicional (SANTA ROSA) */
  ('2026-12-26','Sabado','ALPINA','GABRIEL PEREZ','SMO183','26878','9456','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   6035921,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 21 – WHN317 – sin adicional */
  ('2026-12-26','Sabado','ALPINA','HUMBERTO PARRA','WHN317','26879','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   7834715,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 22 – PEK019 – sin adicional */
  ('2026-12-26','Sabado','ALPINA','MIGUEL TABARES','PEK019','26880','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   5249708,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   40,NULL,'TYM'),

  /* 23 – TTL256 – sin adicional */
  ('2026-12-26','Sabado','ALPINA','ANDRES QUINTERO','TTL256','26881','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   6354006,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 24 – WLC133 – sin adicional (zona 9460, 2 auxiliares) */
  ('2026-12-26','Sabado','ALPINA','GABRIEL PEREZ','WLC133','26882','9460','PEREIRA - DOSQUEBRADAS','MARLON MURILLO, ABRAHAM RIOS',2,
   2,0,'-',
   6976076,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 25 – SPQ814 – EXTRA $60.000 (zona 9460TSS) */
  ('2026-12-26','Sabado','ALPINA','CARLOS VELASCO','SPQ814','26794','9460TSS','PEREIRA - DOSQUEBRADAS','JEISON MARIN',1,
   1,60000,'SPQ814 EXTRA $60.000',
   6704904,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
   45,NULL,'TYM'),

  /* 26 – BCS450 – sin adicional (CARTAGO 2T) */
  ('2026-12-26','Sabado','ALPINA','CRISTIAN ZULUAGA','BCS450','26883','9461','CARTAGO 2T','OSCAR RESTREPO MORENO',1,
   1,0,'-',
   5665826,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   42,NULL,'TYM'),

  /* 27 – EQY944 – sin adicional (zona 7004, 2 auxiliares) */
  ('2026-12-26','Sabado','ALPINA','GOBER CRISTANCHO','EQY944','26869','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS, JOHN UTIMA',2,
   2,0,'-',
   7756775,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 28 – WTN748 – VALOR DE FLETE $480.000 (EL AGUILA VILLA NUEVA) */
  ('2026-12-26','Sabado','ALPINA','DIEGO RATIVA','WTN748','26870','7005 F','EL AGUILA VILLA NUEVA','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'VALOR DE FLETE $480.000',
   7642182,
   480000,
   20,NULL,'TYM'),

  /* 29 – ERK303 – EXTRA $60.000 (SANTA CECILIA, 2 auxiliares) */
  ('2026-12-26','Sabado','ALPINA','JORGE ALARCON','ERK303','26867 21781','7006 F','SANTA CECILIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
   2,60000,'ERK303 EXTRA $60.000',
   10699127,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA CECILIA' LIMIT 1) + 60000,
   34,NULL,'TYM'),

  /* 30 – TNH494 – sin adicional (GUATICA ANSERMA, 2 auxiliares) */
  ('2026-12-26','Sabado','ALPINA','ADALBERTO MEJIA','TNH494','26868 21782','7007 F','GUATICA ANSERMA','LUIS CARLOS CADAVID RESTREPO, SAMUEL ARIAS',2,
   2,0,'-',
   11870473,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='GUATICA ANSERMA' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 31 – SQB119 – FLEISCHMANN – ADICIONAL $150.000 PENDIENTE POR ENTREGA DE TSS Y MAYORISTA */
  ('2026-12-26','Sabado','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21784','FLEISCHMANN','SANTA ROSA - DOSQUEBRADAS','DIEGO FRANCO',1,
   1,150000,'ADICIONAL AL FLETE $150.000 PENDIENTE POR ENTREGA DE TSS Y MAYORISTA',
   5075258,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='SANTA ROSA - DOSQUEBRADAS' LIMIT 1), 5075258) + 150000,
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
WHERE fecha = '2026-12-26'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
