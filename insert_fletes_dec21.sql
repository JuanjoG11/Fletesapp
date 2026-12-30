/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: LUNES 21 DICIEMBRE 2026
   Generado: 2026-12-21
   Notas:
     - TRK507  ADICIONAL $200.000 DOBLE RUTA (cubre 9553+9556, 2 auxiliares: CARLOS JIMENEZ + MILTON OSORIO)
     - EYX091  EXTRA $60.000
     - WTN748  VALOR DE FLETE $480.000 (ARGELIA EL CAIRO)
     - WFR160  va en zona 9555 con auxiliar JUAN ALEJANDRO FRANCO MARIN
     - WHN317  cubre zonas 9453+9458, 2 auxiliares: CRISTIAN GIRALDO + JUAN QUINTERO GRAJALES
     - SMO183  en zona 7004 con BRAHIAN VALENCIA (cambio de zona)
     - EQN953  2 auxiliares: YERFREY FLOREZ + JAIDER MARTINEZ
     - SXF257  2 auxiliares: JOSE CONSTAIN + ELKIN GARCIA, fac adicionales AP842418 AP842419
     - LJS051  2 auxiliares: JOHN EDWAR ZAPATA + YESID PATIÑO (zona 9558 → ARANZAZU FILADELFIA)
     - TMZ674  auxiliar extra JOHN UTIMA
     - TTL256  2 auxiliares: PABLO RAMIREZ + SAMUEL ANDRES ARIAS
     - TNH494  2 auxiliares: MANUEL ALEJANDRO RAMIREZ + ABRAHAM RIOS (zona 7007 9451)
     - WFV015  fac adicionales AP842417 (sin FEP planilla)
     - JHONNY LOPEZ     → YHONY ALEXANDER LOPEZ LOPEZ
     - SAMUEL ARIAS     → SAMUEL ANDRES ARIAS ARCILA
     - MANUEL RAMIREZ   → MANUEL ALEJANDRO RAMIREZ OVALLE
     - DIEGO FRANCO     → JUAN DIEGO FRANCO VERGARA
     - QUEBIN LOTERO    → no está en lista oficial ALPINA
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-12-21'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 21‑Dic‑2026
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
  ('2026-12-21','Lunes','ALPINA','JOHAN ECHEVERRY','SYU652','26689 21702','9552 F','MANIZALES VILLAMARIA','CESAR AUGUSTO CASTILLO LONDOÑO',1,
   1,0,'-',
   5620370,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   54,NULL,'TYM'),

  /* 02 – TRK507 – ADICIONAL $200.000 DOBLE RUTA */
  ('2026-12-21','Lunes','ALPINA','MIGUEL GONZALES','TRK507','26690 26692 21705 21692','9553 9556 F','MANIZALES VILLAMARIA','CARLOS JIMENEZ, MILTON GILMER OSORIO CALLE',2,
   2,200000,'ADICIONAL AL FLETE $200.000 DOBLE RUTA',
   8569178,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 200000,
   66,NULL,'TYM'),

  /* 03 – EYX091 – EXTRA $60.000 */
  ('2026-12-21','Lunes','ALPINA','CAMILO COCOMA','EYX091','26709 26687 21703','9554 7000 F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,60000,'EYX091 EXTRA $60.000',
   7066154,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 60000,
   48,NULL,'TYM'),

  /* 04 – WFR160 – sin adicional (zona 9555, auxiliar JUAN ALEJANDRO FRANCO) */
  ('2026-12-21','Lunes','ALPINA','LEANDRO LOPEZ','WFR160','26691 21704','9555 F','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   4808959,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MANIZALES VILLAMARIA' LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* 05 – WEP384 – sin adicional (SUPIA) */
  ('2026-12-21','Lunes','ALPINA','YOFER LOPEZ','WEP384','26693 21694','9557 F','SUPIA','JUAN MANUEL DELGADO NARVAEZ',1,
   1,0,'-',
   6378149,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SUPIA' LIMIT 1) + 0,
   34,NULL,'TYM'),

  /* 06 – LJS051 – sin adicional (ARANZAZU FILADELFIA, 2 auxiliares) */
  ('2026-12-21','Lunes','ALPINA','ANDRES GOMEZ','LJS051','26661 21675','9558 F','ARANZAZU FILADELFIA','JOHN EDWAR ZAPATA ACEVEDO, YESID PATIÑO',2,
   2,0,'-',
   8064921,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARANZAZU FILADELFIA' LIMIT 1) + 0,
   39,NULL,'TYM'),

  /* 07 – TJR835 – sin adicional (CHINCHINA) */
  ('2026-12-21','Lunes','ALPINA','JORGE RIVILLAS','TJR835','26694 21700','9559 F','CHINCHINA','BRANDON STEVEN GIL BAEZ',1,
   1,0,'-',
   5287771,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CHINCHINA' LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* ── ZONA ARMENIA / QUINDÍO ──────────────────────────────────── */

  /* 08 – WFV015 – sin adicional (fac adicionales AP842417) */
  ('2026-12-21','Lunes','ALPINA','YONNI VALENCIA','WFV015','26710 AP842417','9601 LA16','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,0,'-',
   5141168,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   47,NULL,'TYM'),

  /* 09 – EQN953 – sin adicional (2 auxiliares) */
  ('2026-12-21','Lunes','ALPINA','ORLANDO VASQUEZ','EQN953','26711','9602','ARMENIA','YERFREY FLOREZ, JAIDER MARTINEZ',2,
   2,0,'-',
   6021189,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='ARMENIA' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 10 – WHM896 – sin adicional (CALARCA) */
  ('2026-12-21','Lunes','ALPINA','ALEXANDER CUELLAR','WHM896','26712 21696','9603 F','CALARCA','JUAN JOSE CONTRERAS HERNANDEZ',1,
   1,0,'-',
   7315081,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CALARCA' LIMIT 1) + 0,
   49,NULL,'TYM'),

  /* 11 – SXF257 – sin adicional (fac adicionales AP842418 AP842419, 2 auxiliares) */
  ('2026-12-21','Lunes','ALPINA','FABIO RUIZ','SXF257','26713 21695 AP842418 AP842419','9604 SUPER F','MONTENEGRO PTAPAO','JOSE ALEXANDER CONSTAIN PERLAZA, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   9465557,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='MONTENEGRO PTAPAO' LIMIT 1) + 0,
   58,NULL,'TYM'),

  /* 12 – WLS478 – sin adicional (TEBAIDA) */
  ('2026-12-21','Lunes','ALPINA','HUMBERTO RINCON','WLS478','26695 21697','9605 F','TEBAIDA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,0,'-',
   5601748,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='TEBAIDA' LIMIT 1) + 0,
   42,NULL,'TYM'),

  /* 13 – WLC133 – sin adicional (CIRCASIA) */
  ('2026-12-21','Lunes','ALPINA','GABRIEL PEREZ','WLC133','26696','9606','CIRCASIA','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'-',
   3687975,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CIRCASIA' LIMIT 1) + 0,
   40,NULL,'TYM'),

  /* ── ZONA PEREIRA / EJE CAFETERO ─────────────────────────────── */

  /* 14 – VZD334 – sin adicional */
  ('2026-12-21','Lunes','ALPINA','JULIAN CUELLAR','VZD334','26701','9454','PEREIRA - DOSQUEBRADAS','QUEBIN LOTERO',1,
   1,0,'-',
   9511593,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   43,NULL,'TYM'),

  /* 15 – TMZ674 – sin adicional (auxiliar extra JOHN UTIMA) */
  ('2026-12-21','Lunes','ALPINA','RICARDO LOPEZ','TMZ674','26702','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO, JOHN UTIMA',2,
   2,0,'-',
   7642005,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   65,NULL,'TYM'),

  /* 16 – SPQ814 – sin adicional */
  ('2026-12-21','Lunes','ALPINA','CARLOS VELASCO','SPQ814','26703 21699','9456 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   4195296,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTA ROSA' LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 17 – PEK019 – sin adicional (zona 9457, auxiliar JUAN ESTEBAN GALLEGO) */
  ('2026-12-21','Lunes','ALPINA','MIGUEL TABARES','PEK019','26704','9457','PEREIRA - DOSQUEBRADAS','JUAN ESTEBAN GALLEGO DIEZ',1,
   1,0,'-',
   4951260,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   40,NULL,'TYM'),

  /* 18 – WHN317 – sin adicional (cubre 9453+9458, 2 auxiliares, 83 pedidos) */
  ('2026-12-21','Lunes','ALPINA','HUMBERTO PARRA','WHN317','26705 26700','9453 9458','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO, JUAN DAVID QUINTERO GRAJALES',2,
   2,0,'-',
   11853697,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   83,NULL,'TYM'),

  /* 19 – TTL256 – sin adicional (2 auxiliares: PABLO RAMIREZ + SAMUEL ARIAS) */
  ('2026-12-21','Lunes','ALPINA','ANDRES QUINTERO','TTL256','26706','9459','PEREIRA - DOSQUEBRADAS','PABLO RAMIREZ, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'-',
   8131137,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 20 – EQY944 – sin adicional (zona 9461 → CARTAGO 2T) */
  ('2026-12-21','Lunes','ALPINA','GOBER CRISTANCHO','EQY944','26708','9461','CARTAGO 2T','OSCAR MAURICIO RESTREPO MORENO',1,
   1,0,'-',
   5128975,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='CARTAGO 2T' LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 21 – SMO183 – sin adicional (zona 7004, auxiliar BRAHIAN VALENCIA) */
  ('2026-12-21','Lunes','ALPINA','GABRIEL PEREZ','SMO183','26714','7004','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,0,'-',
   6823826,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='PEREIRA - DOSQUEBRADAS' LIMIT 1) + 0,
   44,NULL,'TYM'),

  /* ── ZONA OCCIDENTE / RISARALDA ──────────────────────────────── */

  /* 22 – WTN748 – VALOR DE FLETE $480.000 (ARGELIA EL CAIRO) */
  ('2026-12-21','Lunes','ALPINA','DIEGO RATIVA','WTN748','26715','7005 F','ARGELIA EL CAIRO','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'VALOR DE FLETE $480.000',
   6960329,
   480000,
   28,NULL,'TYM'),

  /* 23 – ERK303 – sin adicional (SANTUARIO) */
  ('2026-12-21','Lunes','ALPINA','JORGE ALARCON','ERK303','26697 21693 21698','7006 F','SANTUARIO','ROVINSON TORRES RIVERA',1,
   1,0,'-',
   10069277,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='SANTUARIO' LIMIT 1) + 0,
   38,NULL,'TYM'),

  /* 24 – TNH494 – sin adicional (BELEN DE UMBRIA, 2 auxiliares) */
  ('2026-12-21','Lunes','ALPINA','ADALBERTO MEJIA','TNH494','26686 26698','7007 9451 F','BELEN DE UMBRIA','MANUEL ALEJANDRO RAMIREZ OVALLE, ABRAHAM RIOS',2,
   2,0,'-',
   13173649,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)='BELEN DE UMBRIA' LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* ── FLEISCHMANN ─────────────────────────────────────────────── */

  /* 25 – SQB119 – sin adicional (ARMENIA) */
  ('2026-12-21','Lunes','FLEISCHMANN','CARLOS CASTAÑO','SQB119','21701','FLEISCHMANN','ARMENIA','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   3161933,
   COALESCE((SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)='ARMENIA' LIMIT 1), 3161933) + 0,
   39,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, zona, poblacion,
       precio AS precio_flete_con_adicional,
       valor_adicional_negociacion AS extra,
       razon_adicional_negociacion AS motivo,
       no_pedidos, facturas_adicionales, proveedor
FROM fletes
WHERE fecha = '2026-12-21'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
