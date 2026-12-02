const fs = require('fs');
const { normalizarAuxiliar } = require('./auxiliares_alpina_map');

// Mapa de contratistas por placa (tomado de app.js MAPA_CONTRATISTAS)
const MAPA_CONTRATISTAS = {
    "PEK019": "JOSE MIGUEL TABARES URIBE",
    "PEG541": "JORGE HERNAN RAMIREZ BUSTAMANTE",
    "EST067": "CARLOS ARTURO CAMPÍÑO",
    "TNH494": "ADALBERTO MEJIA AMARILES",
    "SPQ814": "CARLOS ALBERTO VELASCO MARIN",
    "ERK303": "ROSMIRA MEJIA AMARILES",
    "WHM896": "ALEXANDER CUELLAR ESCALANTE",
    "WHM317": "ANGIE GONZALEZ VASQUEZ",
    "SMH182": "ANDRES FELIPE QUINTERO PLAZA",
    "TTL256": "ANDRES FELIPE QUINTERO PLAZA",
    "TIJ795": "ANDRES FELIPE QUINTERO PLAZA",
    "SZD552": "ANDRES FELIPE QUINTERO PLAZA",
    "ZNN421": "ANDRES FELIPE QUINTERO PLAZA",
    "TMZ674": "RICARDO LOPEZ TORO",
    "WFV015": "DANIELA DIAZ LOPEZ",
    "SKP033": "DANIELA DIAZ LOPEZ",
    "TUL630": "DANIELA DIAZ LOPEZ",
    "ESU446": "ALEJANDRO PULGARIN RESTREPO",
    "XVI496": "CRISTIAN ANDRES GIRALDO GONZALEZ",
    "LUM993": "CRISTIAN ANDRES GIRALDO GONZALEZ",
    "EQY944": "GOVER CRISTANCHO VILLADA",
    "WTN748": "DIEGO ALEJANDRO RATIVA",
    "VZD334": "JULIAN CUELLAR",
    "WGZ876": "VALENTINA GUZMAN VALENCIA",
    "SRJ686": "VALENTINA GUZMAN VALENCIA",
    "SYU652": "VALENTINA GUZMAN VALENCIA",
    "SXF257": "ELIO FABIO RUIZ HINCAPIE",
    "WHN436": "JOHN MAURICIO DIAZ HIDALGO",
    "EYZ091": "CARLOS ANDRES GOMEZ",
    "KOL802": "ADOLFO ENRIQUE OSPINO TREJOS",
    "WHU866": "GERMAN AUGUSTO BERNAL HOLGUIN",
    "CRZ810": "BLANCA INES HIDALGO DE DIAZ",
    "EYY183": "RUBEN DARIO ESCOBAR DELGADO",
    "TRL186": "RUBEN DARIO ESCOBAR DELGADO",
    "TDY481": "JHON SANDRO ZULUAGA BARRERA",
    "WLL481": "DAVID RAMIREZ BUENO",
    "SQB119": "CARLOS ARTURO CASTAÑO CHALARCA",
    "EST392": "JHON FREDY SUAREZ MONTOYA",
    "WLC133": "GABRIEL EDUARDO PEREZ REDONDO",
    "SMO183": "GABRIEL EDUARDO PEREZ REDONDO",
    "SJT873": "JUAN CARLOS ARANGO QUINTERO",
    "VBP660": "CARLOS ALBERTO MOLINA HERNANDEZ",
    "SPO480": "HERNANDO MONTES VELASQUEZ",
    "WHM622": "CARLOS ARTURO VELEZ HERRERA",
    "WHM489": "GILBERTO ANDRES CARDONA HERRERA",
    "SWN905": "LEONARDO ECHEVERRY RAMIREZ",
    "PED694": "LUIS DENIS RAMIREZ CEVEDO",
    "WHM895": "JAIRO RIVILLAS AGUDELO",
    "ZNX985": "ABSALON GALVEZ GIL",
    "MAT480": "HELGUIN AGUIRRE",
    "WHM930": "JOSE ORLANDO OSORIO",
    "BCS450": "CRISTIAN DAVID ZULUAGA BUITRAGO",
    "SPU120": "ANGEL OSWALDO IBARRA DIAZ",
    "ZOC960": "WILSON LEMOS",
    "SQP463": "MAURICIO GIGANTE",
    "GAV540": "DANIELA MEILLY",
    "TAW611": "TRANS GIGANTE",
    "WDI215": "ALEXANDER GIGANTE",
    "SKT926": "JOSE MAURICIO PINZON",
    "ELV604": "DANIELA MEILLY",
    "TTX148": "JUAN CARLOS HENAO",
    "TLZ515": "WILIAM GIGANTE",
    "WDI370": "WILIAM GIGANTE",
    "WDI116": "WILMER GIGANTE",
    "WBL566": "MARIO GIGANTE",
    "TLY560": "DANIELA MEILLY",
    "SXP414": "YENNY HENAO",
    "SQD171": "JUAN CARLOS HENAO",
    "TLY775": "MARIO GIGANTE",
    "DQA454": "MARTHA E SALDARRIAGA",
    "ZMN804": "ALEJANDRO VARGAS LONDOÑO",
    "SLJ329": "JOHN FREDY GIRALDO CUERVO",
    "PEQ714": "EDILBERTO MARIN NIETO",
    "EST590": "FREDDY HUMBERTO GALLEGO JIMENEZ",
    "WPP948": "LILIANA GARCIA GUTIERRREZ",
    "TRS860": "GONZALO ALBERTO CONTRERAS AMAYA",
    "VIK442": "DANY ARCILA SALGADO",
    "GTU624": "LUIS FELIPE VALLEJO",
    "ZNN771": "AUGUSTO ARIAS OSORIO",
    "VDX363": "JOSE OSNIDIO MARIN GALVIS",
    "WEF511": "IVAN RICARDO VERGARA LOAIZA",
    "ESK522": "CESAR AUGUSTO TABARES CARDONA",
    "TJQ665": "ALBEIRO RODRIGUEZ",
    "JVM223": "WILMAR CARDONA",
    "WEP384": "YOFER LOPEZ",
    "TRK507": "MIGUEL GONZALES",
    "EYX091": "CAMILO COCOMA",
    "WFR160": "LEANDRO LOPEZ",
    "SXE499": "ANDRES",
    "TJX795": "ANDRES FELIPE QUINTERO PLAZA",
};

const data = `PLACA	CONDUCTOR	ZONAS	POBLACION	AUXILIAR	AUXILIAR	PEDIDOS	VALOR RUTA	PLANILLA AP	PEDIDOS	VALOR RUTA	PLANILLA FEP	FAC ADICIONALES AP/FEP	T PEDIDOS	T VALOR	OBSERVACIONES
SMH182	ANDRES QUINTERO	7002	CHINCHINA			1	 $ 10.134.885 					AP806845	1	 $ 10.134.885 	 VALOR DE FLETE $500.000 INCLUYE DESCARGUE 
SYU652	JOHAN ECHEVERRY	9552 F 7001 FLORIDA	MANIZALES VILLAMARIA	MANUEL RAMIREZ 		41	 $ 15.792.024 	25638TSS 25670 25688	1	 $ 42.319 		FEP1200229	42	 $ 15.834.343 	 ADICIONAL AL FLETE $150.000 ENTREGA DE SUPER VILLA 
WFR160	LEANDRO LOPEZ	9553 F TSS PARQUE/PRADERA	MANIZALES VILLAMARIA	CARLOS JIMENEZ	CESAR CASTILLO LONDOÑO	61	 $ 10.438.866 	25639TSS 25671				AP808910 AP808908	61	 $ 10.438.866 	 ADICIONAL $100.000 ENTREGA DE SUPER Y TSS 
EYX091	CAMILO COCOMA	9554 MERCAPLAZA F 	MANIZALES VILLAMARIA	JHONNY LOPEZ		60	 $ 12.146.153 	25672	4	 $ 300.788 	21250	AP808901 FEP1200226	64	 $ 12.446.941 	 EXTRA $60.000 
SPU120	OSWALDO	9555 F TSS	MANIZALES VILLAMARIA	JUAN ALEJANDRO FRANCO MARIN		46	 $ 7.563.260 	25641TSS 25673					46	 $ 7.563.260 	
TRK507	MIGUEL GONZALES	9556 9550 F	MANIZALES VILLAMARIA	MILTON GILMER OSORIO CALLE		34	 $ 9.013.005 	25687 25674	7	 $ 1.210.554 	21242 21251		41	 $ 10.223.559 	 ADICIONAL AL FLETE $100.000 ENTREGA DE SUPER EN CHINCHINA 
WEP384	YOFER LOPEZ	9557	MARMATO LA MERCED	JUAN MANUEL DELGADO NARVAEZ		30	 $ 12.588.132 	25675					30	 $ 12.588.132 	 EXTRA $60.000 
MAT480	ELKIN AGUIRRE	9559 F	PALESTINA ARAUCA	BRANDON STEVEN GIL BAEZ	JAIDER MARTINEZ	42	 $ 10.307.577 	25677	3	 $ 704.840 	21221		45	 $ 11.012.417 	
WFV015	YONI VALENCIA	7008	CALARCA			3	 $ 8.156.411 	25681					3	 $ 8.156.411 	 VALOR DE FLETE $500.000 INCLUYE DESCARGUE 
TJX795	ANDRES QUINTERO	9601 TSS	ARMENIA	YEISON DAVID RENDON SOTO		52	 $ 6.447.009 	25661TSS 25704					52	 $ 6.447.009 	
TRL186	OSCAR RESTREPO	9602 ÉXITO	ARMENIA	YERFREY FLOWER	SAMUEL ARIAS 	57	 $ 9.355.424 	25705				AP809053	57	 $ 9.355.424 	
EQY944	GOBER CRISTANCHO	9603 TSS	ARMENIA	JUAN JOSE CONTRERAS HERNANDEZ	ABRAHAM RIOS	51	 $ 7.844.034 	25624TSS 25663TSS					51	 $ 7.844.034 	
SXF257	FABIO RUIZ	9604 CANASTA TSS	QUIMBAYA	JOSE ALEXANDER CONSTAIN PERLAZA		35	 $ 9.028.962 	25664TSS 25707				AP810401	35	 $ 9.028.962 	
WLS478	HUMBERTO RINCON	9605 F	CORDOBA PIJAO BVISTA	CHRISTIAN DAVID CAICEDO MONTAÑO		34	 $ 9.538.669 	25683	7	 $ 1.236.861 	21248		41	 $ 10.775.530 	 ADICIONAL AL FLETE $100.000 ENTREGA DE NEGOCIACION 
WHM896	ALEXANDER CUELLAR	9606 9600 F	SALENTO	JHON WILSON GIRALDO CARVAJAL		30	 $ 8.450.425 	25680 25684	3	 $ 1.104.522 	21246		33	 $ 9.554.947 	
LUM993	ANDRES	9453TSS	PEREIRA - DOSQUEBRADAS	JUAN DAVID QUINTERO GRAJALES		39	 $ 5.722.662 	25652					39	 $ 5.722.662 	
SMO183	GABRIEL PEREZ	9453	PEREIRA - DOSQUEBRADAS	EDWAR GIL		57	 $ 7.259.393 	25695					57	 $ 7.259.393 	
VZD334	JULIAN CUELLAR	9454 F	PEREIRA - DOSQUEBRADAS	JUAN RICO		45	 $ 7.173.098 	25696	3	 $ 369.179 	21254		48	 $ 7.542.277 	
TUL630	JUAN DAVID	9455	PEREIRA - DOSQUEBRADAS	JHON FREDY MORENO		46	 $ 6.174.150 	25697					46	 $ 6.174.150 	EXTRA $60.000
SPQ814	CARLOS VELASCO	9456 7002 F	SANTA ROSA	GERMAN GALVEZ CORTES		45	 $ 8.580.328 	25698 25678	1	 $ 175.678 	21249		46	 $ 8.756.006 	
WHN317	HUMBERTO PARRA	9457 TSS	PEREIRA - DOSQUEBRADAS	MARLON MURILLO		56	 $ 9.804.915 	25656TSS 25699					56	 $ 9.804.915 	
PEK019	MIGUEL TABARES	9458 TSS	PEREIRA - DOSQUEBRADAS	CRISTIAN GIRALDO		53	 $ 7.857.468 	25657TSS 25700					53	 $ 7.857.468 	
TTL256	ANDRES QUINTERO	9459	PEREIRA - DOSQUEBRADAS	PABLO RAMIREZ		52	 $ 8.124.594 	25701					52	 $ 8.124.594 	
WLC133	GABRIEL PEREZ	9460	PEREIRA - DOSQUEBRADAS	SANTIAGO HENAO MORALES		82	 $ 9.754.022 	25702					82	 $ 9.754.022 	
TNH494	ADALBERTO MEJIA	9461	CARTAGO	OSCAR MAURICIO RESTREPO MORENO		50	 $ 10.176.328 	25703					50	 $ 10.176.328 	
SXE499	ANDRES	7004 F	PEREIRA - DOSQUEBRADAS	BRAHIAN STIVEN VALENCIA IGLESIAS		57	 $ 9.500.038 	25708					57	 $ 9.500.038 	
WTN748	DIEGO RATIVA	7005 F	ANSERMA NUEVO 2T	ARBEY DE JESUS LARGO LARGO		31	 $ 6.088.205 	25709	3	 $ 1.224.453 	21229		34	 $ 7.312.658 	
ERK303	JORGE ALARCON	7006 F	BALBOA LA CELIA	ROVINSON TORRES RIVERA		36	 $ 8.949.730 	25685	5	 $ 1.005.715 	21239		41	 $ 9.955.445 	
JVM223	WILMAR CARDONA	7007 9451 F	ANSERMA	LUIS CARLOS CADAVID RESTREPO	ELKIN GARCIA OCAMPO	55	 $ 17.877.347 	25686 25669	1	 $ 330.621 	21228		56	 $ 18.207.968 	
SQB119	CARLOS CASTAÑO	FLEISCHMANN	PEREIRA - DOSQUEBRADAS	DIEGO FRANCO					55	 $ 5.338.794 	21234 21256		55	 $ 5.338.794 	`;

const lines = data.trim().split('\n');

let sqlOutput = "/* ==========================================================\n" +
"   🚛 SCRIPT DE PROGRAMACIÓN: JUEVES 19 NOVIEMBRE 2026\n" +
"   ========================================================== */\n\n" +
"/* -------------------------------------------------\n" +
"   1️⃣  Eliminar los fletes del día (evita duplicados)\n" +
"   ------------------------------------------------- */\n" +
"DELETE FROM fletes\n" +
"WHERE fecha = '2026-11-19'\n" +
"  AND proveedor IN ('ALPINA','FLEISCHMANN');\n\n" +
"/* -------------------------------------------------\n" +
"   2️⃣  Insertar los fletes del 19-Nov-2026\n" +
"   ------------------------------------------------- */\n" +
"INSERT INTO fletes (\n" +
"    fecha, dia, proveedor, contratista, placa, no_planilla,\n" +
"    zona, poblacion, auxiliares, no_auxiliares,\n" +
"    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,\n" +
"    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social\n" +
")\n" +
"VALUES\n";

const values = [];

lines.slice(1).forEach((line, i) => {
    const cols = line.split('\t');
    while (cols.length < 16) cols.push('');

    const placa = cols[0].trim();
    if (!placa) return;

    const conductorExcel = cols[1].trim();
    // Usar el nombre completo del mapa; si no existe, usar lo que viene del Excel
    const conductor = MAPA_CONTRATISTAS[placa] || conductorExcel.toUpperCase();
    const zona = cols[2].trim();
    const poblacion = cols[3].trim();

    let proveedor = 'ALPINA';
    if (zona === 'FLEISCHMANN') {
        proveedor = 'FLEISCHMANN';
    }

    // Normalizar auxiliares usando el mapa
    const aux1 = normalizarAuxiliar(cols[4].trim());
    const aux2 = normalizarAuxiliar(cols[5].trim());
    const auxiliaresList = [];
    if (aux1) auxiliaresList.push(aux1);
    if (aux2) auxiliaresList.push(aux2);

    let strAuxiliares = auxiliaresList.join(', ');
    let noAuxiliares = auxiliaresList.length;

    // Filas sin auxiliar (ej. CHINCHINA, CALARCA)
    if (!strAuxiliares) {
        strAuxiliares = 'NO APLICA';
        noAuxiliares = 0;
    }

    const planillaAp = cols[8].trim();
    const planillaFep = cols[11].trim();
    const planillas = [];
    if (planillaAp) planillas.push(planillaAp);
    if (planillaFep) planillas.push(planillaFep);
    const noPlanilla = planillas.join(' ');

    const obs = cols[15] ? cols[15].trim() : '';
    let valorAdicional = 0;
    let razonAdicional = obs || '-';

    // Detectar adicionales en observaciones
    if (obs.match(/EXTRA\s*\$([\d\.]+)/i)) {
        const match = obs.match(/EXTRA\s*\$([\d\.]+)/i);
        if (match) valorAdicional = parseInt(match[1].replace(/\./g, ''));
    } else if (obs.match(/ADICIONAL(?:\s+AL\s+FLETE)?\s*\$([\d\.]+)/i)) {
        const match = obs.match(/ADICIONAL(?:\s+AL\s+FLETE)?\s*\$([\d\.]+)/i);
        if (match) valorAdicional = parseInt(match[1].replace(/\./g, ''));
    } else if (obs.match(/VALOR DE FLETE\s*\$([\d\.]+)/i)) {
        // precio fijo incluido en obs, no se suma como adicional
        valorAdicional = 0;
    }

    const valorRutaStr = cols[14].trim();
    const valorRuta = valorRutaStr ? parseInt(valorRutaStr.replace(/[^\d]/g, '')) : 0;

    const tPedidos = cols[13].trim();
    const noPedidos = tPedidos ? parseInt(tPedidos) : 0;

    let facAdicionales = cols[12] ? cols[12].trim() : '';
    facAdicionales = facAdicionales ? "'" + facAdicionales + "'" : 'NULL';

    const poblacionEscaped = poblacion.replace(/'/g, "''");
    const precioSql = "(SELECT precio FROM precios_fletes WHERE lista_id='" + proveedor + "' AND UPPER(poblacion)=UPPER('" + poblacionEscaped + "') LIMIT 1) + " + valorAdicional;

    const adicionalText = valorAdicional > 0 ? '**ADICIONAL $' + valorAdicional.toLocaleString('de-DE') + '**' : 'sin adicional';

    let valStr = "  /* " + (i + 1).toString().padStart(2, '0') + " – " + placa + " – " + conductor + " – " + adicionalText + " */\n";
    valStr += "  ('2026-11-19','Jueves','" + proveedor + "',COALESCE((SELECT contratista FROM vehiculos WHERE placa='" + placa + "' LIMIT 1),'" + conductorExcel.replace(/'/g, "''") + "'),'" + placa + "','" + noPlanilla + "','" + zona + "','" + poblacionEscaped + "','" + strAuxiliares + "'," + noAuxiliares + ",\n";
    valStr += "   " + noAuxiliares + "," + valorAdicional + ",'" + razonAdicional + "',\n";
    valStr += "   " + valorRuta + ",\n";
    valStr += "   " + precioSql + ",\n";
    valStr += "   " + noPedidos + "," + facAdicionales + ",'TYM')";

    values.push(valStr);
});

sqlOutput += values.join(',\n\n') + ';\n\n';

sqlOutput += "/* -------------------------------------------------\n" +
"   3️⃣  Verificación rápida\n" +
"   ------------------------------------------------- */\n" +
"SELECT fecha, placa, contratista, auxiliares, precio, valor_adicional_negociacion, proveedor\n" +
"FROM fletes\n" +
"WHERE fecha = '2026-11-19'\n" +
"  AND proveedor IN ('ALPINA','FLEISCHMANN')\n" +
"ORDER BY proveedor, placa;\n";

fs.writeFileSync('c:/Users/Juanjo/Documents/Fletesapp/insert_fletes_nov19.sql', sqlOutput, 'utf8');
console.log('✅ SQL generado: insert_fletes_nov19.sql');
