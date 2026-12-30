/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: MIÉRCOLES 30 DICIEMBRE 2026
   Generado: 2026-12-30
   Notas:
     - SYU652  sin adicional (zona 9552 UNOAC F, fac adicionales AP850620 FEP1203853-855-856)
     - WFR160  ADICIONAL $120.000 ENTREGA SUPERMERCADOS (zona 9553 7001 F, 2 planillas AP + FEP)
     - EYX091  EXTRA $60.000 (zona 9554 MANA 7000 F, 2 planillas AP + 2 FEP, fac adicionales AP850619)
     - SPU120  sin adicional (zona 9555 F TSS, 2 planillas FEP: 21845 21826TSS)
     - TRK507  sin adicional (zona 9556 F, fac adicionales FEP1203851, 2 planillas FEP)
     - WEP384  ADICIONAL AL FLETE $350.000 ENTREGA MARMATO Y RIOSUCIO (zona 9557 F, MARMATO, 2 auxiliares)
     - WGZ876  sin adicional (zona 9558 F, PACORA SALAMINA, 2 planillas FEP)
     - TJR835  sin adicional (zona 9559 GAMERO F, CHINCHINA, 2 auxiliares, fac adicionales AP848534 FEP1203969)
     - WFV015  EXTRA $60.000 (zona 9601, ARMENIA, solo planilla AP)
     - TRL186  sin adicional (zona 9602 7009, ARMENIA, 2 planillas AP)
     - JVM223  ADICIONAL AL FLETE $300.000 ENTREGA SUPERMERCADOS (zona 9603 7008 F, CALARCA, 2 auxiliares, 3 planillas AP + FEP)
     - SXF257  sin adicional (zona 9604 7010 F, MONTENEGRO PTAPAO, 2 planillas AP + FEP, fac adicionales AP849574)
     - WLS478  sin adicional (zona 9605, TEBAIDA, solo planilla AP)
     - WHM896  sin adicional (zona 9606 9600 F, CIRCASIA, 2 planillas AP + FEP)
     - SMO183  sin adicional (zona 9453)
     - VZD334  sin adicional (zona 9454)
     - TMZ674  sin adicional (zona 9455)
     - SPQ814  sin adicional (zona 9456 7002, SANTA ROSA, 2 planillas AP)
     - WHN317  sin adicional (zona 9457)
     - PEK019  sin adicional (zona 9458)
     - TTL256  sin adicional (zona 9459TSS, solo planilla AP)
     - EQN953  sin adicional (zona 9459, 2 auxiliares: JEISON MARIN + BRAHIAN VALENCIA)
     - WLC133  sin adicional (zona 9460, 2 auxiliares: ABRAHAM RIOS + EDWIN GOMEZ)
     - EQY944  sin adicional (zona 9461, CARTAGO 2T)
     - WTN748  sin adicional (zona 7005 MERCAMOS F, CARTAGO 2T, fac adicionales AP850809)
     - ERK303  sin adicional (zona 7006 SUPER F, LA VIRGINIA, 2 auxiliares, fac adicionales AP850808-810-811)
     - TNH494  sin adicional (zona 7007 9451 F, MISTRATO, 2 auxiliares, 2 planillas AP + FEP)
     - SQB119  FLEISCHMANN (solo FEP, ARMENIA, fac adicionales FEP1203966)
     - TRF860  FLEISCHMANN ALBERTO (CARTAGO 2T, 1 planilla AP: F5562 + 2 planillas FEP)
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-30'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 30‑Dic‑2026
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
  ('2026-12-30','Miercoles','ALPINA','JOHAN ECHEVERRY','SYU652','26999','9552 UNOAC F','MANIZALES VILLAMARIA','CESAR CASTILLO LONDOÑO',1,
   1,0,'-',
   11354810,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   47,'AP850620 FEP1203853-855-856','TYM'),

  /* 02 – WFR160 – ADICIONAL $120.000 ENTREGA SUPERMERCADOS */
  ('2026-12-30','Miercoles','ALPINA','LEANDRO LOPEZ','WFR160','27026 27000 21843','9553 7001 F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,120000,'ADICIONAL $120.000 ENTREGA SUPERMERCADOS',
   10606299,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 120000,
   34,NULL,'TYM'),

  /* 03 – EYX091 – EXTRA $60.000 (zona 9554 MANA 7000 F, fac adicionales AP850619) */
  ('2026-12-30','Miercoles','ALPINA','CAMILO COCOMA','EYX091','27031 27001 21844 21849','9554 MANA 7000 F','MANIZALES VILLAMARIA','JHONNY LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   11678228,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
   43,'AP850619','TYM'),

  /* 04 – SPU120 – sin adicional (zona 9555 F TSS, 2 planillas FEP) */
  ('2026-12-30','Miercoles','ALPINA','OSWALDO IBARRA','SPU120','27002 21845 21826TSS','9555 F TSS','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   7723450,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   61,NULL,'TYM'),

  /* 05 – TRK507 – sin adicional (zona 9556 F, fac adicionales FEP1203851, 2 planillas FEP) */
  ('2026-12-30','Miercoles','ALPINA','MIGUEL GONZALES','TRK507','27003 21841 21846','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   8914142,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   50,'FEP1203851','TYM'),

  /* 06 – WEP384 – ADICIONAL AL FLETE $350.000 ENTREGA MARMATO Y RIOSUCIO (MARMATO, 2 auxiliares) */
  ('2026-12-30','Miercoles','ALPINA','YOFER LOPEZ','WEP384','27004 21847','9557 F','MARMATO','JUAN MANUEL DELGADO NARVAEZ, MANUEL RAMIREZ',2,
   2,350000,'ADICIONAL AL FLETE $350.000 ENTREGA MARMATO Y RIOSUCIO',
   11433206,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MARMATO' LIMIT 1) + 350000,
   35,NULL,'TYM'),

  /* 07 – WGZ876 – sin adicional (PACORA SALAMINA, 2 planillas FEP) */
  ('2026-12-30','Miercoles','ALPINA','RICARDO PINEDA','WGZ876','27005 21848 21827','9558 F','PACORA SALAMINA','JOHN EDWAR ZAPATA ACEVEDO',1,
   1,0,'-',
   18926986,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PACORA SALAMINA' LIMIT 1) + 0,
   72,NULL,'TYM'),

  /* 08 – TJR835 – sin adicional (CHINCHINA, 2 auxiliares, fac adicionales AP848534 FEP1203969) */
  ('2026-12-30','Miercoles','ALPINA','JORGE RIVILLAS','TJR835','27006 21857','9559 GAMERO F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'-',
   14036073,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1) + 0,
   70,'AP848534 FEP1203969','TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 09 – WFV015 – EXTRA $60.000 (ARMENIA, solo planilla AP) */
  ('2026-12-30','Miercoles','ALPINA','YONI VALENCIA','WFV015','27022','9601','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,60000,'WFV015 EXTRA $60.000',
   8188581,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 60000,
   56,NULL,'TYM'),

  /* 10 – TRL186 – sin adicional (zona 9602 7009, 2 planillas AP) */
  ('2026-12-30','Miercoles','ALPINA','OSCAR RESTREPO','TRL186','27029 27023','9602 7009','ARMENIA','YERFREY FLOREZ',1,
   1,0,'-',
   7626409,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 11 – JVM223 – ADICIONAL AL FLETE $300.000 ENTREGA SUPERMERCADOS (CALARCA, 2 auxiliares, 3 planillas AP + FEP) */
  ('2026-12-30','Miercoles','ALPINA','WILMAR','JVM223','27011 27030 27024 21851','9603 7008 F','CALARCA','JUAN CONTRERAS HERNANDEZ, YESID PATIÑO',2,
   2,300000,'ADICIONAL AL FLETE $300.000 ENTREGA SUPERMERCADOS',
   18793814,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CALARCA' LIMIT 1) + 300000,
   42,NULL,'TYM'),

  /* 12 – SXF257 – sin adicional (MONTENEGRO PTAPAO, 2 planillas AP + FEP, fac adicionales AP849574) */
  ('2026-12-30','Miercoles','ALPINA','FABIO RUIZ','SXF257','26998 27025 21832','9604 7010 F','MONTENEGRO PTAPAO','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,0,'-',
   8958560,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1) + 0,
   33,'AP849574','TYM'),

  /* 13 – WLS478 – sin adicional (TEBAIDA, solo planilla AP) */
  ('2026-12-30','Miercoles','ALPINA','HUMBERTO RINCON','WLS478','27007','9605','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,0,'-',
   7347069,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 14 – WHM896 – sin adicional (CIRCASIA, 2 planillas AP + FEP) */
  ('2026-12-30','Miercoles','ALPINA','ALEXANDER CUELLAR','WHM896','26996 27008 21852','9606 9600 F','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'-',
   6899949,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1) + 0,
   37,NULL,'TYM'),

  /* ── ZONA PEREIRA / DOSQUEBRADAS ─────────────────────────────── */

  /* 15 – SMO183 – sin adicional */
  ('2026-12-30','Miercoles','ALPINA','GABRIEL PEREZ','SMO183','27013','9453','PEREIRA - DOSQUEBRADAS','JUAN QUINTERO GRAJALES',1,
   1,0,'-',
   8462992,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   64,NULL,'TYM'),

  /* 16 – VZD334 – sin adicional */
  ('2026-12-30','Miercoles','ALPINA','JULIAN CUELLAR','VZD334','27014','9454','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   7257758,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 17 – TMZ674 – sin adicional */
  ('2026-12-30','Miercoles','ALPINA','RICARDO LOPEZ','TMZ674','27015','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   6640369,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   48,NULL,'TYM'),

  /* 18 – SPQ814 – sin adicional (SANTA ROSA, zona 9456 7002, 2 planillas AP) */
  ('2026-12-30','Miercoles','ALPINA','CARLOS VELASCO','SPQ814','26997 27016','9456 7002','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   6308517,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   40,NULL,'TYM'),

  /* 19 – WHN317 – sin adicional */
  ('2026-12-30','Miercoles','ALPINA','HUMBERTO PARRA','WHN317','27017','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   7809362,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   55,NULL,'TYM'),

  /* 20 – PEK019 – sin adicional */
  ('2026-12-30','Miercoles','ALPINA','MIGUEL TABARES','PEK019','27018','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   6663411,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* 21 – TTL256 – sin adicional (zona 9459TSS, solo planilla AP) */
  ('2026-12-30','Miercoles','ALPINA','ANDRES QUINTERO','TTL256','26982','9459TSS','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   6317192,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 22 – EQN953 – sin adicional (zona 9459, 2 auxiliares) */
  ('2026-12-30','Miercoles','ALPINA','ORLANDO VASQUEZ','EQN953','27019','9459','PEREIRA - DOSQUEBRADAS','JEISON MARIN, BRAHIAN STIVEN VALENCIA IGLESIAS',2,
   2,0,'-',
   5889797,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 23 – WLC133 – sin adicional (zona 9460, 2 auxiliares) */
  ('2026-12-30','Miercoles','ALPINA','GABRIEL PEREZ','WLC133','27020','9460','PEREIRA - DOSQUEBRADAS','ABRAHAM RIOS, EDWIN GOMEZ',2,
   2,0,'-',
   10419681,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 24 – EQY944 – sin adicional (zona 9461, CARTAGO 2T) */
  ('2026-12-30','Miercoles','ALPINA','GOBER CRISTANCHO','EQY944','27021','9461','CARTAGO 2T','OSCAR RESTREPO MORENO',1,
   1,0,'-',
   7777417,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   48,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 25 – WTN748 – sin adicional (CARTAGO 2T, zona 7005 MERCAMOS F, fac adicionales AP850809) */
  ('2026-12-30','Miercoles','ALPINA','DIEGO RATIVA','WTN748','27028','7005 MERCAMOS F','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'-',
   8377651,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   34,'AP850809','TYM'),

  /* 26 – ERK303 – sin adicional (LA VIRGINIA, zona 7006 SUPER F, 2 auxiliares, fac adicionales AP850808-810-811) */
  ('2026-12-30','Miercoles','ALPINA','JORGE ALARCON','ERK303','27009 21853','7006 SUPER F','LA VIRGINIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   15876208,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='LA VIRGINIA' LIMIT 1) + 0,
   56,'AP850808-810-811','TYM'),

  /* 27 – TNH494 – sin adicional (MISTRATO, 2 auxiliares, 2 planillas AP + FEP) */
  ('2026-12-30','Miercoles','ALPINA','ADALBERTO MEJIA','TNH494','27010 26995 21854','7007 9451 F','MISTRATO','LUIS CARLOS CADAVID RESTREPO, SAMUEL ARIAS',2,
   2,0,'-',
   18838606,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MISTRATO' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 28 – SQB119 – FLEISCHMANN (solo FEP, ARMENIA, fac adicionales FEP1203966) */
  ('2026-12-30','Miercoles','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21859','FLEISCHMANN','ARMENIA','DIEGO FRANCO',1,
   1,0,'-',
   5473951,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1), 5473951) + 0,
   50,'FEP1203966','TYM'),

  /* 29 – TRF860 – FLEISCHMANN ALBERTO (CARTAGO 2T, 1 planilla AP: F5562 + 2 planillas FEP) */
  ('2026-12-30','Miercoles','FLEISCHMANN','ALBERTO','TRF860','F5562 21855 21860','FLEISCHMANN','CARTAGO 2T','JULIAN RODRIGUEZ',1,
   1,0,'-',
   5213877,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1), 5213877) + 0,
   34,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-30'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
