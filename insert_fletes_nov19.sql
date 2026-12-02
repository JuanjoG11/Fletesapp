/* ==========================================================
   🚛 SCRIPT DE PROGRAMACIÓN: JUEVES 19 NOVIEMBRE 2026
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '2026-11-19'
  AND proveedor IN ('ALPINA','FLEISCHMANN');

/* -------------------------------------------------
   2️⃣  Insertar los fletes del 19-Nov-2026
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES
  /* 01 – SMH182 – ANDRES FELIPE QUINTERO PLAZA – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='SMH182' LIMIT 1),'SMH182','','7002','CHINCHINA','NO APLICA',0,
   0,0,'VALOR DE FLETE $500.000 INCLUYE DESCARGUE',
   10134885,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('CHINCHINA') LIMIT 1) + 0,
   1,'AP806845','TYM'),

  /* 02 – SYU652 – VALENTINA GUZMAN VALENCIA – **ADICIONAL $150.000** */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='SYU652' LIMIT 1),'SYU652','25638TSS 25670 25688','9552 F 7001 FLORIDA','MANIZALES VILLAMARIA','MANUEL ALEJANDRO RAMIREZ OVALLE',1,
   1,150000,'ADICIONAL AL FLETE $150.000 ENTREGA DE SUPER VILLA',
   15834343,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('MANIZALES VILLAMARIA') LIMIT 1) + 150000,
   42,'FEP1200229','TYM'),

  /* 03 – WFR160 – LEANDRO LOPEZ – **ADICIONAL $100.000** */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='WFR160' LIMIT 1),'WFR160','25639TSS 25671','9553 F TSS PARQUE/PRADERA','MANIZALES VILLAMARIA','CARLOS ALBERTO JIMENEZ JACOME, CESAR AUGUSTO CASTILLO LONDOÑO',2,
   2,100000,'ADICIONAL $100.000 ENTREGA DE SUPER Y TSS',
   10438866,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('MANIZALES VILLAMARIA') LIMIT 1) + 100000,
   61,'AP808910 AP808908','TYM'),

  /* 04 – EYX091 – CAMILO COCOMA – **ADICIONAL $60.000** */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='EYX091' LIMIT 1),'EYX091','25672 21250','9554 MERCAPLAZA F','MANIZALES VILLAMARIA','YHONY ALEXANDER LOPEZ LOPEZ',1,
   1,60000,'EXTRA $60.000',
   12446941,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('MANIZALES VILLAMARIA') LIMIT 1) + 60000,
   64,'AP808901 FEP1200226','TYM'),

  /* 05 – SPU120 – ANGEL OSWALDO IBARRA DIAZ – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='SPU120' LIMIT 1),'SPU120','25641TSS 25673','9555 F TSS','MANIZALES VILLAMARIA','JUAN ALEJANDRO FRANCO MARIN',1,
   1,0,'-',
   7563260,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('MANIZALES VILLAMARIA') LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 06 – TRK507 – MIGUEL GONZALES – **ADICIONAL $100.000** */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='TRK507' LIMIT 1),'TRK507','25687 25674 21242 21251','9556 9550 F','MANIZALES VILLAMARIA','MILTON GILMER OSORIO CALLE',1,
   1,100000,'ADICIONAL AL FLETE $100.000 ENTREGA DE SUPER EN CHINCHINA',
   10223559,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('MANIZALES VILLAMARIA') LIMIT 1) + 100000,
   41,NULL,'TYM'),

  /* 07 – WEP384 – YOFER LOPEZ – **ADICIONAL $60.000** */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='WEP384' LIMIT 1),'WEP384','25675','9557','MARMATO LA MERCED','JUAN MANUEL DELGADO NARVAEZ',1,
   1,60000,'EXTRA $60.000',
   12588132,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('MARMATO LA MERCED') LIMIT 1) + 60000,
   30,NULL,'TYM'),

  /* 08 – MAT480 – HELGUIN AGUIRRE – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='MAT480' LIMIT 1),'MAT480','25677 21221','9559 F','PALESTINA ARAUCA','BRANDON STEVEN GIL BAEZ, JAIDER ANTONIO MARTINEZ PALACIOS',2,
   2,0,'-',
   11012417,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('PALESTINA ARAUCA') LIMIT 1) + 0,
   45,NULL,'TYM'),

  /* 09 – WFV015 – DANIELA DIAZ LOPEZ – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='WFV015' LIMIT 1),'WFV015','25681','7008','CALARCA','NO APLICA',0,
   0,0,'VALOR DE FLETE $500.000 INCLUYE DESCARGUE',
   8156411,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('CALARCA') LIMIT 1) + 0,
   3,NULL,'TYM'),

  /* 10 – TJX795 – ANDRES FELIPE QUINTERO PLAZA – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='TJX795' LIMIT 1),'TJX795','25661TSS 25704','9601 TSS','ARMENIA','YEISON DAVID RENDON SOTO',1,
   1,0,'-',
   6447009,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('ARMENIA') LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 11 – TRL186 – RUBEN DARIO ESCOBAR DELGADO – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='TRL186' LIMIT 1),'TRL186','25705','9602 ÉXITO','ARMENIA','YERFREY FLORES, SAMUEL ANDRES ARIAS ARCILA',2,
   2,0,'-',
   9355424,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('ARMENIA') LIMIT 1) + 0,
   57,'AP809053','TYM'),

  /* 12 – EQY944 – GOVER CRISTANCHO VILLADA – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='EQY944' LIMIT 1),'EQY944','25624TSS 25663TSS','9603 TSS','ARMENIA','JUAN JOSE CONTRERAS HERNANDEZ, ABRAHAN ALBERTO RIOS RAMIREZ',2,
   2,0,'-',
   7844034,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('ARMENIA') LIMIT 1) + 0,
   51,NULL,'TYM'),

  /* 13 – SXF257 – ELIO FABIO RUIZ HINCAPIE – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='SXF257' LIMIT 1),'SXF257','25664TSS 25707','9604 CANASTA TSS','QUIMBAYA','JOSE ALEXANDER CONSTAIN PERLAZA',1,
   1,0,'-',
   9028962,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('QUIMBAYA') LIMIT 1) + 0,
   35,'AP810401','TYM'),

  /* 14 – WLS478 – HUMBERTO RINCON – **ADICIONAL $100.000** */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='WLS478' LIMIT 1),'WLS478','25683 21248','9605 F','CORDOBA PIJAO BVISTA','CHRISTIAN DAVID CAICEDO MONTAÑO',1,
   1,100000,'ADICIONAL AL FLETE $100.000 ENTREGA DE NEGOCIACION',
   10775530,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('CORDOBA PIJAO BVISTA') LIMIT 1) + 100000,
   41,NULL,'TYM'),

  /* 15 – WHM896 – ALEXANDER CUELLAR ESCALANTE – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='WHM896' LIMIT 1),'WHM896','25680 25684 21246','9606 9600 F','SALENTO','JHON WILSON GIRALDO CARVAJAL',1,
   1,0,'-',
   9554947,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('SALENTO') LIMIT 1) + 0,
   33,NULL,'TYM'),

  /* 16 – LUM993 – CRISTIAN ANDRES GIRALDO GONZALEZ – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='LUM993' LIMIT 1),'LUM993','25652','9453TSS','PEREIRA - DOSQUEBRADAS','JUAN DAVID QUINTERO GRAJALES',1,
   1,0,'-',
   5722662,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('PEREIRA - DOSQUEBRADAS') LIMIT 1) + 0,
   39,NULL,'TYM'),

  /* 17 – SMO183 – GABRIEL EDUARDO PEREZ REDONDO – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='SMO183' LIMIT 1),'SMO183','25695','9453','PEREIRA - DOSQUEBRADAS','JOHN EDWAR GIL GOMEZ',1,
   1,0,'-',
   7259393,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('PEREIRA - DOSQUEBRADAS') LIMIT 1) + 0,
   57,NULL,'TYM'),

  /* 18 – VZD334 – JULIAN CUELLAR – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='VZD334' LIMIT 1),'VZD334','25696 21254','9454 F','PEREIRA - DOSQUEBRADAS','JUAN DAVID RICO SANCHEZ',1,
   1,0,'-',
   7542277,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('PEREIRA - DOSQUEBRADAS') LIMIT 1) + 0,
   48,NULL,'TYM'),

  /* 19 – TUL630 – DANIELA DIAZ LOPEZ – **ADICIONAL $60.000** */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='TUL630' LIMIT 1),'TUL630','25697','9455','PEREIRA - DOSQUEBRADAS','JHON FREDY MORENO',1,
   1,60000,'EXTRA $60.000',
   6174150,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('PEREIRA - DOSQUEBRADAS') LIMIT 1) + 60000,
   46,NULL,'TYM'),

  /* 20 – SPQ814 – CARLOS ALBERTO VELASCO MARIN – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='SPQ814' LIMIT 1),'SPQ814','25698 25678 21249','9456 7002 F','SANTA ROSA','GERMAN GALVEZ CORTES',1,
   1,0,'-',
   8756006,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('SANTA ROSA') LIMIT 1) + 0,
   46,NULL,'TYM'),

  /* 21 – WHN317 – HUMBERTO PARRA – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='WHN317' LIMIT 1),'WHN317','25656TSS 25699','9457 TSS','PEREIRA - DOSQUEBRADAS','MARLON MOISES MURILLO RAMIREZ',1,
   1,0,'-',
   9804915,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('PEREIRA - DOSQUEBRADAS') LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 22 – PEK019 – JOSE MIGUEL TABARES URIBE – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='PEK019' LIMIT 1),'PEK019','25657TSS 25700','9458 TSS','PEREIRA - DOSQUEBRADAS','CRISTIAN GIRALDO',1,
   1,0,'-',
   7857468,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('PEREIRA - DOSQUEBRADAS') LIMIT 1) + 0,
   53,NULL,'TYM'),

  /* 23 – TTL256 – ANDRES FELIPE QUINTERO PLAZA – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='TTL256' LIMIT 1),'TTL256','25701','9459','PEREIRA - DOSQUEBRADAS','PABLO ELIECER RAMIREZ VARGAS',1,
   1,0,'-',
   8124594,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('PEREIRA - DOSQUEBRADAS') LIMIT 1) + 0,
   52,NULL,'TYM'),

  /* 24 – WLC133 – GABRIEL EDUARDO PEREZ REDONDO – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='WLC133' LIMIT 1),'WLC133','25702','9460','PEREIRA - DOSQUEBRADAS','SANTIAGO HENAO MORALES',1,
   1,0,'-',
   9754022,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('PEREIRA - DOSQUEBRADAS') LIMIT 1) + 0,
   82,NULL,'TYM'),

  /* 25 – TNH494 – ADALBERTO MEJIA AMARILES – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='TNH494' LIMIT 1),'TNH494','25703','9461','CARTAGO','OSCAR MAURICIO RESTREPO MORENO',1,
   1,0,'-',
   10176328,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('CARTAGO') LIMIT 1) + 0,
   50,NULL,'TYM'),

  /* 26 – SXE499 – ANDRES – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='SXE499' LIMIT 1),'SXE499','25708','7004 F','PEREIRA - DOSQUEBRADAS','BRAHIAN STIVEN VALENCIA IGLESIAS',1,
   1,0,'-',
   9500038,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('PEREIRA - DOSQUEBRADAS') LIMIT 1) + 0,
   57,NULL,'TYM'),

  /* 27 – WTN748 – DIEGO ALEJANDRO RATIVA – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='WTN748' LIMIT 1),'WTN748','25709 21229','7005 F','ANSERMA NUEVO 2T','ARBEY DE JESUS LARGO LARGO',1,
   1,0,'-',
   7312658,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('ANSERMA NUEVO 2T') LIMIT 1) + 0,
   34,NULL,'TYM'),

  /* 28 – ERK303 – ROSMIRA MEJIA AMARILES – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='ERK303' LIMIT 1),'ERK303','25685 21239','7006 F','BALBOA LA CELIA','ROVINSON TORRES RIVERA',1,
   1,0,'-',
   9955445,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('BALBOA LA CELIA') LIMIT 1) + 0,
   41,NULL,'TYM'),

  /* 29 – JVM223 – WILMAR CARDONA – sin adicional */
  ('2026-11-19','Jueves','ALPINA',(SELECT contratista FROM vehiculos WHERE placa='JVM223' LIMIT 1),'JVM223','25686 25669 21228','7007 9451 F','ANSERMA','LUIS CARLOS CADAVID RESTREPO, ELKIN GARCIA OCAMPO',2,
   2,0,'-',
   18207968,
   (SELECT precio FROM precios_fletes WHERE lista_id='ALPINA' AND UPPER(poblacion)=UPPER('ANSERMA') LIMIT 1) + 0,
   56,NULL,'TYM'),

  /* 30 – SQB119 – CARLOS ARTURO CASTAÑO CHALARCA – sin adicional */
  ('2026-11-19','Jueves','FLEISCHMANN',(SELECT contratista FROM vehiculos WHERE placa='SQB119' LIMIT 1),'SQB119','21234 21256','FLEISCHMANN','PEREIRA - DOSQUEBRADAS','JUAN DIEGO FRANCO VERGARA',1,
   1,0,'-',
   5338794,
   (SELECT precio FROM precios_fletes WHERE lista_id='FLEISCHMANN' AND UPPER(poblacion)=UPPER('PEREIRA - DOSQUEBRADAS') LIMIT 1) + 0,
   55,NULL,'TYM');

/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT fecha, placa, contratista, auxiliares, precio, valor_adicional_negociacion, proveedor
FROM fletes
WHERE fecha = '2026-11-19'
  AND proveedor IN ('ALPINA','FLEISCHMANN')
ORDER BY proveedor, placa;
