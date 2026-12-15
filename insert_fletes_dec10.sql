/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: JUEVES 10 DICIEMBRE 2026
   Generado: 2026-12-10
   Notas:
     - SYU652  ADICIONAL $70.000
     - WFR160  ADICIONAL $100.000 ENTREGA DE TSS Y SUPER
     - EYX091  EXTRA $60.000
     - WEP384  ADICIONAL $250.000 ENTREGA DE F MAYORISTA Y ENTREGA EN LA MERCED
     - TJR835  VALOR DE FLETE $400.000 (precio fijo)
     - SXF257  ADICIONAL $150.000 ENTREGA DE SUPER EXTRARUTA
     - WGZ876  VALOR DE FLETE $350.000 (precio fijo)
     - TUL630  VALOR DE FLETE $320.000 (precio fijo, FLEISCHMANN MERCASA)
     - WHM896  VALOR DE FLETE $300.000 (precio fijo, sin pedidos AP)
     - VZD334  EXTRA $60.000
     - WTN748  ADICIONAL $200.000 ENTREGA EN ARGELIA Y PEDIDOS TSS DE ANSERMA
     - TRF860  VALOR DE FLETE $400.000 (precio fijo, FLEISCHMANN CARTAGO)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - SAMUEL ARIAS     → SAMUEL ANDRES ARIAS ARCILA
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
     - WFV015 FEP solo (sin planilla AP FEP en columna FEP, planillas en FAC ADICIONALES)
     - TRL186 FAC ADICIONALES: AP829457 (sin FEP planilla)
     - WHM896 sin pedidos — solo planillas TSS
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-10'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 10‑Dic‑2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES

  /* ── ZONA MANIZALES / VILLAMARIA ─────────────────────────────── */

  /* 01 – SYU652 – ADICIONAL $70.000 */
  ('2026-12-10','Jueves','ALPINA','JOHAN ECHEVERRY','SYU652','26334 AP829251TSS FEP1201791','9552 LECHEUNOAC F','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,70000,'SYU652 ADICIONAL $70.000',
   6796452,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 70000,
   38,NULL,'TYM'),

  /* 02 – WFR160 – ADICIONAL $100.000 ENTREGA DE TSS Y SUPER */
  ('2026-12-10','Jueves','ALPINA','LEANDRO LOPEZ','WFR160','26294TSS 26335','9553 F TSS','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,100000,'ADICIONAL AL FLETE $100.000 ENTREGA DE TSS Y SUPER',
   8299650,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 100000,
   52,NULL,'TYM'),

  /* 03 – EYX091 – EXTRA $60.000 */
  ('2026-12-10','Jueves','ALPINA','CAMILO COCOMA','EYX091','26336 21535','9554 F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   8835663,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
   55,NULL,'TYM'),

  /* 04 – SPU120 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','OSWALDO','SPU120','26296TSS 26337 21534','9555 F TSS','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   8382047,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 05 – TRK507 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','MIGUEL GONZALES','TRK507','26338 21517 21536','9556 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,0,'-',
   7609430,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 06 – WEP384 – ADICIONAL $250.000 */
  ('2026-12-10','Jueves','ALPINA','YOFER LOPEZ','WEP384','26339','9557','MARMATO LA MERCED','JUAN MANUEL DELGADO NARVAEZ, ABRAHAM RIOS',2,
   2,250000,'ADICIONAL AL FLETE $250.000 ENTREGA DE F MAYORISTA Y ENTREGA EN LA MERCED',
   19473285,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MARMATO LA MERCED' LIMIT 1) + 250000,
   33,NULL,'TYM'),

  /* 07 – TJR835 – VALOR DE FLETE $400.000 */
  ('2026-12-10','Jueves','ALPINA','JORGE RIVILLAS','TJR835','26341 21519','9559 F','PALESTINA ARAUCA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'VALOR DE FLETE $400.000',
   14949271,
   400000,
   47,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 08 – WFV015 – sin adicional (FEP en fac adicionales) */
  ('2026-12-10','Jueves','ALPINA','YONNI VALENCIA','WFV015','26358 FEP1201884 FEP1201806 FEP1201880','9601 F','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,0,'-',
   9945230,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   60,NULL,'TYM'),

  /* 09 – TRL186 – sin adicional (FAC ADICIONALES: AP829457) */
  ('2026-12-10','Jueves','ALPINA','OSCAR RESTREPO','TRL186','26318TSS 26359 AP829457','9602 LA16 TSS','ARMENIA','YERFREY FLOREZ, MICHAEL HIGUITA',2,
   2,0,'-',
   10428143,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   62,NULL,'TYM'),

  /* 10 – LJS051 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','ANDRES GOMEZ','LJS051','26360','9603','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ',1,
   1,0,'-',
   10665026,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   55,NULL,'TYM'),

  /* 11 – SXF257 – ADICIONAL $150.000 ENTREGA DE SUPER EXTRARUTA */
  ('2026-12-10','Jueves','ALPINA','FABIO RUIZ','SXF257','26332 26361','9604 7010','QUIMBAYA','JOSE ALEXANDER CONSTAIN PERLAZA, ELKIN GARCIA OCAMPO',2,
   2,150000,'ADICIONAL AL FLETE $150.000 ENTREGA DE SUPER EXTRARUTA',
   15991708,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='QUIMBAYA' LIMIT 1) + 150000,
   39,NULL,'TYM'),

  /* 12 – WLS478 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','HUMBERTO RINCON','WLS478','26342 21522','9605 F','CORDOBA PIJAO BVISTA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,0,'-',
   10418686,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CORDOBA PIJAO BVISTA' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 13 – WGZ876 – VALOR DE FLETE $350.000 */
  ('2026-12-10','Jueves','ALPINA','RICARDO PINEDA','WGZ876','26331 26343 21521','9606 9600 F','SALENTO','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'VALOR DE FLETE $350.000',
   11367637,
   350000,
   29,NULL,'TYM'),

  /* ── ZONA PEREIRA / EJE CAFETERO ─────────────────────────────── */

  /* 14 – WHM896 – VALOR DE FLETE $300.000 (sin pedidos, solo TSS) */
  ('2026-12-10','Jueves','ALPINA','ALEXANDER CUELLAR','WHM896','26313TSS 26308TSS','9460TSS 9455TSS','PEREIRA - DOSQUEBRADAS','JUAN RICO',1,
   1,0,'VALOR DE FLETE $300.000',
   0,
   300000,
   0,NULL,'TYM'),

  /* 15 – SMO183 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','GABRIEL PEREZ','SMO183','26349','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   8902600,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 16 – VZD334 – EXTRA $60.000 */
  ('2026-12-10','Jueves','ALPINA','JULIAN CUELLAR','VZD334','26350 21525','9454 F','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,60000,'VZD334 EXTRA $60.000',
   9293582,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 60000,
   52,NULL,'TYM'),

  /* 17 – TMZ674 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','RICARDO LOPEZ','TMZ674','26351','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   10365310,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 18 – SPQ814 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','CARLOS VELASCO','SPQ814','26309TSS 26352','9456 TSS','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   8689033,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 19 – WHN317 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','HUMBERTO PARRA','WHN317','26353','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   11275757,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 20 – PEK019 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','MIGUEL TABARES','PEK019','26311TSS 26354','9458 TSS','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   10226441,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   65,NULL,'TYM'),

  /* 21 – TTL256 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','ANDRES QUINTERO','TTL256','26355','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   8994869,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 22 – WLC133 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','GABRIEL PEREZ','WLC133','26356','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, JOHN UTIMA',2,
   2,0,'-',
   13156227,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   78,NULL,'TYM'),

  /* 23 – TNH494 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','ADALBERTO MEJIA','TNH494','26357','9461','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
   1,0,'-',
   12523368,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO' LIMIT 1) + 0,
   48,NULL,'TYM'),

  /* 24 – EQY944 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','GOBER CRISTANCHO','EQY944','26321TSS 26362 21527','7004 F TSS','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,0,'-',
   12988131,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   65,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 25 – WTN748 – ADICIONAL $200.000 ENTREGA EN ARGELIA Y PEDIDOS TSS */
  ('2026-12-10','Jueves','ALPINA','DIEGO RATIVA','WTN748','26363 21529','7005 F','ANSERMA NUEVO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,200000,'ADICIONAL AL FLETE $200.000 ENTREGA EN ARGELIA Y PEDIDOS TSS DE ANSERMA',
   8023079,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ANSERMA NUEVO 2T' LIMIT 1) + 200000,
   33,NULL,'TYM'),

  /* 26 – ERK303 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','JORGE ALARCON','ERK303','26344 21523','7006 F','BALBOA LA CELIA','ROVINSON TORRES RIVERA',1,
   1,0,'-',
   8475892,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BALBOA LA CELIA' LIMIT 1) + 0,
   38,NULL,'TYM'),

  /* 27 – JVM223 – sin adicional */
  ('2026-12-10','Jueves','ALPINA','WILMAR CARDONA','JVM223','26328 26345 21530','7007 9451 F','ANSERMA','MANUEL ALEJANDRO RAMIREZ OVALLE, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'-',
   19489548,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ANSERMA' LIMIT 1) + 0,
   61,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 28 – TUL630 – VALOR DE FLETE $320.000 (FLEISCHMANN MERCASA) */
  ('2026-12-10','Jueves','FLEISCHMANN','JUAN DAVID','TUL630','21524 21526','MERCASA FLEISCHMANN','PEREIRA - DOSQUEBRADAS','NO APLICA',0,
   0,0,'VALOR DE FLETE $320.000',
   9713418,
   320000,
   2,NULL,'TYM'),

  /* 29 – TRF860 – VALOR DE FLETE $400.000 (FLEISCHMANN CARTAGO) */
  ('2026-12-10','Jueves','FLEISCHMANN','ALBERTO','TRF860','21532 21531','FLEISCHMANN','CARTAGO 2T','JULIAN RODRIGUEZ',1,
   1,0,'VALOR DE FLETE $400.000 POR CARGA EXTRA Y HACE TODO CARTAGO Y ZARAGOZA',
   9482950,
   400000,
   49,NULL,'TYM'),

  /* 30 – SQB119 – sin adicional */
  ('2026-12-10','Jueves','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21533 21500','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   5374817,
   (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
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
WHERE fecha = '2026-12-10'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
