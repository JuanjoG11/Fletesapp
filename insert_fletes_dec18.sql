/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: VIERNES 18 DICIEMBRE 2026
   Generado: 2026-12-18
   Notas:
     - TUL630  VALOR DE FLETE $670.000 INCLUYE DESCARGUE Y ENTREGA (CHINCHINA)
     - SYU652  ADICIONAL $300.000 DOBLE RUTA (2 auxiliares: CESAR CASTILLO + MILTON OSORIO)
     - WFR160  ADICIONAL $100.000 ENTREGA DE SUPER EXTRARUTA
     - EYX091  EXTRA $60.000
     - WFV015  ADICIONAL $100.000 ENTREGA (zona 9560 → RIOSUCIO-SUPIA SUPERMERCADO, sin auxiliar)
     - WHM896  ADICIONAL $50.000 POR EXTRA RUTA
     - BCS450  conductor sin auxiliar registrado (zona 9601 → ARMENIA)
     - WLS478  sin adicional (planillas TSS + normales)
     - ERK303  fac adicionales AP838646 AP838647 AP838648
     - WTN748  fac adicionales AP838645
     - SQB119  FLEISCHMANN ARMENIA (planillas FEP 21669 21653 + FEP1202908)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - SAMUEL ARIAS     → SAMUEL ANDRES ARIAS ARCILA
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
     - ANDRES GIRALDO   → conductor LUM993
     - MARLON MURILLO   → auxiliar extra WLC133
     - YESID PATIÑO     → auxiliar extra WGZ876
     - JAIDER MARTINEZ  → auxiliar extra TJR835
     - JOHN UTIMA       → auxiliar extra EQY944
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-18'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 18‑Dic‑2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES

  /* ── ZONA MANIZALES / OCCIDENTE ──────────────────────────────── */

  /* 01 – TUL630 – VALOR DE FLETE $670.000 (CHINCHINA) */
  ('2026-12-18','Viernes','ALPINA','JUAN DAVID PINEDA','TUL630','26628','7002','CHINCHINA','NO APLICA',0,
   0,0,'VALOR DE FLETE $670.000 INCLUYE DESCARGUE Y ENTREGA',
   10830738,
   670000,
   4,NULL,'TYM'),

  /* 02 – SYU652 – ADICIONAL $300.000 DOBLE RUTA */
  ('2026-12-18','Viernes','ALPINA','JOHAN ECHEVERRY','SYU652','26615 26619 21664 21668 21665 21656','9552 9556 F','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO, MILTON GILMER OSORIO CALLE',2,
   2,300000,'ADICIONAL AL FLETE $300.000 DOBLE RUTA',
   10440634,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 300000,
   89,NULL,'TYM'),

  /* 03 – WFR160 – ADICIONAL $100.000 ENTREGA SUPER EXTRARUTA */
  ('2026-12-18','Viernes','ALPINA','LEANDRO LOPEZ','WFR160','26598 26616 21666','9553 9550TSS F','MANIZALES VILLAMARIA','CARLOS JIMENEZ',1,
   1,100000,'ADICIONAL AL FLETE $100.000 ENTREGA DE SUPER EXTRARUTA',
   10126304,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 100000,
   37,NULL,'TYM'),

  /* 04 – EYX091 – EXTRA $60.000 */
  ('2026-12-18','Viernes','ALPINA','CAMILO COCOMA','EYX091','26617','9554','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   8393673,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
   48,NULL,'TYM'),

  /* 05 – SPU120 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','OSWALDO IBARRA','SPU120','26618 21667','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   7619828,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   60,NULL,'TYM'),

  /* 06 – WEP384 – sin adicional (IRRA LA FELISA VER RIOSUCIO, 2 auxiliares) */
  ('2026-12-18','Viernes','ALPINA','YOFER LOPEZ','WEP384','26620','9557','IRRA LA FELISA VER RIOSUCIO','JUAN MANUEL DELGADO NARVAEZ, MANUEL ALEJANDRO RAMIREZ OVALLE',2,
   2,0,'-',
   13326440,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='IRRA LA FELISA VER RIOSUCIO' LIMIT 1) + 0,
   25,NULL,'TYM'),

  /* 07 – WGZ876 – sin adicional (PACORA SALAMINA, 2 auxiliares) */
  ('2026-12-18','Viernes','ALPINA','RICARDO PINEDA','WGZ876','26581 26621 21654 21633','9558 F','PACORA SALAMINA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO',2,
   2,0,'-',
   12588974,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PACORA SALAMINA' LIMIT 1) + 0,
   80,NULL,'TYM'),

  /* 08 – TJR835 – sin adicional (CHINCHINA, 2 auxiliares) */
  ('2026-12-18','Viernes','ALPINA','JORGE RIVILLAS','TJR835','26622 21672 21661','9559 F','CHINCHINA','BRANDON STEVEN GIL BAEZ, JAIDER MARTINEZ',2,
   2,0,'-',
   8189805,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1) + 0,
   75,NULL,'TYM'),

  /* 09 – WFV015 – ADICIONAL $100.000 ENTREGA (RIOSUCIO-SUPIA SUPER, sin auxiliar) */
  ('2026-12-18','Viernes','ALPINA','YONNI VALENCIA','WFV015','26613','9560','RIOSUCIO-SUPIA SUPERMERCADO','NO APLICA',0,
   0,100000,'ADICIONAL AL FLETE $100.000 ENTREGA',
   11392078,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='RIOSUCIO-SUPIA SUPERMERCADO' LIMIT 1) + 100000,
   8,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 10 – BCS450 – sin adicional (ARMENIA, sin auxiliar registrado) */
  ('2026-12-18','Viernes','ALPINA','CRISTIAN ZULUAGA','BCS450','26641','9601','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,0,'-',
   6782181,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 11 – TRL186 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','OSCAR RESTREPO','TRL186','26629 26642','9602 7009','ARMENIA','YERFREY FLOREZ',1,
   1,0,'-',
   9160381,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 12 – TRK507 – sin adicional (zona 9603 → CALARCA) */
  ('2026-12-18','Viernes','ALPINA','MIGUEL GONZALES','TRK507','26643 21670','9603 F','CALARCA','JUAN JOSE CONTRERAS HERNANDEZ',1,
   1,0,'-',
   4141899,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CALARCA' LIMIT 1) + 0,
   49,NULL,'TYM'),

  /* 13 – SXF257 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','FABIO RUIZ','SXF257','26644 21637','9604 F','MONTENEGRO PTAPAO','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,0,'-',
   8573295,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 14 – WLS478 – sin adicional (planillas TSS + normales) */
  ('2026-12-18','Viernes','ALPINA','HUMBERTO RINCON','WLS478','26507TSS 26630 26623','9605 7010','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'-',
   9121761,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 15 – WHM896 – ADICIONAL $50.000 POR EXTRA RUTA */
  ('2026-12-18','Viernes','ALPINA','ALEXANDER CUELLAR','WHM896','26612 26624 21673 21671','9606 9600 F','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
   1,50000,'ADICIONAL $50.000 POR EXTRA RUTA',
   5938774,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1) + 50000,
   38,NULL,'TYM'),

  /* ── ZONA PEREIRA / EJE CAFETERO ─────────────────────────────── */

  /* 16 – SMO183 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','GABRIEL PEREZ','SMO183','26632','9453','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   6857520,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 17 – VZD334 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','JULIAN CUELLAR','VZD334','26633','9454','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   7394135,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* 18 – TMZ674 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','RICARDO LOPEZ','TMZ674','26634','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,0,'-',
   5619229,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   58,NULL,'TYM'),

  /* 19 – SPQ814 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','CARLOS VELASCO','SPQ814','26635 21663 21646','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   5730382,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   48,NULL,'TYM'),

  /* 20 – WHN317 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','HUMBERTO PARRA','WHN317','26636','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   7597142,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 21 – PEK019 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','MIGUEL TABARES','PEK019','26637','9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   5646356,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* 22 – LUM993 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','ANDRES GIRALDO','LUM993','26638','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ',1,
   1,0,'-',
   5830531,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 23 – WLC133 – sin adicional */
  ('2026-12-18','Viernes','ALPINA','GABRIEL PEREZ','WLC133','26639','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES, MARLON MURILLO',2,
   2,0,'-',
   10759626,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   60,NULL,'TYM'),

  /* 24 – TTL256 – sin adicional (conductor HECTOR MARIN) */
  ('2026-12-18','Viernes','ALPINA','HECTOR MARIN','TTL256','26640 21657','9461 F','CARTAGO 2T','OSCAR MAURICIO RESTREPO MORENO',1,
   1,0,'-',
   8997664,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 25 – EQY944 – sin adicional (planilla TSS + normal, 2 auxiliares) */
  ('2026-12-18','Viernes','ALPINA','GOBER CRISTANCHO','EQY944','26603TSS 26645','7004 F TSS','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS, JOHN UTIMA',2,
   2,0,'-',
   7715329,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 26 – WTN748 – sin adicional (fac adicionales AP838645) */
  ('2026-12-18','Viernes','ALPINA','DIEGO RATIVA','WTN748','26646 AP838645','7005 MERCAMOS F','CARTAGO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'-',
   7674576,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 27 – ERK303 – sin adicional (LA VIRGINIA, fac adicionales AP838646/647/648) */
  ('2026-12-18','Viernes','ALPINA','JORGE ALARCON','ERK303','26625 21659 21658 AP838646 AP838647 AP838648','7006 SUPER F','LA VIRGINIA','ROVINSON TORRES RIVERA, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   15285058,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='LA VIRGINIA' LIMIT 1) + 0,
   61,NULL,'TYM'),

  /* 28 – TNH494 – sin adicional (MISTRATO, 2 auxiliares) */
  ('2026-12-18','Viernes','ALPINA','ADALBERTO MEJIA','TNH494','26611 26626 21660','7007 9451 F','MISTRATO','LUIS CARLOS CADAVID RESTREPO, ABRAHAM RIOS',2,
   2,0,'-',
   16598085,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MISTRATO' LIMIT 1) + 0,
   63,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 29 – SQB119 – sin adicional (ARMENIA) */
  ('2026-12-18','Viernes','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21669 21653 FEP1202908','FLEISCHMANN','ARMENIA','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   5348714,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1), 5348714) + 0,
   49,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-18'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
