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
    "TJX795": "ANDRES FELIPE QUINTERO PLAZA",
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
    "EYX091": "CAMILO COCOMA",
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
    "WFR160": "LEANDRO LOPEZ",
    "SXE499": "CRISTIAN ANDRES GIRALDO GONZALEZ",
    "WHN317": "HUMBERTO PARRA",
    "EQN953": "ORLANDO VASQUEZ",
    "WLS478": "HUMBERTO RINCON",
};

const data = `PLACA	CONDUCTOR	ZONAS	POBLACION	AUXILIAR	AUXILIAR	PEDIDOS	VALOR RUTA	PLANILLA AP	PEDIDOS	VALOR RUTA	PLANILLA FEP	FAC ADICIONALES AP/FEP	T PEDIDOS	T VALOR	OBSERVACIONES
TUL630	JUAN DAVID	7002	CHINCHINA	EDWAR GIL		4	 $ 18.425.801 	25719					4	 $ 18.425.801 	 VALOR DE FLETE $700.000 
SYU652	JOHAN ECHEVERRY	9552 7001 F TSS	MANIZALES VILLAMARIA	MANUEL RAMIREZ 		41	 $ 6.179.540 	25670TSS 25721 25722					41	 $ 6.179.540 	 EXTRA $60.000 
WFR160	LEANDRO LOPEZ	9553 9550 F	MANIZALES VILLAMARIA	CARLOS JIMENEZ		40	 $ 6.989.371 	25734 25723	3	 $ 252.989 	21261		43	 $ 7.242.360 	 ADICIONAL AL FLETE $30.000 ENTREGA SUPER EXTRARUTA 
EYX091	ANDRES GOMEZ	9554 F	NEIRA	JHONNY LOPEZ		49	 $ 7.333.784 	25724	6	 $ 535.458 	21259		55	 $ 7.869.242 	 EXTRA $60.000 
SPU120	OSWALDO IBARRA	9555 F	MANIZALES VILLAMARIA	JUAN ALEJANDRO FRANCO MARIN		47	 $ 7.569.466 	25725	5	 $ 253.233 	21262		52	 $ 7.822.699 	
TRK507	MIGUEL GONZALES	9556 7000 F	MANIZALES VILLAMARIA	MILTON GILMER OSORIO CALLE		35	 $ 9.330.136 	25726 25720	7	 $ 825.868 	21263 21260		42	 $ 10.156.004 	
WEP384	YOFER LOPEZ	9557 F TSS	RIOSUCIO	JUAN MANUEL DELGADO NARVAEZ	CESAR CASTILLO LONDOÑO	54	 $ 13.235.016 	25675TSS 25727	4	 $ 3.791.679 	21266		58	 $ 17.026.695 	 ADICIONAL AL FLETE $200.000 ENTREGA EN BONAFONT 
WGZ876	RICARDO PINEDA	9558 F	PACORA SALAMINA	JOHN EDWAR ZAPATA ACEVEDO	YESID PATIÑO	77	 $ 11.474.122 	25676 25728	13	 $ 3.044.724 	21244 21267		90	 $ 14.518.846 	
TJX795	ANDRES QUINTERO	9559 F	RDA S JOSE BELALCAZAR	BRANDON STEVEN GIL BAEZ	JAIDER MARTINEZ	49	 $ 12.304.898 	25729	8	 $ 1.816.382 	21243 21245		57	 $ 14.121.280 	
WFV015	YONI VALENCIA	9560	SUPIA RIOSUCIO SUPER			6	 $ 11.849.959 	25718					6	 $ 11.849.959 	 ADICIONAL AL FLETE $100.000 
EQN953	ORLANDO VASQUEZ	9601 7009 TSS	ARMENIA	YEISON DAVID RENDON SOTO	SAMUEL ARIAS 	59	 $ 10.028.369 	25682 25661TSS 25748					59	 $ 10.028.369 	 VALOR DE FLETE $500.000  
TRL186	OSCAR RESTREPO	9602	ARMENIA	YERFREY FLOWER		60	 $ 7.340.912 	25749					60	 $ 7.340.912 	
EQY944	GOBER CRISTANCHO	9603 ANDY	ARMENIA	JUAN JOSE CONTRERAS HERNANDEZ		60	 $ 6.814.517 	25750				AP811222	60	 $ 6.814.517 	
SXF257	FABIO RUIZ	9604 F TSS	ALCALA ULLOA	JOSE ALEXANDER CONSTAIN PERLAZA		40	 $ 7.870.274 	25707TSS 25752	6	 $ 499.737 	21268		46	 $ 8.370.011 	
WLS478	HUMBERTO RINCON	9605 F	CAICEDONIA	CHRISTIAN DAVID CAICEDO MONTAÑO	JORGE RIVILLAS	49	 $ 11.844.744 	25730	6	 $ 686.167 	21270		55	 $ 12.530.911 	
WHM896	ALEXANDER CUELLAR	9606 MERCAHORRO F	FILANDIA	JHON WILSON GIRALDO CARVAJAL		35	 $ 9.265.863 	25731	3	 $ 307.241 	21247	AP811210	38	 $ 9.573.104 	
SMO183	GABRIEL PEREZ	9453	PEREIRA - DOSQUEBRADAS	JUAN DAVID QUINTERO GRAJALES		42	 $ 5.075.940 	25738					42	 $ 5.075.940 	
VZD334	JULIAN CUELLAR	9454 F	PEREIRA - DOSQUEBRADAS	JUAN RICO		55	 $ 10.550.475 	25739	1	 $ 42.318 	21273		56	 $ 10.592.793 	
WHN317	HUMBERTO PARRA	9455	PEREIRA - DOSQUEBRADAS	JHON FREDY MORENO		54	 $ 5.952.548 	25740					54	 $ 5.952.548 	
SPQ814	CARLOS VELASCO	9456	SANTA ROSA	GERMAN GALVEZ CORTES		46	 $ 6.246.952 	25741					46	 $ 6.246.952 	
LUM993	ANDRES	9457 F TSS	ARABIA ALTAGRACIA	JUAN ESTEBAN GALLEGO DIEZ		47	 $ 6.878.512 	25699TSS 25742	5	 $ 411.442 	21240		52	 $ 7.289.954 	
PEK019	MIGUEL TABARES	9458	PEREIRA - DOSQUEBRADAS	CRISTIAN GIRALDO		49	 $ 6.936.765 	25743					49	 $ 6.936.765 	
TTL256	ANDRES QUINTERO	9459	PEREIRA - DOSQUEBRADAS	PABLO RAMIREZ		48	 $ 8.236.323 	25744					48	 $ 8.236.323 	
WLC133	GABRIEL PEREZ	9460 TSS	PEREIRA	MARLON MURILLO	SANTIAGO HENAO MORALES	46	 $ 7.871.702 	25745					46	 $ 7.871.702 	
TNH494	ADALBERTO MEJIA	9461 MERCAMOS	CARTAGO	OSCAR MAURICIO RESTREPO MORENO		52	 $ 9.184.262 	25746				AP810407	52	 $ 9.184.262 	
SXE499	ANDRES	7004 F 	MARSELLA	BRAHIAN STIVEN VALENCIA IGLESIAS	JOHN UTIMA	48	 $ 11.836.004 	25753	6	 $ 437.510 	21272		54	 $ 12.273.514 	VALOR DE FLETE $350.000
WTN748	DIEGO RATIVA	7005 9450 F TSS	CARTAGO 2T	ARBEY DE JESUS LARGO LARGO		38	 $ 9.291.701 	25668 25709TSS 25754	1	 $ 90.602 		FEP1200054	39	 $ 9.382.303 	VALOR DE FLETE $500.000 ENTREGA DE SUPERMERCADOS EXTRAR
ERK303	JORGE ALARCON	7006 F	APIA	ROVINSON TORRES RIVERA	ELKIN GARCIA OCAMPO	44	 $ 10.026.181 	25732	5	 $ 521.315 	21271		49	 $ 10.547.496 	
JVM223	WILMAR CARDONA	7007 9451 F	VITERBO	LUIS CARLOS CADAVID RESTREPO	ABRAHAM RIOS	62	 $ 15.500.854 	25716 25733	2	 $ 147.335 	21241		64	 $ 15.648.189 	
SQB119	CARLOS CASTAÑO	FLEISCHMANN	PEREIRA - DOSQUEBRADAS	DIEGO FRANCO				25701TSS	44	 $ 7.647.823 	21255 21276		44	 $ 7.647.823 	`;

const lines = data.trim().split('\n');

let sqlOutput = "/* ==========================================================\n" +
"   🚛 SCRIPT DE PROGRAMACIÓN: VIERNES 20 NOVIEMBRE 2026\n" +
"   ========================================================== */\n\n" +
"/* -------------------------------------------------\n" +
"   1️⃣  Eliminar los fletes del día (evita duplicados)\n" +
"   ------------------------------------------------- */\n" +
"DELETE FROM fletes\n" +
"WHERE fecha = '2026-11-20'\n" +
"  AND proveedor IN ('ALPINA','FLEISCHMANN');\n\n" +
"/* -------------------------------------------------\n" +
"   2️⃣  Insertar los fletes del 20-Nov-2026\n" +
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
    const conductor = MAPA_CONTRATISTAS[placa] || conductorExcel.toUpperCase();
    const zona = cols[2].trim();
    const poblacion = cols[3].trim();

    let proveedor = 'ALPINA';
    if (zona === 'FLEISCHMANN') {
        proveedor = 'FLEISCHMANN';
    }

    const aux1 = normalizarAuxiliar(cols[4].trim());
    const aux2 = normalizarAuxiliar(cols[5].trim());
    const auxiliaresList = [];
    if (aux1) auxiliaresList.push(aux1);
    if (aux2) auxiliaresList.push(aux2);

    let strAuxiliares = auxiliaresList.join(', ');
    let noAuxiliares = auxiliaresList.length;

    if (!strAuxiliares) {
        strAuxiliares = 'NO APLICA';
        noAuxiliares = 0;
    }

    const planillaAp = cols[8].trim();
    const planillaFep = cols[11].trim();
    const facAdicCol = cols[12] ? cols[12].trim() : '';
    const planillas = [];
    if (planillaAp) planillas.push(planillaAp);
    if (planillaFep) planillas.push(planillaFep);
    const noPlanilla = planillas.join(' ');

    const obs = cols[15] ? cols[15].trim() : '';
    let valorAdicional = 0;
    let razonAdicional = obs || '-';

    if (obs.match(/EXTRA\s*\$([\d\.]+)/i)) {
        const match = obs.match(/EXTRA\s*\$([\d\.]+)/i);
        if (match) valorAdicional = parseInt(match[1].replace(/\./g, ''));
    } else if (obs.match(/ADICIONAL(?:\s+AL\s+FLETE)?\s*\$([\d\.]+)/i)) {
        const match = obs.match(/ADICIONAL(?:\s+AL\s+FLETE)?\s*\$([\d\.]+)/i);
        if (match) valorAdicional = parseInt(match[1].replace(/\./g, ''));
    } else if (obs.match(/VALOR DE FLETE\s*\$([\d\.]+)/i)) {
        valorAdicional = 0;
    }

    const valorRutaStr = cols[14].trim();
    const valorRuta = valorRutaStr ? parseInt(valorRutaStr.replace(/[^\d]/g, '')) : 0;

    const tPedidos = cols[13].trim();
    const noPedidos = tPedidos ? parseInt(tPedidos) : 0;

    let facAdicionales = facAdicCol ? "'" + facAdicCol + "'" : 'NULL';

    const poblacionEscaped = poblacion.replace(/'/g, "''");
    const precioSql = "(SELECT precio FROM precios_fletes WHERE lista_id='" + proveedor + "' AND UPPER(poblacion)=UPPER('" + poblacionEscaped + "') LIMIT 1) + " + valorAdicional;

    const adicionalText = valorAdicional > 0 ? '**ADICIONAL $' + valorAdicional.toLocaleString('de-DE') + '**' : 'sin adicional';

    let valStr = "  /* " + (i + 1).toString().padStart(2, '0') + " – " + placa + " – " + conductor + " – " + adicionalText + " */\n";
    valStr += "  ('2026-11-20','Viernes','" + proveedor + "',COALESCE((SELECT contratista FROM vehiculos WHERE placa='" + placa + "' LIMIT 1),'" + conductorExcel.replace(/'/g, "''") + "'),'" + placa + "','" + noPlanilla + "','" + zona + "','" + poblacionEscaped + "','" + strAuxiliares + "'," + noAuxiliares + ",\n";
    valStr += "   " + noAuxiliares + "," + valorAdicional + ",'" + razonAdicional.replace(/'/g, "''") + "',\n";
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
"WHERE fecha = '2026-11-20'\n" +
"  AND proveedor IN ('ALPINA','FLEISCHMANN')\n" +
"ORDER BY proveedor, placa;\n";

fs.writeFileSync('c:/Users/Juanjo/Documents/Fletesapp/insert_fletes_nov20.sql', sqlOutput, 'utf8');
console.log('✅ SQL generado: insert_fletes_nov20.sql');
