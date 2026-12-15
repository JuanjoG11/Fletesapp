/* ==========================================================
   MÓDULO: PLANTILLA SEMANAL DE RUTAS
   Archivo: js/modules/plantilla_semanal.js

   Funcionalidad:
   - Rutas predeterminadas por día de la semana (Lunes–Sábado)
   - Panel en programacion.html que muestra las rutas del día
   - Clic en una ruta → autocompleta el formulario de programación
   ========================================================== */

'use strict';

/* ----------------------------------------------------------
   PLANTILLA SEMANAL
   Estructura de cada ruta:
   { placa, conductor, zona, poblacion, auxiliar1, auxiliar2 }
   ---------------------------------------------------------- */
const PLANTILLA_SEMANAL = {

    Lunes: [
        { placa:'SYU652', conductor:'JOHAN ECHEVERRY',    zona:'9552',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MANUEL ALEJANDRO RAMIREZ OVALLE',         auxiliar2:'' },
        { placa:'WFR160', conductor:'LEANDRO LOPEZ',      zona:'9553',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'CARLOS ALBERTO JIMENEZ JACOME',           auxiliar2:'' },
        { placa:'EYX091', conductor:'CAMILO COCOMA',      zona:'9554',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JHONNY LOPEZ',                            auxiliar2:'' },
        { placa:'SPU120', conductor:'OSWALDO IBARRA',     zona:'9555',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JUAN ALEJANDRO FRANCO MARIN',             auxiliar2:'' },
        { placa:'TRK507', conductor:'MIGUEL GONZALES',    zona:'9556',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MILTON GILMER OSORIO CALLE',              auxiliar2:'' },
        { placa:'WEP384', conductor:'YOFER LOPEZ',        zona:'9557',         poblacion:'QUINCHIA',                  auxiliar1:'JUAN MANUEL DELGADO NARVAEZ',             auxiliar2:'' },
        { placa:'TJR835', conductor:'JORGE RIVILLAS',     zona:'9559',         poblacion:'CHINCHINA',                 auxiliar1:'BRANDON STEVEN GIL BAEZ',                 auxiliar2:'JAIDER ANTONIO MARTINEZ PALACIOS' },

        { placa:'WFV015', conductor:'YONI VALENCIA',      zona:'9601',         poblacion:'ARMENIA',                   auxiliar1:'YEISON DAVID RENDON SOTO',                auxiliar2:'' },
        { placa:'TRL186', conductor:'OSCAR RESTREPO',     zona:'9602',         poblacion:'ARMENIA',                   auxiliar1:'YERFREY FLOWER',                          auxiliar2:'SAMUEL ANDRES ARIAS ARCILA' },
        { placa:'LJS051', conductor:'ANDRES GOMEZ',       zona:'9603',         poblacion:'ARMENIA',                   auxiliar1:'JUAN JOSE CONTRERAS HERNANDEZ',           auxiliar2:'JHON STIVEN UTIMA GRAJALES' },
        { placa:'SXF257', conductor:'FABIO RUIZ',         zona:'9604',         poblacion:'QUIMBAYA',                  auxiliar1:'JOSE ALEXANDER CONSTAIN PERLAZA',         auxiliar2:'' },
        { placa:'WLS478', conductor:'HUMBERTO RINCON',    zona:'9605',         poblacion:'GENOVA',                    auxiliar1:'CHRISTIAN DAVID CAICEDO MONTAÑO',         auxiliar2:'' },
        { placa:'WHM896', conductor:'ALEXANDER CUELLAR',  zona:'9606',         poblacion:'CAIMO BARCELONA',           auxiliar1:'JHON WILSON GIRALDO CARVAJAL',            auxiliar2:'' },

        { placa:'SMO183', conductor:'GABRIEL PEREZ',      zona:'9453',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JUAN DAVID QUINTERO GRAJALES',            auxiliar2:'' },
        { placa:'VZD334', conductor:'JULIAN CUELLAR',     zona:'9454',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'QUEBIN ANDRES LOTERO ZAPATA',             auxiliar2:'' },
        { placa:'TMZ674', conductor:'RICARDO LOPEZ',      zona:'9455',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JHON FREDY MORENO',                       auxiliar2:'' },
        { placa:'SPQ814', conductor:'CARLOS VELASCO',     zona:'9456',         poblacion:'SANTA ROSA',                auxiliar1:'GERMAN GALVEZ CORTES',                    auxiliar2:'' },
        { placa:'WHN317', conductor:'HUMBERTO PARRA',     zona:'9457',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JUAN ESTEBAN GALLEGO DIEZ',               auxiliar2:'' },
        { placa:'PEK019', conductor:'MIGUEL TABARES',     zona:'9458',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'CRISTIAN GIRALDO',                        auxiliar2:'' },
        { placa:'TTL256', conductor:'ANDRES QUINTERO',    zona:'9459',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'PABLO ELIECER RAMIREZ VARGAS',            auxiliar2:'' },
        { placa:'WLC133', conductor:'GABRIEL PEREZ',      zona:'9460',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'SANTIAGO HENAO MORALES',                  auxiliar2:'MARLON MOISES MURILLO RAMIREZ' },
        { placa:'TNH494', conductor:'ADALBERTO MEJIA',    zona:'9461',         poblacion:'CARTAGO',                   auxiliar1:'OSCAR MAURICIO RESTREPO MORENO',          auxiliar2:'' },
        { placa:'EQY944', conductor:'GOBER CRISTANCHO',   zona:'7004',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'BRAHIAN STIVEN VALENCIA IGLESIAS',        auxiliar2:'' },

        { placa:'WTN748', conductor:'DIEGO RATIVA',       zona:'7005',         poblacion:'EL AGUILA',                 auxiliar1:'ARBEY DE JESUS LARGO LARGO',              auxiliar2:'' },
        { placa:'LJS051', conductor:'ANDRES GOMEZ',       zona:'7006',         poblacion:'PUEBLO RICO',               auxiliar1:'ROVINSON TORRES RIVERA',                  auxiliar2:'' },
        { placa:'JVM223', conductor:'WILMAR CARDONA',     zona:'7007',         poblacion:'GUATICA ANSERMA',           auxiliar1:'LUIS CARLOS CADAVID RESTREPO',            auxiliar2:'SAMUEL ANDRES ARIAS ARCILA' },

        { placa:'SQB119', conductor:'CARLOS CASTAÑO',     zona:'FLEISCHMANN',  poblacion:'FLEISCHMANN S/ROSA-D/BRADAS', auxiliar1:'DIEGO FRANCO',                         auxiliar2:'' },

        { placa:'EYX091', conductor:'RICARDO PINEDA',    zona:'9558 F',       poblacion:'ARANZAZU FILADELFIA',       auxiliar1:'JOHN EDWAR ZAPATA ACEVEDO',               auxiliar2:'YESID PATIÑO' },
        { placa:'TMZ674', conductor:'RICARDO LOPEZ',     zona:'9455TSS',      poblacion:'PEREIRA',                   auxiliar1:'',                                        auxiliar2:'' },
        { placa:'WFV015', conductor:'YONI VALENCIA',     zona:'9457TSS',      poblacion:'PEREIRA',                   auxiliar1:'',                                        auxiliar2:'' },
    ],

    Martes: [
        { placa:'SYU652', conductor:'JOHAN ECHEVERRY',    zona:'9552',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MANUEL ALEJANDRO RAMIREZ OVALLE',         auxiliar2:'' },
        { placa:'WFR160', conductor:'LEANDRO LOPEZ',      zona:'9553',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'CARLOS ALBERTO JIMENEZ JACOME',           auxiliar2:'' },
        { placa:'EYX091', conductor:'CAMILO COCOMA',      zona:'9554',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JHONNY LOPEZ',                            auxiliar2:'' },
        { placa:'SPU120', conductor:'OSWALDO IBARRA',     zona:'9555',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JUAN ALEJANDRO FRANCO MARIN',             auxiliar2:'' },
        { placa:'TRK507', conductor:'MIGUEL GONZALES',    zona:'9556',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MILTON GILMER OSORIO CALLE',              auxiliar2:'' },
        { placa:'WEP384', conductor:'YOFER LOPEZ',        zona:'9557',         poblacion:'SUPIA',                     auxiliar1:'JUAN MANUEL DELGADO NARVAEZ',             auxiliar2:'EDWAR GIL' },
        { placa:'TJR835', conductor:'JORGE RIVILLAS',     zona:'9559',         poblacion:'CHINCHINA',                 auxiliar1:'BRANDON STEVEN GIL BAEZ',                 auxiliar2:'JAIDER ANTONIO MARTINEZ PALACIOS' },

        { placa:'WFV015', conductor:'YONI VALENCIA',      zona:'9601',         poblacion:'ARMENIA',                   auxiliar1:'YEISON DAVID RENDON SOTO',                auxiliar2:'JUAN DAVID RICO SANCHEZ' },
        { placa:'TRL186', conductor:'OSCAR RESTREPO',     zona:'9602',         poblacion:'ARMENIA',                   auxiliar1:'YERFREY FLOWER',                          auxiliar2:'YESID PATIÑO' },
        { placa:'LJS051', conductor:'ANDRES GOMEZ',       zona:'9603',         poblacion:'CALARCA',                   auxiliar1:'JUAN JOSE CONTRERAS HERNANDEZ',           auxiliar2:'JHON STIVEN UTIMA GRAJALES' },
        { placa:'SXF257', conductor:'FABIO RUIZ',         zona:'9604',         poblacion:'MONTENEGRO PTAPAO',         auxiliar1:'CESAR AUGUSTO CASTILLO LONDOÑO',          auxiliar2:'MICHAEL STEVEN HENAO RODRIGUEZ' },
        { placa:'WLS478', conductor:'HUMBERTO RINCON',    zona:'9605',         poblacion:'TEBAIDA',                   auxiliar1:'CHRISTIAN DAVID CAICEDO MONTAÑO',         auxiliar2:'' },
        { placa:'WHM896', conductor:'ALEXANDER CUELLAR',  zona:'9606',         poblacion:'CIRCASIA',                  auxiliar1:'JHON WILSON GIRALDO CARVAJAL',            auxiliar2:'' },

        { placa:'SMO183', conductor:'GABRIEL PEREZ',      zona:'9453',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JUAN DAVID QUINTERO GRAJALES',            auxiliar2:'' },
        { placa:'VZD334', conductor:'JULIAN CUELLAR',     zona:'9454',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'QUEBIN ANDRES LOTERO ZAPATA',             auxiliar2:'' },
        { placa:'TMZ674', conductor:'RICARDO LOPEZ',      zona:'9455',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JHON FREDY MORENO',                       auxiliar2:'' },
        { placa:'SPQ814', conductor:'CARLOS VELASCO',     zona:'9456',         poblacion:'SANTA ROSA',                auxiliar1:'GERMAN GALVEZ CORTES',                    auxiliar2:'' },
        { placa:'WHN317', conductor:'HUMBERTO PARRA',     zona:'9457',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JUAN ESTEBAN GALLEGO DIEZ',               auxiliar2:'' },
        { placa:'PEK019', conductor:'MIGUEL TABARES',     zona:'9458',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'CRISTIAN GIRALDO',                        auxiliar2:'' },
        { placa:'TTL256', conductor:'ANDRES QUINTERO',    zona:'9459',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'PABLO ELIECER RAMIREZ VARGAS',            auxiliar2:'ABRAHAN ALBERTO RIOS RAMIREZ' },
        { placa:'WLC133', conductor:'GABRIEL PEREZ',      zona:'9460',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'SANTIAGO HENAO MORALES',                  auxiliar2:'MARLON MOISES MURILLO RAMIREZ' },
        { placa:'TNH494', conductor:'ADALBERTO MEJIA',    zona:'9461',         poblacion:'CARTAGO',                   auxiliar1:'OSCAR MAURICIO RESTREPO MORENO',          auxiliar2:'' },
        { placa:'EQY944', conductor:'GOBER CRISTANCHO',   zona:'7004',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'BRAHIAN STIVEN VALENCIA IGLESIAS',        auxiliar2:'' },

        { placa:'WTN748', conductor:'DIEGO RATIVA',       zona:'7005',         poblacion:'ARGELIA EL CAIRO',          auxiliar1:'ARBEY DE JESUS LARGO LARGO',              auxiliar2:'' },
        { placa:'ERK303', conductor:'JORGE ALARCON',      zona:'7006',         poblacion:'SANTUARIO',                 auxiliar1:'ROVINSON TORRES RIVERA',                  auxiliar2:'ELKIN GARCIA OCAMPO' },
        { placa:'JVM223', conductor:'WILMAR CARDONA',     zona:'7007',         poblacion:'BELEN DE UMBRIA',           auxiliar1:'LUIS CARLOS CADAVID RESTREPO',            auxiliar2:'SAMUEL ANDRES ARIAS ARCILA' },

        { placa:'SQB119', conductor:'CARLOS CASTAÑO',     zona:'FLEISCHMANN',  poblacion:'ARMENIA',                   auxiliar1:'DIEGO FRANCO',                            auxiliar2:'' },
    ],

    Miercoles: [
        { placa:'SYU652', conductor:'JOHAN ECHEVERRY',    zona:'9552',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MANUEL ALEJANDRO RAMIREZ OVALLE',         auxiliar2:'' },
        { placa:'WFR160', conductor:'LEANDRO LOPEZ',      zona:'9553',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'CARLOS ALBERTO JIMENEZ JACOME',           auxiliar2:'' },
        { placa:'EYX091', conductor:'CAMILO COCOMA',      zona:'9554',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JHONNY LOPEZ',                            auxiliar2:'' },
        { placa:'SPU120', conductor:'OSWALDO IBARRA',     zona:'9555',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JUAN ALEJANDRO FRANCO MARIN',             auxiliar2:'' },
        { placa:'TRK507', conductor:'MIGUEL GONZALES',    zona:'9556',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MILTON GILMER OSORIO CALLE',              auxiliar2:'' },
        { placa:'WEP384', conductor:'YOFER LOPEZ',        zona:'9557',         poblacion:'MARMATO LA MERCED',         auxiliar1:'JUAN MANUEL DELGADO NARVAEZ',             auxiliar2:'CESAR AUGUSTO CASTILLO LONDOÑO' },
        { placa:'WGZ876', conductor:'RICARDO PINEDA',     zona:'9558',         poblacion:'AGUADAS PACORA',            auxiliar1:'JOHN EDWAR ZAPATA ACEVEDO',               auxiliar2:'YESID PATIÑO' },
        { placa:'TJR835', conductor:'JORGE RIVILLAS',     zona:'9559',         poblacion:'PALESTINA ARAUCA',          auxiliar1:'BRANDON STEVEN GIL BAEZ',                 auxiliar2:'JAIDER ANTONIO MARTINEZ PALACIOS' },

        { placa:'WFV015', conductor:'YONI VALENCIA',      zona:'9601',         poblacion:'ARMENIA',                   auxiliar1:'YEISON DAVID RENDON SOTO',                auxiliar2:'' },
        { placa:'TRL186', conductor:'OSCAR RESTREPO',     zona:'9602',         poblacion:'ARMENIA',                   auxiliar1:'YERFREY FLOWER',                          auxiliar2:'MICHAEL STEVEN HENAO RODRIGUEZ' },
        { placa:'LJS051', conductor:'ANDRES GOMEZ',       zona:'9603',         poblacion:'ARMENIA',                   auxiliar1:'JUAN JOSE CONTRERAS HERNANDEZ',           auxiliar2:'JHON STIVEN UTIMA GRAJALES' },
        { placa:'SXF257', conductor:'FABIO RUIZ',         zona:'9604',         poblacion:'QUIMBAYA',                  auxiliar1:'JOSE ALEXANDER CONSTAIN PERLAZA',         auxiliar2:'' },
        { placa:'WLS478', conductor:'HUMBERTO RINCON',    zona:'9605',         poblacion:'CORDOBA PIJAO BVISTA',      auxiliar1:'CHRISTIAN DAVID CAICEDO MONTAÑO',         auxiliar2:'' },
        { placa:'WHM896', conductor:'ALEXANDER CUELLAR',  zona:'9606 9600',    poblacion:'SALENTO',                   auxiliar1:'JHON WILSON GIRALDO CARVAJAL',            auxiliar2:'' },

        { placa:'SMO183', conductor:'GABRIEL PEREZ',      zona:'9453',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JUAN DAVID QUINTERO GRAJALES',            auxiliar2:'' },
        { placa:'VZD334', conductor:'JULIAN CUELLAR',     zona:'9454',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'QUEBIN ANDRES LOTERO ZAPATA',             auxiliar2:'' },
        { placa:'TMZ674', conductor:'RICARDO LOPEZ',      zona:'9455',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JHON FREDY MORENO',                       auxiliar2:'' },
        { placa:'SPQ814', conductor:'CARLOS VELASCO',     zona:'9456',         poblacion:'SANTA ROSA',                auxiliar1:'GERMAN GALVEZ CORTES',                    auxiliar2:'' },
        { placa:'WHN317', conductor:'HUMBERTO PARRA',     zona:'9457',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JUAN ESTEBAN GALLEGO DIEZ',               auxiliar2:'' },
        { placa:'PEK019', conductor:'MIGUEL TABARES',     zona:'9458',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'CRISTIAN GIRALDO',                        auxiliar2:'' },
        { placa:'TTL256', conductor:'ANDRES QUINTERO',    zona:'9459',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'PABLO ELIECER RAMIREZ VARGAS',            auxiliar2:'' },
        { placa:'WLC133', conductor:'GABRIEL PEREZ',      zona:'9460',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'MARLON MOISES MURILLO RAMIREZ',           auxiliar2:'ABRAHAN ALBERTO RIOS RAMIREZ' },
        { placa:'TNH494', conductor:'ADALBERTO MEJIA',    zona:'9461',         poblacion:'CARTAGO',                   auxiliar1:'OSCAR MAURICIO RESTREPO MORENO',          auxiliar2:'' },
        { placa:'EQY944', conductor:'GOBER CRISTANCHO',   zona:'7004',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'BRAHIAN STIVEN VALENCIA IGLESIAS',        auxiliar2:'' },

        { placa:'WTN748', conductor:'DIEGO RATIVA',       zona:'7005',         poblacion:'ANSERMA NUEVO 2T',          auxiliar1:'ARBEY DE JESUS LARGO LARGO',              auxiliar2:'' },
        { placa:'ERK303', conductor:'JORGE ALARCON',      zona:'7006',         poblacion:'BALBOA LA CELIA',           auxiliar1:'ROVINSON TORRES RIVERA',                  auxiliar2:'ELKIN GARCIA OCAMPO' },
        { placa:'JVM223', conductor:'WILMAR CARDONA',     zona:'7007 9451',    poblacion:'ANSERMA',                   auxiliar1:'LUIS CARLOS CADAVID RESTREPO',            auxiliar2:'SAMUEL ANDRES ARIAS ARCILA' },

        { placa:'TRF860', conductor:'ALBERTO',            zona:'FLEISCHMANN',  poblacion:'CARTAGO 2T',                auxiliar1:'JULIAN RODRIGUEZ',                        auxiliar2:'' },
        { placa:'SQB119', conductor:'CARLOS CASTAÑO',     zona:'FLEISCHMANN',  poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'DIEGO FRANCO',                            auxiliar2:'' },
    ],

    Jueves: [
        { placa:'SYU652', conductor:'JOHAN ECHEVERRY',    zona:'9552',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MANUEL ALEJANDRO RAMIREZ OVALLE',         auxiliar2:'' },
        { placa:'WFR160', conductor:'LEANDRO LOPEZ',      zona:'9553',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'CARLOS ALBERTO JIMENEZ JACOME',           auxiliar2:'' },
        { placa:'EYX091', conductor:'CAMILO COCOMA',      zona:'9554',         poblacion:'NEIRA',                     auxiliar1:'JHONNY LOPEZ',                            auxiliar2:'' },
        { placa:'SPU120', conductor:'OSWALDO IBARRA',     zona:'9555',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JUAN ALEJANDRO FRANCO MARIN',             auxiliar2:'' },
        { placa:'TRK507', conductor:'MIGUEL GONZALES',    zona:'9556',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MILTON GILMER OSORIO CALLE',              auxiliar2:'' },
        { placa:'WEP384', conductor:'YOFER LOPEZ',        zona:'9557',         poblacion:'RIOSUCIO',                  auxiliar1:'JUAN MANUEL DELGADO NARVAEZ',             auxiliar2:'CESAR AUGUSTO CASTILLO LONDOÑO' },
        { placa:'TJR835', conductor:'JORGE RIVILLAS',     zona:'9559',         poblacion:'RDA S JOSE BELALCAZAR',     auxiliar1:'BRANDON STEVEN GIL BAEZ',                 auxiliar2:'JAIDER ANTONIO MARTINEZ PALACIOS' },

        { placa:'TUL630', conductor:'JUAN DAVID',         zona:'7008',         poblacion:'CALARCA',                   auxiliar1:'',                                        auxiliar2:'' },
        { placa:'WFV015', conductor:'YONI VALENCIA',      zona:'9601',         poblacion:'ARMENIA',                   auxiliar1:'YEISON DAVID RENDON SOTO',                auxiliar2:'' },
        { placa:'TRL186', conductor:'OSCAR RESTREPO',     zona:'9602',         poblacion:'ARMENIA',                   auxiliar1:'YERFREY FLOWER',                          auxiliar2:'MICHAEL STEVEN HENAO RODRIGUEZ' },
        { placa:'LJS051', conductor:'ANDRES GOMEZ',       zona:'9603',         poblacion:'ARMENIA',                   auxiliar1:'JUAN JOSE CONTRERAS HERNANDEZ',           auxiliar2:'' },
        { placa:'SXF257', conductor:'FABIO RUIZ',         zona:'9604',         poblacion:'ALCALA ULLOA',              auxiliar1:'JOSE ALEXANDER CONSTAIN PERLAZA',         auxiliar2:'' },
        { placa:'WLS478', conductor:'HUMBERTO RINCON',    zona:'9605',         poblacion:'CAICEDONIA',                auxiliar1:'CHRISTIAN DAVID CAICEDO MONTAÑO',         auxiliar2:'JHON STIVEN UTIMA GRAJALES' },
        { placa:'WHM896', conductor:'ALEXANDER CUELLAR',  zona:'9606 9600',    poblacion:'FILANDIA',                  auxiliar1:'JHON WILSON GIRALDO CARVAJAL',            auxiliar2:'' },

        { placa:'SMO183', conductor:'GABRIEL PEREZ',      zona:'9453',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JUAN DAVID QUINTERO GRAJALES',            auxiliar2:'' },
        { placa:'VZD334', conductor:'JULIAN CUELLAR',     zona:'9454',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'QUEBIN ANDRES LOTERO ZAPATA',             auxiliar2:'' },
        { placa:'TMZ674', conductor:'RICARDO LOPEZ',      zona:'9455',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JHON FREDY MORENO',                       auxiliar2:'' },
        { placa:'SPQ814', conductor:'CARLOS VELASCO',     zona:'9456',         poblacion:'SANTA ROSA',                auxiliar1:'GERMAN GALVEZ CORTES',                    auxiliar2:'' },
        { placa:'WHN317', conductor:'HUMBERTO PARRA',     zona:'9457',         poblacion:'ARABIA ALTAGRACIA',         auxiliar1:'JUAN ESTEBAN GALLEGO DIEZ',               auxiliar2:'' },
        { placa:'PEK019', conductor:'MIGUEL TABARES',     zona:'9458',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'CRISTIAN GIRALDO',                        auxiliar2:'' },
        { placa:'TTL256', conductor:'ANDRES QUINTERO',    zona:'9459',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'PABLO ELIECER RAMIREZ VARGAS',            auxiliar2:'' },
        { placa:'WLC133', conductor:'GABRIEL PEREZ',      zona:'9460',         poblacion:'PEREIRA',                   auxiliar1:'SANTIAGO HENAO MORALES',                  auxiliar2:'MARLON MOISES MURILLO RAMIREZ' },
        { placa:'TNH494', conductor:'ADALBERTO MEJIA',    zona:'9461',         poblacion:'CARTAGO',                   auxiliar1:'OSCAR MAURICIO RESTREPO MORENO',          auxiliar2:'' },
        { placa:'EQY944', conductor:'GOBER CRISTANCHO',   zona:'7004',         poblacion:'MARSELLA',                  auxiliar1:'BRAHIAN STIVEN VALENCIA IGLESIAS',        auxiliar2:'ABRAHAN ALBERTO RIOS RAMIREZ' },

        { placa:'WTN748', conductor:'DIEGO RATIVA',       zona:'7005',         poblacion:'CARTAGO 2T',                auxiliar1:'ARBEY DE JESUS LARGO LARGO',              auxiliar2:'' },
        { placa:'ERK303', conductor:'JORGE ALARCON',      zona:'7006',         poblacion:'APIA',                      auxiliar1:'ROVINSON TORRES RIVERA',                  auxiliar2:'ELKIN GARCIA OCAMPO' },
        { placa:'JVM223', conductor:'WILMAR CARDONA',     zona:'7007 9451',    poblacion:'VITERBO',                   auxiliar1:'LUIS CARLOS CADAVID RESTREPO',            auxiliar2:'SAMUEL ANDRES ARIAS ARCILA' },

        { placa:'SQB119', conductor:'CARLOS CASTAÑO',     zona:'FLEISCHMANN',  poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'DIEGO FRANCO',                            auxiliar2:'' },
    ],

    Viernes: [
        { placa:'SYU652', conductor:'JOHAN ECHEVERRY',    zona:'9552',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MANUEL ALEJANDRO RAMIREZ OVALLE',         auxiliar2:'' },
        { placa:'WFR160', conductor:'LEANDRO LOPEZ',      zona:'9553',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'CARLOS ALBERTO JIMENEZ JACOME',           auxiliar2:'' },
        { placa:'EYX091', conductor:'CAMILO COCOMA',      zona:'9554',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JHONNY LOPEZ',                            auxiliar2:'' },
        { placa:'SPU120', conductor:'OSWALDO IBARRA',     zona:'9555',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JUAN ALEJANDRO FRANCO MARIN',             auxiliar2:'' },
        { placa:'TRK507', conductor:'MIGUEL GONZALES',    zona:'9556',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MILTON GILMER OSORIO CALLE',              auxiliar2:'' },
        { placa:'WEP384', conductor:'YOFER LOPEZ',        zona:'9557',         poblacion:'IRRA LA FELISA VER RIOSUCIO', auxiliar1:'JUAN MANUEL DELGADO NARVAEZ',           auxiliar2:'' },
        { placa:'WGZ876', conductor:'RICARDO PINEDA',     zona:'9558',         poblacion:'PACORA SALAMINA',           auxiliar1:'JOHN EDWAR ZAPATA ACEVEDO',               auxiliar2:'YESID PATIÑO' },
        { placa:'TJR835', conductor:'JORGE RIVILLAS',     zona:'9559',         poblacion:'CHINCHINA',                 auxiliar1:'BRANDON STEVEN GIL BAEZ',                 auxiliar2:'JAIDER ANTONIO MARTINEZ PALACIOS' },
        { placa:'TUL630', conductor:'JUAN DAVID',         zona:'7002',         poblacion:'CHINCHINA',                 auxiliar1:'',                                        auxiliar2:'' },

        { placa:'WFV015', conductor:'YONNI VALENCIA',     zona:'9601',         poblacion:'ARMENIA',                   auxiliar1:'YEISON DAVID RENDON SOTO',                auxiliar2:'' },
        { placa:'TRL186', conductor:'OSCAR RESTREPO',     zona:'9602',         poblacion:'ARMENIA',                   auxiliar1:'YERFREY FLOWER',                          auxiliar2:'' },
        { placa:'LJS051', conductor:'ANDRES GOMEZ',       zona:'9603',         poblacion:'CALARCA',                   auxiliar1:'JUAN JOSE CONTRERAS HERNANDEZ',           auxiliar2:'' },
        { placa:'SXF257', conductor:'FABIO RUIZ',         zona:'9604',         poblacion:'MONTENEGRO PTAPAO',         auxiliar1:'JOSE ALEXANDER CONSTAIN PERLAZA',         auxiliar2:'' },
        { placa:'WLS478', conductor:'HUMBERTO RINCON',    zona:'9605 7010',    poblacion:'TEBAIDA',                   auxiliar1:'CHRISTIAN DAVID CAICEDO MONTAÑO',         auxiliar2:'JUAN DAVID RICO SANCHEZ' },
        { placa:'WHM896', conductor:'ALEXANDER CUELLAR',  zona:'9606 9600',    poblacion:'CIRCASIA',                  auxiliar1:'JHON WILSON GIRALDO CARVAJAL',            auxiliar2:'' },

        { placa:'SMO183', conductor:'GABRIEL PEREZ',      zona:'9453',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JUAN DAVID QUINTERO GRAJALES',            auxiliar2:'' },
        { placa:'VZD334', conductor:'JULIAN CUELLAR',     zona:'9454',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'QUEBIN ANDRES LOTERO ZAPATA',             auxiliar2:'' },
        { placa:'TMZ674', conductor:'RICARDO LOPEZ',      zona:'9455',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'SANTIAGO VELASQUEZ',                      auxiliar2:'' },
        { placa:'SPQ814', conductor:'CARLOS VELASCO',     zona:'9456',         poblacion:'SANTA ROSA',                auxiliar1:'GERMAN GALVEZ CORTES',                    auxiliar2:'' },
        { placa:'WHN317', conductor:'HUMBERTO PARRA',     zona:'9457',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JUAN ESTEBAN GALLEGO DIEZ',               auxiliar2:'' },
        { placa:'PEK019', conductor:'MIGUEL TABARES',     zona:'9458',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'CRISTIAN GIRALDO',                        auxiliar2:'' },
        { placa:'TTL256', conductor:'ANDRES QUINTERO',    zona:'9459',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'PABLO ELIECER RAMIREZ VARGAS',            auxiliar2:'' },
        { placa:'WLC133', conductor:'GABRIEL PEREZ',      zona:'9460',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'MICHAEL STEVEN HENAO RODRIGUEZ',          auxiliar2:'ABRAHAN ALBERTO RIOS RAMIREZ' },
        { placa:'TNH494', conductor:'ADALBERTO MEJIA',    zona:'9461',         poblacion:'CARTAGO',                   auxiliar1:'OSCAR MAURICIO RESTREPO MORENO',          auxiliar2:'' },
        { placa:'EQY944', conductor:'GOBER CRISTANCHO',   zona:'7004',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'BRAHIAN STIVEN VALENCIA IGLESIAS',        auxiliar2:'' },

        { placa:'WTN748', conductor:'DIEGO RATIVA',       zona:'7005',         poblacion:'CARTAGO 2T',                auxiliar1:'ARBEY DE JESUS LARGO LARGO',              auxiliar2:'' },
        { placa:'ERK303', conductor:'JORGE ALARCON',      zona:'7006',         poblacion:'LA VIRGINIA',               auxiliar1:'ROVINSON TORRES RIVERA',                  auxiliar2:'ELKIN GARCIA OCAMPO' },
        { placa:'JVM223', conductor:'WILMAR CARDONA',     zona:'7007 9451',    poblacion:'MISTRATO',                  auxiliar1:'LUIS CARLOS CADAVID RESTREPO',            auxiliar2:'SAMUEL ANDRES ARIAS ARCILA' },

        { placa:'SQB119', conductor:'CARLOS CASTAÑO',     zona:'FLEISCHMANN',  poblacion:'ARMENIA',                   auxiliar1:'DIEGO FRANCO',                            auxiliar2:'' },
    ],

    Sabado: [
        { placa:'SYU652', conductor:'JOHAN ECHEVERRY',    zona:'9552',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MANUEL ALEJANDRO RAMIREZ OVALLE',         auxiliar2:'' },
        { placa:'WFR160', conductor:'LEANDRO LOPEZ',      zona:'9553',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'CARLOS ALBERTO JIMENEZ JACOME',           auxiliar2:'MICHAEL STEVEN HENAO RODRIGUEZ' },
        { placa:'EYX091', conductor:'CAMILO COCOMA',      zona:'9554',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JHONNY LOPEZ',                            auxiliar2:'' },
        { placa:'SPU120', conductor:'OSWALDO IBARRA',     zona:'9555',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'JUAN ALEJANDRO FRANCO MARIN',             auxiliar2:'' },
        { placa:'TRK507', conductor:'MIGUEL GONZALES',    zona:'9556',         poblacion:'MANIZALES VILLAMARIA',      auxiliar1:'MILTON GILMER OSORIO CALLE',              auxiliar2:'' },
        { placa:'WEP384', conductor:'YOFER LOPEZ',        zona:'9557',         poblacion:'QUINCHIA',                  auxiliar1:'JUAN MANUEL DELGADO NARVAEZ',             auxiliar2:'' },
        { placa:'TJR835', conductor:'JORGE RIVILLAS',     zona:'9559',         poblacion:'CHINCHINA',                 auxiliar1:'BRANDON STEVEN GIL BAEZ',                 auxiliar2:'JAIDER ANTONIO MARTINEZ PALACIOS' },

        { placa:'WFV015', conductor:'YONI VALENCIA',      zona:'9601',         poblacion:'ARMENIA',                   auxiliar1:'YEISON DAVID RENDON SOTO',                auxiliar2:'' },
        { placa:'TRL186', conductor:'OSCAR RESTREPO',     zona:'9602',         poblacion:'ARMENIA',                   auxiliar1:'YERFREY FLOWER',                          auxiliar2:'SAMUEL ANDRES ARIAS ARCILA' },
        { placa:'LJS051', conductor:'ANDRES GOMEZ',       zona:'9603',         poblacion:'ARMENIA',                   auxiliar1:'JUAN JOSE CONTRERAS HERNANDEZ',           auxiliar2:'JHON STIVEN UTIMA GRAJALES' },
        { placa:'SXF257', conductor:'FABIO RUIZ',         zona:'9604',         poblacion:'QUIMBAYA',                  auxiliar1:'JOSE ALEXANDER CONSTAIN PERLAZA',         auxiliar2:'' },
        { placa:'WLS478', conductor:'HUMBERTO RINCON',    zona:'9605',         poblacion:'GENOVA',                    auxiliar1:'CHRISTIAN DAVID CAICEDO MONTAÑO',         auxiliar2:'' },
        { placa:'WHM896', conductor:'ALEXANDER CUELLAR',  zona:'9606',         poblacion:'CAIMO BARCELONA',           auxiliar1:'JHON WILSON GIRALDO CARVAJAL',            auxiliar2:'' },

        { placa:'SMO183', conductor:'GABRIEL PEREZ',      zona:'9453',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JUAN DAVID QUINTERO GRAJALES',            auxiliar2:'' },
        { placa:'VZD334', conductor:'JULIAN CUELLAR',     zona:'9454',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'QUEBIN ANDRES LOTERO ZAPATA',             auxiliar2:'' },
        { placa:'TMZ674', conductor:'RICARDO LOPEZ',      zona:'9455',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'JHON FREDY MORENO',                       auxiliar2:'' },
        { placa:'SPQ814', conductor:'CARLOS VELASCO',     zona:'9456',         poblacion:'SANTA ROSA',                auxiliar1:'GERMAN GALVEZ CORTES',                    auxiliar2:'' },
        { placa:'WHN317', conductor:'HUMBERTO PARRA',     zona:'9457',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'ESTEBAN GALLEGO',                         auxiliar2:'' },
        { placa:'PEK019', conductor:'MIGUEL TABARES',     zona:'9458',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'CRISTIAN GIRALDO',                        auxiliar2:'' },
        { placa:'TTL256', conductor:'ANDRES QUINTERO',    zona:'9459',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'PABLO ELIECER RAMIREZ VARGAS',            auxiliar2:'' },
        { placa:'WLC133', conductor:'GABRIEL PEREZ',      zona:'9460',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'SANTIAGO HENAO MORALES',                  auxiliar2:'MARLON MOISES MURILLO RAMIREZ' },
        { placa:'TNH494', conductor:'ADALBERTO MEJIA',    zona:'9461',         poblacion:'CARTAGO',                   auxiliar1:'OSCAR MAURICIO RESTREPO MORENO',          auxiliar2:'' },
        { placa:'EQY944', conductor:'GOBER CRISTANCHO',   zona:'7004',         poblacion:'PEREIRA - DOSQUEBRADAS',    auxiliar1:'BRAHIAN STIVEN VALENCIA IGLESIAS',        auxiliar2:'' },

        { placa:'WTN748', conductor:'DIEGO RATIVA',       zona:'7005',         poblacion:'EL AGUILA',                 auxiliar1:'ARBEY DE JESUS LARGO LARGO',              auxiliar2:'' },
        { placa:'LJS051', conductor:'ANDRES GOMEZ',       zona:'7006',         poblacion:'PUEBLO RICO',               auxiliar1:'ROVINSON TORRES RIVERA',                  auxiliar2:'' },
        { placa:'JVM223', conductor:'WILMAR CARDONA',     zona:'7007',         poblacion:'GUATICA ANSERMA',           auxiliar1:'LUIS CARLOS CADAVID RESTREPO',            auxiliar2:'SAMUEL ANDRES ARIAS ARCILA' },

        { placa:'SQB119', conductor:'CARLOS CASTAÑO',     zona:'FLEISCHMANN',  poblacion:'FLEISCHMANN S/ROSA-D/BRADAS', auxiliar1:'DIEGO FRANCO',                         auxiliar2:'' },
    ]
};

/* ----------------------------------------------------------
   FUNCIÓN PRINCIPAL: renderizar el panel de plantilla
   ---------------------------------------------------------- */
function renderPlantillaDia(dia) {
    var panel = document.getElementById('ps-plantilla-panel');
    var body  = document.getElementById('ps-plantilla-body');
    if (!panel || !body) return;

    if (!dia) { panel.style.display = 'none'; return; }

    var rutas = PLANTILLA_SEMANAL[dia];
    if (!rutas || rutas.length === 0) {
        panel.style.display = 'none';
        return;
    }

    panel.style.display = 'block';

    // Leer las programaciones ya creadas para marcar las que ya están
    var yaCreadas = _placasYaProgramadas();

    body.innerHTML = rutas.map(function(r, i) {
        var esFleischmann = (r.zona === 'FLEISCHMANN');
        var proveedor = esFleischmann ? 'FLEISCHMANN' : 'ALPINA';
        var yaProgram = yaCreadas.has(r.placa + '|' + r.zona);

        var rowClass = yaProgram ? 'ps-row ps-row-done' : 'ps-row';
        var btnHtml = yaProgram
            ? '<span class="ps-badge-done"><i class="ri-checkbox-circle-fill"></i> Programada</span>'
            : '<button class="ps-btn-cargar" onclick="cargarRutaEnFormulario(' + i + ',\'' + dia + '\')">'
              + '<i class="ri-arrow-right-circle-line"></i> Cargar'
              + '</button>';

        var aux2Html = r.auxiliar2
            ? '<span style="display:block;font-size:0.68rem;color:var(--text-muted);margin-top:2px;">+ ' + r.auxiliar2 + '</span>'
            : '';

        return '<tr class="' + rowClass + '" id="ps-row-' + i + '">'
            + '<td><span class="ps-placa">' + r.placa + '</span></td>'
            + '<td style="font-size:0.8rem;font-weight:600;">' + r.conductor + '</td>'
            + '<td><span class="ps-zona-chip ' + (esFleischmann ? 'ps-zona-fl' : '') + '">' + r.zona + '</span></td>'
            + '<td style="font-size:0.8rem;">' + r.poblacion + '</td>'
            + '<td style="font-size:0.78rem;">' + (r.auxiliar1 || '<span style="opacity:.4;">—</span>')
            +     aux2Html + '</td>'
            + '<td>' + btnHtml + '</td>'
            + '</tr>';
    }).join('');

    // Actualizar contador
    var total      = rutas.length;
    var programadas = rutas.filter(function(r) { return yaCreadas.has(r.placa + '|' + r.zona); }).length;
    var el = document.getElementById('ps-plantilla-count');
    if (el) el.textContent = programadas + ' / ' + total + ' programadas';
}
window.renderPlantillaDia = renderPlantillaDia;

/* ----------------------------------------------------------
   Obtener set de {placa|zona} ya programadas en el listado
   ---------------------------------------------------------- */
function _placasYaProgramadas() {
    var set = new Set();
    // Leer las filas de la tabla de programaciones creadas
    var rows = document.querySelectorAll('#pg-creadas-body tr[data-placa]');
    rows.forEach(function(tr) {
        var placa = tr.dataset.placa || '';
        var zona  = tr.dataset.zona  || '';
        if (placa) set.add(placa + '|' + zona);
    });
    return set;
}

/* ----------------------------------------------------------
   Cargar ruta en el formulario al hacer clic en "Cargar"
   ---------------------------------------------------------- */
function cargarRutaEnFormulario(idx, dia) {
    var rutas = PLANTILLA_SEMANAL[dia];
    if (!rutas || !rutas[idx]) return;
    var r = rutas[idx];

    var esFleischmann = (r.zona === 'FLEISCHMANN');
    var proveedor = esFleischmann ? 'FLEISCHMANN' : 'ALPINA';

    // ── Placa ──
    var elPlaca = document.getElementById('placa');
    if (elPlaca) {
        elPlaca.value = r.placa;
        elPlaca.dispatchEvent(new Event('input'));
    }

    // ── Conductor ──
    var elConductor = document.getElementById('contratista');
    if (elConductor) elConductor.value = r.conductor;

    // ── Proveedor ──
    var elProv = document.getElementById('proveedor');
    if (elProv) {
        elProv.value = proveedor;
        elProv.dispatchEvent(new Event('change'));
    }

    // ── Zona (tras un pequeño delay para que se rendericen los checkboxes) ──
    setTimeout(function() {
        // La zona puede ser múltiple (ej: "9606 9600") — marcar cada una
        var zonas = r.zona.split(' ').map(function(z){ return z.trim(); }).filter(Boolean);
        var container = document.getElementById('zona-container');
        if (container) {
            container.querySelectorAll('input[type="checkbox"]').forEach(function(cb) {
                cb.checked = zonas.indexOf(cb.value) !== -1;
            });
            // Disparar cambio para recalcular
            if (typeof calcularTotal === 'function') calcularTotal('');
        }
    }, 150);

    // ── Población ──
    setTimeout(function() {
        var elPob = document.getElementById('poblacion');
        if (elPob) {
            // Buscar la opción que coincida (parcial, case-insensitive)
            var opciones = Array.from(elPob.options);
            var match = opciones.find(function(o) {
                return o.text.toUpperCase().indexOf(r.poblacion.toUpperCase()) !== -1
                    || r.poblacion.toUpperCase().indexOf(o.text.toUpperCase()) !== -1;
            });
            if (match) {
                elPob.value = match.value;
            } else {
                // Si no hay match exacto, agregar la opción temporalmente
                var opt = document.createElement('option');
                opt.value = r.poblacion;
                opt.text  = r.poblacion;
                elPob.appendChild(opt);
                elPob.value = r.poblacion;
            }
            elPob.dispatchEvent(new Event('change'));
        }

        // ── Auxiliar 1 ──
        var elAux = document.getElementById('auxiliares');
        if (elAux && r.auxiliar1) {
            var optsAux = Array.from(elAux.options);
            var matchAux = optsAux.find(function(o) {
                return o.text.toUpperCase().trim() === r.auxiliar1.toUpperCase().trim();
            });
            if (matchAux) {
                elAux.value = matchAux.value;
            } else if (r.auxiliar1) {
                // Agregar dinámicamente si no existe
                var optA = document.createElement('option');
                optA.value = r.auxiliar1;
                optA.text  = r.auxiliar1;
                elAux.appendChild(optA);
                elAux.value = r.auxiliar1;
            }
            elAux.dispatchEvent(new Event('change'));
        }

        // ── Auxiliar 2 ──
        var elAux2 = document.getElementById('auxiliar2');
        if (elAux2) {
            if (r.auxiliar2) {
                var optsAux2 = Array.from(elAux2.options);
                var matchAux2 = optsAux2.find(function(o) {
                    return o.text.toUpperCase().trim() === r.auxiliar2.toUpperCase().trim();
                });
                if (matchAux2) {
                    elAux2.value = matchAux2.value;
                } else {
                    var optA2 = document.createElement('option');
                    optA2.value = r.auxiliar2;
                    optA2.text  = r.auxiliar2;
                    elAux2.appendChild(optA2);
                    elAux2.value = r.auxiliar2;
                }
                // Actualizar contador de auxiliares
                var elNoAux = document.getElementById('no_auxiliares');
                if (elNoAux) elNoAux.value = '2';
            } else {
                elAux2.value = '';
                var elNoAux = document.getElementById('no_auxiliares');
                if (elNoAux) elNoAux.value = '1';
            }
        }

        // Scroll suave al formulario
        var card = document.getElementById('card-admin');
        if (card) card.scrollIntoView({ behavior: 'smooth', block: 'start' });

        // Toast de confirmación
        if (typeof Swal !== 'undefined') {
            var toast = Swal.mixin({ toast:true, position:'top-end', showConfirmButton:false,
                timer:1800, background:'#1e293b', color:'#fff' });
            toast.fire({ icon:'success', title: r.placa + ' — ' + r.poblacion + ' cargado' });
        }

    }, 300);
}
window.cargarRutaEnFormulario = cargarRutaEnFormulario;

/* ----------------------------------------------------------
   Actualizar las marcas "Programada" cuando recarga la tabla
   ---------------------------------------------------------- */
function actualizarMarcasPlantilla() {
    var diaEl = document.getElementById('dia');
    if (!diaEl || !diaEl.value) return;
    renderPlantillaDia(diaEl.value);
}
window.actualizarMarcasPlantilla = actualizarMarcasPlantilla;
