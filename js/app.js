let FLOTA_VEHICULOS = [];
let ID_FLETE_EDITANDO = null;
let CURRENT_SESSION = null; // Cache para la sesión
let CACHED_FLETES = [];     // Cache para listados rápidos
let CURRENT_RAZON_SOCIAL = null; // 'TYM' o 'TAT'
let CURRENT_ROLE = null;      // 'admin', 'operario', 'caja'
let ID_VEHICULO_EDITANDO = null; // ID del vehículo cargado para editar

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
    // También incluimos los previos por si acaso no estaban en la lista nueva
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
    // Vehículos TAT adicionales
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
    "TJQ665": "ALBEIRO RODRIGUEZ"
};

// Configuración específica para TAT
const CONFIG_TAT = {
    proveedores: ['FAMILIA', 'POSTOBON'],
    zonas: {
        'UNILEVER': [
            { value: 'MXEJ1301', text: 'MXEJ1301' },
            { value: 'MXEJ1300', text: 'MXEJ1300' },
            { value: 'MNEJ1300-TSS', text: 'MNEJ1300-TSS' },
            { value: 'TEJ1300', text: 'TEJ1300' },
            { value: 'TEJ1301', text: 'TEJ1301' },
            { value: 'TEJ1302', text: 'TEJ1302' },
            { value: 'TEJ1303', text: 'TEJ1303' },
            { value: 'TEJ1304', text: 'TEJ1304' },
            { value: 'TEJ1305', text: 'TEJ1305' },
            { value: 'TEJ1306', text: 'TEJ1306' },
            { value: 'TEJ1307', text: 'TEJ1307' },
            { value: 'TEJ1308', text: 'TEJ1308' },
            { value: 'TEJ1400', text: 'TEJ1400' },
            { value: 'TEJ1401', text: 'TEJ1401' },
            { value: 'TEJ1402', text: 'TEJ1402' },
            { value: 'TEJ1403', text: 'TEJ1403' },
            { value: 'TEJ1404', text: 'TEJ1404' },
            { value: 'TEJ1405', text: 'TEJ1405' },
            { value: 'MXEJ1400', text: 'MXEJ1400' },
            { value: 'MNEJ1400', text: 'MNEJ1400' },
            { value: 'MNEJ1401', text: 'MNEJ1401' },
            { value: 'MXEJ1401', text: 'MXEJ1401' },
            { value: 'MXEJ1402', text: 'MXEJ1402' }
        ],
        'FAMILIA': [
            { value: 'FC01', text: 'FC01' },
            { value: 'FC02', text: 'FC02' },
            { value: 'FC03', text: 'FC03' },
            { value: 'FC04', text: 'FC04' }
        ],
        'POLAR': [
            { value: 'PC01', text: 'PC01' },
            { value: 'PC02', text: 'PC02' },
            { value: 'PC03', text: 'PC03' },
            { value: 'PQ01', text: 'PQ01' },
            { value: 'PQ02', text: 'PQ02' },
            { value: 'PQ03', text: 'PQ03' }
        ]
    },
    preciosPoblacion: {}
};

const MAPA_PLACA_ZONA_LUNES = {
    "KOL802": "M9552", "TJX795": "M9553", "WHN436": "M9554", "SMH182": "M9555",
    "SLI587": "M9556", "EYZ091": "M9558",
    "SPU120": "M9601", "SXF257": "M9602", "VZD334": "M9603", "SNP761": "M9604",
    "WFV015": "M9605", "ESU446": "M9606",
    "WHM896": "M9453", "LUM993": "M9454", "SPQ814": "M9455", "TZM674": "M9456",
    "WHM317": "M9457", "PEK019": "M9458", "SJT873": "M9459", "WLC133": "M9460",
    "WTN748": "P7004", "EST067": "P7005", "ERK303": "P7006", "TNH494": "P7007",
    "SQB119": "P7005B", "EQY944": "DOBLE FRECUENCIA"
};

const MAPA_PLACA_ZONA_MARTES = {
    "KOL802": "M9552", "TJX795": "M9553", "WHN436": "M9554", "SMH182": "M9555",
    "SLI587": "M9556", "EYZ091": "M9557",
    "SPU120": "M9601", "SXF257": "M9602", "VZD334": "M9603", "SNP761": "M9604",
    "WFV015": "M9605", "ESU446": "M9606", "EQY944": "P7009",
    "WHM896": "M9453", "LUM993": "M9454", "SPQ814": "M9455", "TZM674": "M9456",
    "WHM317": "M9457", "PEK019": "M9458", "SJT873": "M9459", "WLC133": "M9460",
    "WTN748": "P7004", "EST067": "P7005", "ERK303": "P7006", "TNH494": "P7007",
    "SQB119": "ARMENIA"
};

const MAPA_PLACA_ZONA_MIERCOLES = {
    "SPU120": "M9601", "SXF257": "M9602", "VZD334": "M9603", "SNP761": "M9604",
    "WFV015": "M9605", "ESU446": "M9606", "KOL802": "M9552", "TJX795": "M9553",
    "WHN436": "M9554", "SMH182": "M9555", "SLI587": "M9556", "TRL186": "M9557",
    "EYZ091": "M9558", "TTL256": "M9559", "EST067": "P7005", "SQB119": "FLEISCHMANN",
    "WHM896": "M9453", "LUM993": "M9454", "SPQ814": "M9455", "TZM674": "M9456",
    "WHM317": "M9457", "PEK019": "M9458", "SJT873": "M9459", "WLC133": "M9460",
    "WTN748": "P7004", "ERK303": "P7006", "TNH494": "P7007"
};

const MAPA_PLACA_ZONA_JUEVES = {
    "KOL802": "M9552", "TJX795": "M9553", "EYZ091": "M9554", "SMH182": "M9555",
    "SLI587": "M9556", "TRL186": "M9557", "TTL256": "M9559",
    "SPU120": "M9601", "SXF257": "M9602", "VZD334": "M9603", "SNP761": "M9604",
    "WFV015": "M9605", "ESU446": "M9606", "EQY944": "P7008",
    "WHM896": "M9453", "LUM993": "M9454", "SPQ814": "M9455", "TZM674": "M9456",
    "WHM317": "M9457", "PEK019": "M9458", "SJT873": "M9459", "WLC133": "M9460",
    "WTN748": "P7004", "EST067": "P7005", "ERK303": "P7006", "TNH494": "P7007",
    "SQB119": "FLEISCHMANN"
};

const MAPA_PLACA_ZONA_VIERNES = {
    "WHM896": "M9453", "LUM993": "M9454", "SPQ814": "M9455", "TZM674": "M9456",
    "WHM317": "M9457", "PEK019": "M9458", "SJT873": "M9459", "WLC133": "M9460",
    "WTN748": "P7004", "EST067": "P7005", "ERK303": "P7006", "TNH494": "P7007",
    "SPU120": "M9601", "SXF257": "M9602", "VZD334": "M9603", "SNP761": "M9604",
    "WFV015": "M9605", "ESU446": "M9606",
    "KOL802": "M9552", "TJX795": "M9553", "WHN436": "M9554", "SMH182": "M9555",
    "SLI587": "M9556", "TRL186": "M9557", "EYZ091": "M9558", "TTL256": "M9559"
};

const MAPA_PLACA_ZONA_SABADO = {
    "WHM896": "M9453", "LUM993": "M9454", "SPQ814": "M9455", "TZM674": "M9456",
    "WHM317": "M9457", "PEK019": "M9458", "SJT873": "M9459", "WLC133": "M9460",
    "WTN748": "P7004", "EST067": "P7005", "ERK303": "P7006", "TNH494": "P7007",
    "EQY944": "FLEISCHMANN",
    "SPU120": "M9601", "SXF257": "M9602", "VZD334": "M9603", "SNP761": "M9604",
    "WFV015": "M9605", "ESU446": "M9606", "SQB119": "FLEISCHMANN",
    "KOL802": "M9552", "TJX795": "M9553", "WHN436": "M9554", "SMH182": "M9555",
    "SLI587": "M9556", "TRL186": "M9557", "EYZ091": "M9558", "TTL256": "M9559"
};

const LISTA_AUXILIARES_ALPINA = [
    "NO APLICA",
    "ABRAHAN ALBERTO RIOS RAMIREZ",
    "ANDRES FELIPE RIOS CAICEDO",
    "ARBEY DE JESUS LARGO LARGO",
    "BRAHIAN STIVEN VALENCIA IGLESIAS",
    "BRAIAN STEVEN SEPULVEDA TOBON",
    "BRANDON STEVEN GIL BAEZ",
    "CARLOS ALBERTO JIMENEZ JACOME",
    "CARLOS ANDRES GOMEZ VILLA",
    "CARLOS ANDRES PINEDA CANO",
    "CESAR AUGUSTO CASTILLO LONDOÑO",
    "CHRISTIAN DAVID CAICEDO MONTAÑO",
    "ELKIN GARCIA OCAMPO",
    "GERMAN GALVEZ CORTES",
    "JAIDER ANTONIO MARTINEZ PALACIOS",
    "JHON FREDY MORENO",
    "JHON STIVEN UTIMA GRAJALES",
    "JHON WILSON GIRALDO CARVAJAL",
    "JOHN EDWAR GIL GOMEZ",
    "JOHN EDWAR ZAPATA ACEVEDO",
    "JOHN RAUL GRAJALES CANO",
    "JOSE ALEXANDER CONSTAIN PERLAZA",
    "JUAN ALEJANDRO FRANCO MARIN",
    "JUAN DAVID QUINTERO GRAJALES",
    "JUAN DAVID RICO SANCHEZ",
    "JUAN ESTEBAN GALLEGO DIEZ",
    "JUAN JOSE CONTRERAS HERNANDEZ",
    "JUAN MANUEL DELGADO NARVAEZ",
    "JULIAN DAVID RODRIGUEZ MONTOYA",
    "LUIS CARLOS CADAVID RESTREPO",
    "MANUEL ALEJANDRO RAMIREZ OVALLE",
    "MARLON MOISES MURILLO RAMIREZ",
    "MICHAEL STEVEN HENAO RODRIGUEZ",
    "MILTON GILMER OSORIO CALLE",
    "NELLY YURANNY SALDARRIAGA CAÑAS",
    "OSCAR MAURICIO RESTREPO MORENO",
    "PABLO ELIECER RAMIREZ VARGAS",
    "QUEBIN ANDRES LOTERO ZAPATA",
    "ROVINSON TORRES RIVERA",
    "SAMUEL ANDRES ARIAS ARCILA",
    "SANTIAGO HENAO MORALES",
    "SEBASTIAN MONTES RENDON",
    "YEISON DAVID RENDON SOTO",
    "YESID PATIÑO LASSO",
    "YHONY ALEXANDER LOPEZ LOPEZ",
    "JUAN DIEGO FRANCO VERGARA",
    "CRISTIAN GIRALDO",
    "YERFREY FLORES"
];

const LISTA_AUXILIARES_ZENU = [
    "BREINER GRAJALES", "JAMMES ALBERTO RAMIREZ NIETO",
    "DANIEL FELIPE MURILLO GRANDA", "FELIPE MONTES RIVERA", "GUSTAVO ADOLFO MORALES TIRADO",
    "GEORGE MICHAEL HIGUITA", "OSCAR MAURICIO GUARUMO CLAVIJO", "CRISTIAN MENDOZA"
];

const LISTA_AUXILIARES_TAT = [
    "NO APLICA",
    "JULIAN DAVID RODRIGUEZ MONTOYA",
    "YUDI BUITRAGO"
];


// ==========================================================
// 🛠️ UTILS & FORMATTERS
// ==========================================================
// Nota: save y load ya no se usarán para datos de negocio, solo para UI/Tema
function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}

function saveUI(key, value) { localStorage.setItem(key, JSON.stringify(value)); }
function loadUI(key) { return JSON.parse(localStorage.getItem(key)) || null; }

const moneyFormatter = new Intl.NumberFormat('es-CO', {
    style: 'currency', currency: 'COP', minimumFractionDigits: 0, maximumFractionDigits: 0
});

function parseMoney(amountStr) {
    if (!amountStr) return 0;
    return parseFloat(amountStr.toString().replace(/[^0-9]/g, '')) || 0;
}

function formatMoneyInput(input) {
    let value = input.value.replace(/[^0-9]/g, '');
    if (value === "") {
        input.value = "";
        return;
    }
    const amount = parseInt(value);
    input.value = moneyFormatter.format(amount);
}

// MIGRACIÓN TEMPORAL: Corregir registros del 08 de Abril (Miercoles) mal creados como Martes
async function fixIncorrectDates() {
    try {
        const { data: records, error: fetchError } = await SupabaseClient.supabase
            .from('fletes')
            .select('id')
            .eq('fecha', '2026-04-08')
            .eq('dia', 'Martes');

        if (fetchError) {
            console.error("Error buscando fletes incorrectos:", fetchError);
            return;
        }

        if (records && records.length > 0) {
            console.log(`🔧 Corrigiendo ${records.length} registros del 08 de Abril...`);

            Swal.fire({
                title: 'Corrigiendo fechas...',
                text: `Se encontraron ${records.length} registros del 08 de Abril con día incorrecto.`,
                icon: 'info',
                allowOutsideClick: false,
                didOpen: () => Swal.showLoading(),
                background: '#1a1a1a', color: '#fff'
            });

            for (const r of records) {
                await SupabaseClient.supabase.from('fletes').update({ dia: 'Miercoles' }).eq('id', r.id);
            }

            console.log("✅ Corrección de fechas completada.");

            Swal.fire({
                title: '¡Corrección Exitosa!',
                text: `Se actualizaron ${records.length} registros del 08 de Abril a 'Miercoles'.`,
                icon: 'success',
                timer: 3000,
                background: '#1a1a1a', color: '#fff'
            });

            if (typeof listarFletes === 'function') listarFletes(true);
        }
    } catch (e) {
        console.error("Error en migración de fechas:", e);
    }
}

// MIGRACIÓN TEMPORAL: Agregar negociaciones del Lunes 06 de Abril que faltaban
async function fixNegociacionesLunes06() {
    const updates = [
        { placa: 'TNH494', valor: 60000, razon: 'Extra ruta Anserma 7007' },
        { placa: 'WFV015', valor: 60000, razon: 'Extra ruta Armenia 9602' },
        { placa: 'SNP761', valor: 160000, razon: 'Flete Quimbaya + 50% flete Armenia, entrega en las dos poblaciones' },
        { placa: 'WLS478', valor: 30000, razon: 'Entrega de pedidos extraruta de Fleischmann' },
        { placa: 'EYX091', valor: 262500, razon: 'Flete Supia + 50% flete Riosucio' }
    ];

    try {
        let hasChanges = false;
        for (const item of updates) {
            const { data } = await SupabaseClient.supabase
                .from('fletes')
                .select('id')
                .eq('fecha', '2026-04-06')
                .eq('placa', item.placa)
                .or('razon_adicional_negociacion.is.null,razon_adicional_negociacion.eq.-');

            if (data && data.length > 0) {
                hasChanges = true;
                for (const r of data) {
                    await SupabaseClient.supabase.from('fletes')
                        .update({
                            valor_adicional_negociacion: item.valor,
                            razon_adicional_negociacion: item.razon
                        })
                        .eq('id', r.id);
                }
            }
        }
        if (hasChanges && typeof listarFletes === 'function') listarFletes(true);
    } catch (e) {
        console.error("Error en migración de negociaciones:", e);
    }
}

// ==========================================================
// FUNCIÓN PARA CARGA MASIVA - ELIMINADA Y MIGRADA A SQL
// ==========================================================

// ==========================================================
// 🔐 ROLES & PERMISOS
// ==========================================================
async function checkAuth() {
    // Obtener sesión si no existe
    if (!CURRENT_SESSION) {
        const { session, user: profile } = await window.supabaseClient.obtenerSesionActual();
        if (session) {
            CURRENT_SESSION = { ...session, profile };
        }
    }

    const sessionData = CURRENT_SESSION;

    if (!sessionData) {
        console.warn("⚠️ Sesión no encontrada, redirigiendo a login...");
        window.location.href = "../index.html";
        return;
    }

    const userData = sessionData.profile || sessionData.user?.user_metadata;
    const role = (userData?.rol || 'operario').toLowerCase();
    const userName = userData?.nombre || 'Usuario';
    const razonSocialOrig = userData?.razon_social;
    if (!razonSocialOrig) {
        console.warn("⚠️ Usuario sin razon_social definida, contacte al admin.");
    }
    const razonSocial = (razonSocialOrig || 'TYM').toUpperCase();
    CURRENT_ROLE = role;

    // Almacenar razón social globalmente
    CURRENT_RAZON_SOCIAL = razonSocial;
    // Almacenar razón social globalmente
    CURRENT_RAZON_SOCIAL = razonSocial;

    // Actualizar badge de rol
    const userRoleBadge = document.getElementById("userRoleBadge");
    if (userRoleBadge) {
        const roleLabels = {
            'admin': 'Administrador',
            'operario': 'Operario Logístico',
            'cargador': 'Cargador de Planillas',
            'cargador_alpina': 'Cargador Alpina',
            'cargador_fleischmann': 'Cargador Fleischmann',
            'programador': 'Programador',
            'cajera_plan': 'Cajera Planillas',
            'caja': 'Caja',
        };
        const roleText = roleLabels[role] || 'Operario Logístico';
        userRoleBadge.textContent = `${roleText} / ${userName}`;
    }

    // Actualizar badge de empresa
    const companyBadge = document.getElementById("companyBadge");
    if (companyBadge) {
        companyBadge.textContent = razonSocial;
        // NARANJA PARA AMBOS (TYM Y TAT)
        companyBadge.style.background = 'rgba(249, 115, 22, 0.15)';
        companyBadge.style.color = '#fb923c';
        companyBadge.style.borderColor = 'rgba(249, 115, 22, 0.3)';
    }

    // Nav Items
    const navFletes = document.getElementById("navFletes");
    const navVehiculos = document.getElementById("navVehiculos");
    const navCrear = document.getElementById("navCrearFlete");
    const navStats = document.getElementById("navEstadisticas");

    const headerAcciones = document.querySelector(".actions-col"); // Para tabla vehiculos
    const headerAccionesFletes = document.querySelector(".admin-actions-col"); // Para tabla fletes

    // Role is already declared above

    // role ya está declarado arriba

    // Control de botones de exportación según rol
    const btnExportarExcel = document.getElementById("btnExportarExcel");
    const btnExportarPDF = document.getElementById("btnExportarPDF");

    if (role === 'admin') {
        // PERFIL ADMIN (GESTIONA VEHÍCULOS Y FLETES)
        if (navFletes) navFletes.style.display = 'flex';
        if (navVehiculos) navVehiculos.style.display = 'flex';
        if (navCrear) navCrear.style.display = 'flex';

        if (headerAcciones) headerAcciones.style.display = 'table-cell'; // Vehiculos
        if (headerAccionesFletes) headerAccionesFletes.style.display = 'table-cell'; // Fletes

        // Administradores ven ambos botones de exportación
        if (btnExportarExcel) btnExportarExcel.style.display = 'inline-flex';
        if (btnExportarPDF) btnExportarPDF.style.display = 'inline-flex';
        const btnReporteAuxiliar = document.getElementById("btnReporteAuxiliar");
        if (btnReporteAuxiliar) btnReporteAuxiliar.style.display = 'inline-flex';
        // Admin ve módulo de pagos
        const navPagos = document.getElementById("navPagos");
        if (navPagos) navPagos.style.display = 'flex';
        // Admin ve módulo de promedios por placa
        const navPromedios = document.getElementById("navPromedios");
        if (navPromedios) navPromedios.style.display = 'flex';
        // Admin ve solo el kanban de Estado Planillas en el dashboard
        // (Carga y Programación son páginas externas accesibles por URL directa)
        const navEstadoA = document.getElementById("navEstadoPlanillas");
        if (navEstadoA) navEstadoA.style.display = 'flex';
        // Admin ve el módulo de aprobaciones de programaciones
        const navApr = document.getElementById("navAprobaciones");
        if (navApr) navApr.style.display = 'flex';
    } else if (role === 'cargador' || role === 'cargador_alpina' || role === 'cargador_fleischmann') {
        // PERFIL CARGADOR (y variantes por proveedor): va directo a carga-planillas.html
        if (navFletes)    navFletes.style.display    = 'none';
        if (navVehiculos) navVehiculos.style.display = 'none';
        if (navCrear)     navCrear.style.display     = 'none';
        if (navStats)     navStats.style.display     = 'none';
        document.getElementById("navPagos")?.style && (document.getElementById("navPagos").style.display = 'none');
        document.getElementById("navPromedios")?.style && (document.getElementById("navPromedios").style.display = 'none');
        const navCargaC = document.getElementById("navCargaPlanillas");
        if (navCargaC) navCargaC.style.display = 'flex';
        if (btnExportarExcel) btnExportarExcel.style.display = 'none';
        if (btnExportarPDF)   btnExportarPDF.style.display   = 'none';
        // Redirigir directo a la página de carga
        window.location.href = 'carga-planillas.html';
        return;
    } else if (role === 'programador') {
        // PERFIL PROGRAMADOR: ve Fletes + Crear Flete + links externos de planillas
        if (navFletes)    navFletes.style.display    = 'flex';
        if (navVehiculos) navVehiculos.style.display = 'none';
        if (navCrear)     navCrear.style.display     = 'flex';
        if (navStats)     navStats.style.display     = 'none';
        document.getElementById("navPagos")?.style && (document.getElementById("navPagos").style.display = 'none');
        document.getElementById("navPromedios")?.style && (document.getElementById("navPromedios").style.display = 'none');
        const navProgP = document.getElementById("navProgramacionPlanillas");
        if (navProgP) navProgP.style.display = 'flex';
        const navEstadoP = document.getElementById("navEstadoPlanillas");
        if (navEstadoP) navEstadoP.style.display = 'flex';
        if (btnExportarExcel) btnExportarExcel.style.display = 'none';
        if (btnExportarPDF)   btnExportarPDF.style.display   = 'inline-flex';
        if (headerAccionesFletes) headerAccionesFletes.style.display = 'table-cell';
        // Ocultar campo "Adicional Negociado" — solo visible para admin/aprobador
        ['grp-adicional-negociado', 'grp-razon-adicional',
         'modal-grp-adicional-negociado', 'modal-grp-razon-adicional'].forEach(id => {
            const el = document.getElementById(id);
            if (el) el.style.display = 'none';
        });
    } else if (role === 'aprobador') {
        // PERFIL APROBADOR: redirigir a su página standalone
        window.location.href = 'aprobaciones.html';
        return;
    } else if (role === 'cajera_plan') {
        // PERFIL CAJERA PLANILLAS: solo ve Estado Planillas (kanban) en el dashboard
        if (navFletes)    navFletes.style.display    = 'none';
        if (navVehiculos) navVehiculos.style.display = 'none';
        if (navCrear)     navCrear.style.display     = 'none';
        if (navStats)     navStats.style.display     = 'none';
        document.getElementById("navPagos")?.style && (document.getElementById("navPagos").style.display = 'none');
        document.getElementById("navPromedios")?.style && (document.getElementById("navPromedios").style.display = 'none');
        const navEstadoCP = document.getElementById("navEstadoPlanillas");
        if (navEstadoCP) navEstadoCP.style.display = 'flex';
        if (btnExportarExcel) btnExportarExcel.style.display = 'none';
        if (btnExportarPDF)   btnExportarPDF.style.display   = 'none';
        // Ir directo al kanban de estado e inicializar el módulo
        document.getElementById("inicio")?.classList.remove("visible");
        document.getElementById("estado-planillas")?.classList.add("visible");
        document.querySelectorAll(".nav-item[data-tab]").forEach(n =>
            n.classList.toggle("active", n.dataset.tab === 'estado-planillas'));
        // Inicializar módulo de planillas + tabla de cuadre
        setTimeout(() => {
            if (typeof inicializarModuloEstado === 'function') inicializarModuloEstado();
            if (typeof inicializarCuadreCaja   === 'function') inicializarCuadreCaja();
        }, 400);

    } else if (role === 'caja') {
        // PERFIL CAJA: solo ve la pantalla de impresión de planillas, nada más
        // Ocultar toda la navegación
        if (navFletes) navFletes.style.display = 'none';
        if (navVehiculos) navVehiculos.style.display = 'none';
        if (navCrear) navCrear.style.display = 'none';
        if (navStats) navStats.style.display = 'none';
        const navPagosC = document.getElementById("navPagos");
        if (navPagosC) navPagosC.style.display = 'none';
        const navPromediosC = document.getElementById("navPromedios");
        if (navPromediosC) navPromediosC.style.display = 'none';

        // Ocultar todos los botones del footer del sidebar
        if (btnExportarExcel) btnExportarExcel.style.display = 'none';
        if (btnExportarPDF) btnExportarPDF.style.display = 'none';
        const btnReporteAuxiliarC = document.getElementById("btnReporteAuxiliar");
        if (btnReporteAuxiliarC) btnReporteAuxiliarC.style.display = 'none';

        // Ocultar el sidebar completo
        const sidebar = document.querySelector(".sidebar");
        if (sidebar) sidebar.style.display = 'none';

        // Sin margen izquierdo al no haber sidebar
        const mainContent = document.querySelector(".main-content");
        if (mainContent) mainContent.style.marginLeft = '0';

        // Ocultar el topbar
        const topbar = document.querySelector(".topbar");
        if (topbar) topbar.style.display = 'none';

        // Mostrar únicamente la vista de caja
        const cajaView = document.getElementById("caja-view");
        if (cajaView) cajaView.style.display = 'block';

        // Ocultar sección inicio (dashboard)
        const inicioSection = document.getElementById("inicio");
        if (inicioSection) inicioSection.classList.remove("visible");

        // Set user name badge
        const cajaNameEl = document.getElementById("cajaUserName");
        if (cajaNameEl) cajaNameEl.textContent = userName;

    } else if (role === 'gestion_humana') {
        // PERFIL GESTIÓN HUMANA: gestiona vehículos, documentación y cambios de dueño
        if (navFletes) navFletes.style.display = 'none';
        if (navVehiculos) navVehiculos.style.display = 'flex';
        if (navCrear) navCrear.style.display = 'none';
        if (navStats) navStats.style.display = 'none';
        if (headerAcciones) headerAcciones.style.display = 'table-cell';
        if (headerAccionesFletes) headerAccionesFletes.style.display = 'none';
        if (btnExportarExcel) btnExportarExcel.style.display = 'none';
        if (btnExportarPDF) btnExportarPDF.style.display = 'none';

        // Ir directo a la pestaña de Vehículos
        document.querySelectorAll('.tab-content').forEach(s => s.classList.remove('visible'));
        document.getElementById('operario-vehiculos')?.classList.add('visible');
        document.querySelectorAll('.nav-item').forEach(n => n.classList.remove('active'));
        if (navVehiculos) navVehiculos.classList.add('active');
    } else {
        // PERFIL OPERARIO (GESTIONA FLETES SOLO CREACION)
        if (navFletes) navFletes.style.display = 'flex';
        if (navVehiculos) navVehiculos.style.display = 'none';
        if (navCrear) navCrear.style.display = 'flex';

        if (headerAcciones) headerAcciones.style.display = 'none';
        if (headerAccionesFletes) {
            headerAccionesFletes.style.display = razonSocial === 'TYM' ? 'table-cell' : 'none';
        }

        // Operarios solo ven el botón de PDF, NO el de Excel
        if (btnExportarExcel) btnExportarExcel.style.display = 'none';
        if (btnExportarPDF) btnExportarPDF.style.display = 'inline-flex';
    }

    // Explicitly show Dashboard for standard users (since we hid it by default in HTML)
    const inicioSection = document.getElementById("inicio");
    if (inicioSection && !['caja', 'cargador', 'cargador_alpina', 'cargador_fleischmann', 'cajera_plan'].includes(role)) {
        inicioSection.classList.add("visible");
    }

    // Aplicar configuración según empresa
    aplicarConfiguracionEmpresa(razonSocial);
}

async function logout() {
    await SupabaseClient.auth.logout();
    CURRENT_SESSION = null;
    CURRENT_RAZON_SOCIAL = null;
    window.location.href = "../index.html?logout=true";
}

// ==========================================================
// 🏢 CONFIGURACIÓN POR EMPRESA
// ==========================================================
function aplicarConfiguracionEmpresa(razonSocial) {
    if (razonSocial === 'TAT') {
        // Actualizar proveedores en selectores
        actualizarProveedoresTAT();
    }
}

function actualizarProveedoresTAT() {
    const opcionesTAT = `
            <option value="" disabled selected>Seleccione...</option>
            <option>FAMILIA</option>
            <option>POSTOBON</option>
    `;

    // Actualizar selector principal
    const provSelect = document.getElementById('proveedor');
    if (provSelect) {
        provSelect.innerHTML = opcionesTAT;
    }

    // Actualizar selector del modal
    const provSelectModal = document.getElementById('modal-proveedor');
    if (provSelectModal) {
        provSelectModal.innerHTML = opcionesTAT;
    }
}


// Helper para autocompletar conductor en sección operario
function autoFillConductorOperario(placa) {
    if (!placa) return;
    const cleanPlaca = placa.toUpperCase().replace(/[\s-]/g, '');
    const vehiculo = FLOTA_VEHICULOS.find(v => v.placa.toUpperCase().replace(/[\s-]/g, '') === cleanPlaca);

    if (vehiculo) {
        const conductorInput = document.getElementById("op_conductor");
        if (conductorInput) conductorInput.value = vehiculo.conductor;
    } else {
        // Podríamos buscar en el mapa estático si no está en la flota dinámica
        if (MAPA_CONTRATISTAS[cleanPlaca]) {
            const conductorInput = document.getElementById("op_conductor");
            if (conductorInput) conductorInput.value = MAPA_CONTRATISTAS[cleanPlaca];
        }
    }
}

// ==========================================================
// 🚗 AUTO-FILL LOGIC & FLEET MANAGEMENT
// ==========================================================
function buscarConductorPorPlaca(placaId, conductorId) {
    const placaInput = document.getElementById(placaId);
    const conductorInput = document.getElementById(conductorId);

    if (!placaInput || !conductorInput) return;

    placaInput.addEventListener("input", function () {
        // Sanitizar input: Mayúsculas, sin espacios ni guiones
        const val = this.value.toUpperCase().replace(/[\s-]/g, '');
        if (val.length < 3) return;

        // Buscar en cache local
        const vehiculo = FLOTA_VEHICULOS.find(v =>
            v.placa.toUpperCase().replace(/[\s-]/g, '') === val
        );

        if (vehiculo) {
            conductorInput.value = vehiculo.conductor;
            conductorInput.style.borderColor = "#10b981";
            conductorInput.style.boxShadow = "0 0 10px rgba(16, 185, 129, 0.2)";
        } else {
            // Si no está en cache, buscar en servidor
            SupabaseClient.vehiculos.getByPlaca(val, CURRENT_RAZON_SOCIAL).then(res => {
                if (res.success && res.data) {
                    conductorInput.value = res.data.conductor;
                    conductorInput.style.borderColor = "#10b981";
                    conductorInput.style.boxShadow = "0 0 10px rgba(16, 185, 129, 0.2)";
                } else {
                    conductorInput.style.borderColor = "var(--glass-border)";
                    conductorInput.style.boxShadow = "none";
                }
            });
        }

        // --- DETECCIÓN AUTOMÁTICA DE ZONA POR PLACA (MIERCOLES) ---
        const prefix = placaId.startsWith("modal-") ? "modal-" : "";
        const diaInput = document.getElementById(prefix + "dia");
        let diaActual = diaInput ? diaInput.value : "";
        if (!diaActual) {
            const diasSemana = ['Domingo', 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado'];
            diaActual = diasSemana[new Date().getDay()];
        }

        const mapaPlacasHoy =
            (diaActual === 'Lunes') ? MAPA_PLACA_ZONA_LUNES :
                (diaActual === 'Martes') ? MAPA_PLACA_ZONA_MARTES :
                    (diaActual === 'Miercoles') ? MAPA_PLACA_ZONA_MIERCOLES :
                        (diaActual === 'Jueves') ? MAPA_PLACA_ZONA_JUEVES :
                            (diaActual === 'Viernes') ? MAPA_PLACA_ZONA_VIERNES :
                                (diaActual === 'Sabado') ? MAPA_PLACA_ZONA_SABADO : null;

        if (mapaPlacasHoy && mapaPlacasHoy[val]) {
            const zonaAuto = mapaPlacasHoy[val];
            const provEl = document.getElementById(prefix + "proveedor");

            if (provEl && !provEl.value) {
                provEl.value = (val === "SQB119" || val.startsWith("FC")) ? "FLEISCHMANN" : "ALPINA";
                actualizarZonasPorProveedor(prefix);
            }

            const container = document.getElementById(prefix + "zona-container");
            if (container) {
                const check = container.querySelector(`input[value="${zonaAuto}"]`);
                if (check) {
                    check.checked = true;
                    ULTIMA_ZONA_SELECCIONADA[prefix] = zonaAuto;
                    actualizarPoblaciones(prefix);
                    calcularTotal(prefix);
                }
            }
        }
    });
}

// ==========================================================
// 🚦 HELPERS DE ESTADO VEHÍCULO (activo / inactivo / temporal)
// ==========================================================

/**
 * Resuelve el estado lógico de un vehículo.
 * Prioriza el campo texto `estado_vehiculo` (nuevo); si no existe hace fallback
 * al booleano `activo` (campo legado) para retrocompatibilidad.
 * @param {object} v - Registro de vehículo
 * @returns {'activo'|'inactivo'|'temporal'}
 */
function _resolverEstadoVehiculo(v) {
    if (v.estado_vehiculo) return v.estado_vehiculo.toLowerCase();
    return v.activo ? 'activo' : 'inactivo';
}

/**
 * Devuelve el HTML del badge según el estado del vehículo.
 * @param {'activo'|'inactivo'|'temporal'} estado
 * @returns {string} HTML del badge
 */
function _badgeEstadoVehiculo(estado) {
    switch (estado) {
        case 'activo':
            return '<span class="status-badge-active" style="background:rgba(16,185,129,0.1);color:#10b981;padding:2px 8px;border-radius:12px;font-size:0.75rem;"><i class="ri-checkbox-circle-line"></i> Activo</span>';
        case 'temporal':
            return '<span class="status-badge-temporal" style="background:rgba(249,115,22,0.12);color:#f97316;padding:2px 8px;border-radius:12px;font-size:0.75rem;"><i class="ri-time-line"></i> Temporal</span>';
        case 'eliminado':
            return '<span class="status-badge-deleted" style="background:rgba(100,116,139,0.15);color:#94a3b8;padding:2px 8px;border-radius:12px;font-size:0.75rem;"><i class="ri-delete-bin-line"></i> Eliminado</span>';
        default:
            return '<span class="status-badge-inactive" style="background:rgba(239,68,68,0.1);color:#ef4444;padding:2px 8px;border-radius:12px;font-size:0.75rem;"><i class="ri-error-warning-line"></i> Inactivo</span>';
    }
}

async function listarVehiculos() {
    const tbody = document.getElementById("tablaVehiculos");
    if (!tbody) return;

    // Elementos de Alertas
    const kpiVencidos = document.getElementById("kpi-vencidos");
    const countVencidos = document.getElementById("v_docs_vencidos");
    const panelAlertas = document.getElementById("panel-alertas");
    const listaAlertas = document.getElementById("lista-alertas");

    // Filtro de búsqueda y estado
    const q = document.getElementById("buscarVehiculo")?.value.toLowerCase() || "";
    const filtroEstado = document.getElementById("filtroEstadoVehiculo")?.value || "activos";

    // Si no hay cache, cargamos de Supabase
    if (FLOTA_VEHICULOS.length === 0) {
        tbody.innerHTML = `<tr><td colspan="6" style="text-align:center"><i class="ri-loader-4-line rotate"></i> Cargando vehículos...</td></tr>`;
        const res = await SupabaseClient.vehiculos.getAll();
        FLOTA_VEHICULOS = res.success ? res.data : [];
    }

    // Filtrar localmente:
    // - Sin búsqueda: aplica el filtro de estado (por defecto oculta inactivos y eliminados)
    // - Con búsqueda escrita: ignora el filtro de estado y busca en TODOS,
    //   para que se puedan encontrar inactivos y eliminados al buscar por placa.
    const hayBusqueda = q.length > 0;
    const filtered = FLOTA_VEHICULOS.filter(v => {
        const estado = _resolverEstadoVehiculo(v);
        const contratista = (v.contratista || '').toLowerCase();
        const conductor = (v.conductor || '').toLowerCase();
        const placa = (v.placa || '').toLowerCase();
        const coincideTexto = placa.includes(q) || conductor.includes(q) || contratista.includes(q);

        if (hayBusqueda) {
            // Con búsqueda: mostrar cualquier estado que coincida con el texto
            return coincideTexto;
        }

        // Sin búsqueda: filtrar por estado y no mostrar eliminados
        if (estado === 'eliminado') return false;
        if (filtroEstado === 'activos' && estado === 'inactivo') return false;
        if (filtroEstado === 'inactivo' && estado !== 'inactivo') return false;
        return true;
    });

    if (filtered.length === 0) {
        tbody.innerHTML = `<tr><td colspan="6" style="text-align:center">No se encontraron vehículos</td></tr>`;
        return;
    }

    const hoy = new Date();
    let totalVencidosGral = 0;
    let htmlAlertas = '';

    // Contadores para la tarjeta resumen (excluye los eliminados del total de flota)
    let cntActivos = 0, cntInactivos = 0, cntTemporales = 0, cntEliminados = 0;
    FLOTA_VEHICULOS.forEach(v => {
        const est = _resolverEstadoVehiculo(v);
        if (est === 'eliminado') { cntEliminados++; return; }
        if (est === 'activo') cntActivos++;
        else if (est === 'inactivo') cntInactivos++;
        else if (est === 'temporal') cntTemporales++;
    });
    const elActivos    = document.getElementById('flotaActivos');
    const elInactivos  = document.getElementById('flotaInactivos');
    const elTemporales = document.getElementById('flotaTemporales');
    const elTotal      = document.getElementById('flotaTotal');
    const elEliminados = document.getElementById('flotaEliminados');
    if (elActivos)    elActivos.innerText    = cntActivos;
    if (elInactivos)  elInactivos.innerText  = cntInactivos;
    if (elTemporales) elTemporales.innerText = cntTemporales;
    if (elEliminados) elEliminados.innerText = cntEliminados;
    // Total excluye eliminados
    if (elTotal)      elTotal.innerText      = FLOTA_VEHICULOS.filter(v => _resolverEstadoVehiculo(v) !== 'eliminado').length;

    // OPTIMIZACIÓN: Usar DocumentFragment para minimizar reflujos del DOM
    const fragment = document.createDocumentFragment();

    filtered.forEach(v => {
        const tr = document.createElement("tr");

        // Resolver estado (nuevo campo estado_vehiculo con fallback al booleano activo)
        const estado = _resolverEstadoVehiculo(v);
        const statusBadge = _badgeEstadoVehiculo(estado);

        // Helper para resaltar fechas vencidas
        const formatFecha = (fechaStr) => {
            if (!fechaStr) return '<span style="color:#94a3b8">N/A</span>';
            const venc = new Date(fechaStr);
            const vencido = venc < hoy;
            if (vencido) totalVencidosGral++; // Contar para el panel de alertas si es necesario
            const style = vencido ? 'color: #ef4444; font-weight: 700;' : '';
            return `<span style="${style}">${fechaStr}</span>`;
        };

        const contratista = v.contratista || MAPA_CONTRATISTAS[v.placa] || 'N/A';

        tr.innerHTML = `
            <td><span class="badge-plate">${v.placa}</span></td>
            <td>${v.proveedor || 'N/A'}</td>
            <td>${v.carroceria || 'N/A'}</td>
            <td>${v.capacidad || 'N/A'}</td>
            <td>${v.servicio || 'N/A'}</td>
            <td><span class="badge" style="background: ${v.contrato === 'SI' ? 'rgba(16, 185, 129, 0.1)' : 'rgba(239, 68, 68, 0.1)'}; color: ${v.contrato === 'SI' ? '#10b981' : '#ef4444'}; padding: 2px 8px; border-radius: 12px; font-size: 0.75rem;">${v.contrato || 'SI'}</span></td>
            <td>${contratista}</td>
            <td>${v.doc_contratista || 'N/A'}</td>
            <td>${v.titular_contrato || 'N/A'}</td>
            <td>${v.licencia_transito || 'N/A'}</td>
            <td>${v.conductor}</td>
            <td>${v.cedula_conductor || 'N/A'}</td>
            <td>${v.telefono_conductor || 'N/A'}</td>
            <td>${v.modelo || 'N/A'}</td>
            <td>${formatFecha(v.soat_vencimiento)}</td>
            <td>${formatFecha(v.tecnomecanica_vencimiento)}</td>
            <td>${formatFecha(v.inspeccion_sanitaria_vencimiento)}</td>
            <td>${formatFecha(v.fumigacion_vencimiento)}</td>
            <td>${formatFecha(v.carnet_bpm_vencimiento)}</td>
            <td>${formatFecha(v.licencia_conduccion_vencimiento)}</td>
            <td>${v.arl_afiliacion || 'N/A'}</td>
            <td>${v.eps_afiliacion || 'N/A'}</td>
            <td>${formatFecha(v.examenes_medicos_vencimiento)}</td>
            <td>${v.documentacion_completa === false
                ? '<span style="background:rgba(239,68,68,0.15);color:#ef4444;border:1px solid rgba(239,68,68,0.3);padding:2px 8px;border-radius:12px;font-size:0.72rem;font-weight:700;">Sin Docs</span>'
                : '<span style="background:rgba(34,197,94,0.15);color:#22c55e;border:1px solid rgba(34,197,94,0.3);padding:2px 8px;border-radius:12px;font-size:0.72rem;font-weight:700;">Docs OK</span>'}</td>
            <td>${statusBadge}</td>
            <td class="actions-cell">
                <button class="btn-icon edit" onclick="abrirModalEditarVehiculo('${v.id}')" title="Editar Vehículo y Documentación">
                    <i class="ri-edit-line"></i>
                </button>
                <button class="btn-icon" onclick="abrirModalTraspasoVehiculo('${v.id}')" title="Cambio de Dueño / Traspaso" style="background:rgba(245,158,11,0.12); border-color:rgba(245,158,11,0.35); color:#f59e0b; margin-left:2px;">
                    <i class="ri-exchange-line"></i>
                </button>
                <button class="btn-icon ${estado === 'activo' ? 'delete' : 'edit'}" onclick="toggleEstadoVehiculo('${v.id}', '${estado}', '${v.placa}')" title="Cambiar Estado">
                    <i class="${estado === 'activo' ? 'ri-close-circle-line' : estado === 'temporal' ? 'ri-checkbox-circle-line' : 'ri-checkbox-circle-line'}"></i>
                </button>
                <button class="btn-icon delete" onclick="confirmarEliminarVehiculo('${v.id}', '${v.placa}')" title="Eliminar Vehículo" style="background:rgba(239,68,68,0.08); border-color:rgba(239,68,68,0.3); color:#ef4444; margin-left:2px;">
                    <i class="ri-delete-bin-line"></i>
                </button>
            </td>
        `;
        fragment.appendChild(tr);
    });

    tbody.innerHTML = "";
    tbody.appendChild(fragment);

    // Actualizar Panel de Alertas
    if (totalVencidosGral > 0) {
        if (kpiVencidos) kpiVencidos.style.display = 'flex';
        if (countVencidos) countVencidos.innerText = totalVencidosGral;
        if (panelAlertas) panelAlertas.style.display = 'block';
        if (listaAlertas) listaAlertas.innerHTML = htmlAlertas;
    } else {
        if (kpiVencidos) kpiVencidos.style.display = 'none';
        if (panelAlertas) panelAlertas.style.display = 'none';
    }
}

// Búsqueda de vehículos con Debounce para evitar lag al escribir
const buscarVehiculosDebounced = debounce(() => {
    listarVehiculos();
}, 300);

async function exportarVehiculosExcel() {
    try {
        Swal.fire({
            title: 'Preparando Excel...',
            text: 'Obteniendo base de datos de vehículos',
            allowOutsideClick: false,
            didOpen: () => Swal.showLoading(),
            background: '#1e293b',
            color: '#fff'
        });

        // Siempre exportamos lo que está en memoria (que es lo de la empresa actual)
        // Solo se exportan vehículos activos y temporales (no eliminados)
        const data = (FLOTA_VEHICULOS || []).filter(v => {
            const est = _resolverEstadoVehiculo(v);
            return est === 'activo' || est === 'temporal';
        });

        if (!data || data.length === 0) {
            Swal.close();
            return Swal.fire({ icon: 'info', title: 'Sin datos', text: 'No hay vehículos activos o temporales para exportar.', background: '#1e293b', color: '#fff' });
        }

        // Mapear campos para Excel
        const datosMapeados = data.map(v => ({
            'Placa': v.placa,
            'Estado': _resolverEstadoVehiculo(v).toUpperCase(),
            'Proveedor': v.proveedor || 'N/A',
            'Carrocería': v.carroceria || 'N/A',
            'Capacidad': v.capacidad || 'N/A',
            'Servicio': v.servicio || 'N/A',
            'Contrato': v.contrato || 'SI',
            'Conductor': v.conductor || 'N/A',
            'Cédula Conductor': v.cedula_conductor || 'N/A',
            'Teléfono': v.telefono_conductor || 'N/A',
            'Modelo': v.modelo || 'N/A',
            'Contratista': v.contratista || MAPA_CONTRATISTAS[v.placa] || 'N/A',
            'Cédula Contratista': v.doc_contratista || v.cedula_conductor || 'N/A',
            'Titular Contrato': v.titular_contrato || 'N/A',
            'Licencia Tránsito': v.licencia_transito || 'N/A',
            'SOAT Venc.': v.soat_vencimiento || 'N/A',
            'Tecnomecánica Venc.': v.tecnomecanica_vencimiento || 'N/A',
            'Inspec. Sanitaria Venc.': v.inspeccion_sanitaria_vencimiento || 'N/A',
            'Fumigación Venc.': v.fumigacion_vencimiento || 'N/A',
            'BPM Venc.': v.carnet_bpm_vencimiento || 'N/A',
            'Licencia Cond. Venc.': v.licencia_conduccion_vencimiento || 'N/A',
            'No. Licencia': v.num_licencia_conduccion || 'N/A',
            'ARL': v.arl_afiliacion || 'N/A',
            'EPS': v.eps_afiliacion || 'N/A',
            'Exámenes Médicos Venc.': v.examenes_medicos_vencimiento || 'N/A',
            'Empresa': v.razon_social || 'TYM'
        }));

        const wb = XLSX.utils.book_new();
        const ws = XLSX.utils.json_to_sheet(datosMapeados);

        // Ajustar anchos de columna básicos
        const wscols = [
            { wch: 10 }, { wch: 25 }, { wch: 15 }, { wch: 15 }, { wch: 15 },
            { wch: 25 }, { wch: 15 }, { wch: 25 }, { wch: 15 }, { wch: 15 },
            { wch: 15 }, { wch: 15 }, { wch: 15 }, { wch: 15 }, { wch: 15 }
        ];
        ws['!cols'] = wscols;

        XLSX.utils.book_append_sheet(wb, ws, "Vehiculos");

        const fechaStr = new Date().toISOString().split('T')[0];
        const nombreArchivo = `Reporte_Vehiculos_${CURRENT_RAZON_SOCIAL}_${fechaStr}.xlsx`;

        XLSX.writeFile(wb, nombreArchivo);

        Swal.fire({
            icon: 'success',
            title: '¡Éxito!',
            text: 'Archivo descargado correctamente.',
            timer: 2000,
            showConfirmButton: false,
            background: '#1e293b',
            color: '#fff'
        });

    } catch (error) {
        console.error('Error al exportar Excel:', error);
        Swal.fire({ icon: 'error', title: 'Error', text: 'No se pudo generar el Excel.', background: '#1e293b', color: '#fff' });
    }
}

async function abrirModalEditarVehiculo(id) {
    const v = FLOTA_VEHICULOS.find(veh => veh.id === id);
    if (!v) return;

    ID_VEHICULO_EDITANDO = id;

    // Poblar campos base
    document.getElementById("edit-vehiculo-placa").value = v.placa;
    document.getElementById("edit-vehiculo-conductor").value = v.conductor;
    document.getElementById("edit-vehiculo-proveedor").value = v.proveedor || "";
    document.getElementById("edit-vehiculo-cedula_conductor").value = v.cedula_conductor || "";
    document.getElementById("edit-vehiculo-telefono_conductor").value = v.telefono_conductor || "";
    document.getElementById("edit-vehiculo-modelo").value = v.modelo || "";
    document.getElementById("edit-vehiculo-carroceria").value = v.carroceria || "";
    document.getElementById("edit-vehiculo-capacidad").value = v.capacidad || "";
    document.getElementById("edit-vehiculo-servicio").value = v.servicio || "";
    document.getElementById("edit-vehiculo-contrato").value = v.contrato || "SI";
    document.getElementById("edit-vehiculo-contratista").value = v.contratista || MAPA_CONTRATISTAS[v.placa] || "";
    document.getElementById("edit-vehiculo-doc_contratista").value = v.doc_contratista || "";
    document.getElementById("edit-vehiculo-titular_contrato").value = v.titular_contrato || "";
    document.getElementById("edit-vehiculo-licencia_transito").value = v.licencia_transito || "";

    // Poblar fechas y documentos
    const camposFecha = [
        'soat_vencimiento', 'tecnomecanica_vencimiento', 'inspeccion_sanitaria_vencimiento',
        'fumigacion_vencimiento', 'carnet_bpm_vencimiento', 'licencia_conduccion_vencimiento',
        'examenes_medicos_vencimiento'
    ];

    camposFecha.forEach(f => {
        const el = document.getElementById(`edit-vehiculo-${f}`);
        if (el) el.value = v[f] || "";
    });

    // Poblar campos texto adicionales
    document.getElementById("edit-vehiculo-num_licencia_conduccion").value = v.num_licencia_conduccion || "";
    document.getElementById("edit-vehiculo-arl_afiliacion").value = v.arl_afiliacion || "";
    document.getElementById("edit-vehiculo-eps_afiliacion").value = v.eps_afiliacion || "";

    const chkDocs = document.getElementById("edit-vehiculo-documentacion_completa");
    if (chkDocs) chkDocs.checked = v.documentacion_completa !== false;

    const setDocLink = (elId, url) => {
        const el = document.getElementById(elId);
        if (!el) return;
        el.innerHTML = url ? `<a href="${url}" target="_blank" style="color:#38bdf8;text-decoration:underline;">Ver archivo actual</a>` : '';
    };
    setDocLink('link-doc-soat', v.doc_url_soat);
    setDocLink('link-doc-tecno', v.doc_url_tecnomecanica);
    setDocLink('link-doc-licencia', v.doc_url_licencia_transito);
    setDocLink('link-doc-contrato', v.doc_url_contrato);

    ['edit-vehiculo-file-soat', 'edit-vehiculo-file-tecno', 'edit-vehiculo-file-licencia', 'edit-vehiculo-file-contrato'].forEach(fid => {
        const fEl = document.getElementById(fid);
        if (fEl) fEl.value = '';
    });

    document.getElementById("modalEdicionVehiculo").classList.add("visible");
}

function ocultarModalVehiculo() {
    document.getElementById("modalEdicionVehiculo").classList.remove("visible");
}

let ID_VEHICULO_TRASPASO = null;

async function abrirModalTraspasoVehiculo(id) {
    const v = FLOTA_VEHICULOS.find(item => item.id === id);
    if (!v) return;
    ID_VEHICULO_TRASPASO = id;

    document.getElementById('traspaso-placa-titulo').textContent = v.placa;
    document.getElementById('traspaso-contratista').value = '';
    document.getElementById('traspaso-doc-contratista').value = '';
    document.getElementById('traspaso-titular').value = '';
    document.getElementById('traspaso-conductor').value = v.conductor || '';
    document.getElementById('traspaso-cedula-conductor').value = v.cedula_conductor || '';
    document.getElementById('traspaso-telefono-conductor').value = v.telefono_conductor || '';
    document.getElementById('traspaso-observaciones').value = '';
    document.getElementById('traspaso-docs-completos').checked = false;

    const histEl = document.getElementById('historialDuenosVehiculo');
    if (histEl) histEl.innerHTML = '<span style="color:#94a3b8;">Cargando historial...</span>';

    document.getElementById('modalTraspasoVehiculo').classList.add('visible');

    const resHist = await SupabaseClient.vehiculos.obtenerHistorialDuenos(id);
    if (histEl) {
        if (!resHist.success || resHist.data.length === 0) {
            histEl.innerHTML = `<span style="color:#64748b;">Sin traspasos previos. Dueño actual: <strong>${v.contratista || 'N/A'}</strong> (${v.doc_contratista || 'Sin cédula'})</span>`;
        } else {
            histEl.innerHTML = resHist.data.map(h => `
                <div style="padding:6px 8px; border-bottom:1px solid rgba(255,255,255,0.06);">
                    <span style="color:#94a3b8;">${new Date(h.fecha_traspaso).toLocaleDateString('es-CO')}</span> ·
                    <strong>${h.dueno_anterior}</strong> (${h.doc_anterior}) →
                    <strong style="color:#fbbf24;">${h.dueno_nuevo}</strong> (${h.doc_nuevo})
                    ${h.observaciones ? `<div style="color:#64748b;font-size:0.75rem;">${h.observaciones}</div>` : ''}
                </div>
            `).join('');
        }
    }
}

function ocultarModalTraspaso() {
    document.getElementById('modalTraspasoVehiculo')?.classList.remove('visible');
}

async function guardarTraspasoVehiculo() {
    if (!ID_VEHICULO_TRASPASO) return;
    const contratista = document.getElementById('traspaso-contratista')?.value?.trim() || '';
    const doc_contratista = document.getElementById('traspaso-doc-contratista')?.value?.trim() || '';

    if (!contratista || !doc_contratista) {
        return Swal.fire({
            icon: 'warning',
            title: 'Datos del nuevo dueño requeridos',
            text: 'Debes ingresar el nombre y la cédula/NIT del nuevo dueño.',
            background: '#1e293b', color: '#fff'
        });
    }

    const datosTraspaso = {
        contratista,
        doc_contratista,
        titular_contrato: document.getElementById('traspaso-titular')?.value?.trim() || contratista,
        conductor: document.getElementById('traspaso-conductor')?.value?.trim() || '',
        cedula_conductor: document.getElementById('traspaso-cedula-conductor')?.value?.trim() || '',
        telefono_conductor: document.getElementById('traspaso-telefono-conductor')?.value?.trim() || '',
        observaciones: document.getElementById('traspaso-observaciones')?.value?.trim() || '',
        documentacion_completa: document.getElementById('traspaso-docs-completos')?.checked || false
    };

    Swal.fire({ title: 'Registrando cambio de dueño...', allowOutsideClick: false, didOpen: () => Swal.showLoading(), background: '#1e293b', color: '#fff' });

    const res = await SupabaseClient.vehiculos.registrarTraspaso(ID_VEHICULO_TRASPASO, datosTraspaso);
    if (!res.success) {
        return Swal.fire({ icon: 'error', title: 'Error', text: res.error || 'No se pudo registrar el traspaso.', background: '#1e293b', color: '#fff' });
    }

    const idx = FLOTA_VEHICULOS.findIndex(v => v.id === ID_VEHICULO_TRASPASO);
    if (idx !== -1 && res.data) {
        FLOTA_VEHICULOS[idx] = { ...FLOTA_VEHICULOS[idx], ...res.data };
    }
    await listarVehiculos();
    ocultarModalTraspaso();

    Swal.fire({
        icon: 'success',
        title: 'Cambio de dueño registrado',
        text: datosTraspaso.documentacion_completa
            ? 'Datos del nuevo dueño actualizados y documentación verificada.'
            : 'Datos actualizados. El vehículo quedó bloqueado para fletes hasta que Gestión Humana cargue y apruebe la documentación del nuevo dueño.',
        background: '#1e293b', color: '#fff'
    });
}

async function guardarCambiosVehiculo() {
    const id = ID_VEHICULO_EDITANDO;
    const vData = {
        placa: document.getElementById("edit-vehiculo-placa").value.toUpperCase().replace(/[\s-]/g, '').trim(),
        conductor: document.getElementById("edit-vehiculo-conductor").value.trim(),
        proveedor: document.getElementById("edit-vehiculo-proveedor").value,
        cedula_conductor: document.getElementById("edit-vehiculo-cedula_conductor").value.trim(),
        telefono_conductor: document.getElementById("edit-vehiculo-telefono_conductor").value.trim(),
        modelo: document.getElementById("edit-vehiculo-modelo").value.trim(),
        carroceria: document.getElementById("edit-vehiculo-carroceria").value.trim(),
        capacidad: document.getElementById("edit-vehiculo-capacidad").value.trim(),
        servicio: document.getElementById("edit-vehiculo-servicio").value.trim(),
        contrato: document.getElementById("edit-vehiculo-contrato").value || "SI",
        contratista: document.getElementById("edit-vehiculo-contratista").value.trim(),
        doc_contratista: document.getElementById("edit-vehiculo-doc_contratista").value.trim(),
        titular_contrato: document.getElementById("edit-vehiculo-titular_contrato").value.trim(),
        licencia_transito: document.getElementById("edit-vehiculo-licencia_transito").value.trim(),
        soat_vencimiento: document.getElementById("edit-vehiculo-soat_vencimiento").value || null,
        tecnomecanica_vencimiento: document.getElementById("edit-vehiculo-tecnomecanica_vencimiento").value || null,
        inspeccion_sanitaria_vencimiento: document.getElementById("edit-vehiculo-inspeccion_sanitaria_vencimiento").value || null,
        fumigacion_vencimiento: document.getElementById("edit-vehiculo-fumigacion_vencimiento").value || null,
        carnet_bpm_vencimiento: document.getElementById("edit-vehiculo-carnet_bpm_vencimiento").value || null,
        licencia_conduccion_vencimiento: document.getElementById("edit-vehiculo-licencia_conduccion_vencimiento").value || null,
        num_licencia_conduccion: document.getElementById("edit-vehiculo-num_licencia_conduccion").value.trim(),
        arl_afiliacion: document.getElementById("edit-vehiculo-arl_afiliacion").value.trim(),
        examenes_medicos_vencimiento: document.getElementById("edit-vehiculo-examenes_medicos_vencimiento").value || null,
        eps_afiliacion: document.getElementById("edit-vehiculo-eps_afiliacion").value.trim(),
        documentacion_completa: document.getElementById("edit-vehiculo-documentacion_completa")?.checked ?? true
    };

    if (!vData.placa || !vData.conductor) {
        return Swal.fire({ icon: 'warning', title: 'Atención', text: 'Placa y conductor son obligatorios', background: '#1e293b', color: '#fff' });
    }

    // Subir archivos adjuntos si fueron seleccionados
    const archivos = [
        { inputId: 'edit-vehiculo-file-soat', tipo: 'soat', col: 'doc_url_soat' },
        { inputId: 'edit-vehiculo-file-tecno', tipo: 'tecnomecanica', col: 'doc_url_tecnomecanica' },
        { inputId: 'edit-vehiculo-file-licencia', tipo: 'licencia_transito', col: 'doc_url_licencia_transito' },
        { inputId: 'edit-vehiculo-file-contrato', tipo: 'contrato', col: 'doc_url_contrato' }
    ];
    for (const item of archivos) {
        const fileInput = document.getElementById(item.inputId);
        if (fileInput?.files?.length > 0) {
            const up = await SupabaseClient.vehiculos.subirDocumento(vData.placa, item.tipo, fileInput.files[0]);
            if (up.success) {
                vData[item.col] = up.url;
            }
        }
    }
    if (vData.documentacion_completa) {
        vData.fecha_actualizacion_docs = new Date().toISOString();
    }

    // Pre-check: ¿La placa ya existe en otro vehículo?
    const existePlaca = FLOTA_VEHICULOS.find(v => v.placa === vData.placa && v.id !== id);
    if (existePlaca) {
        return Swal.fire({
            icon: 'error',
            title: 'Placa Duplicada',
            text: `Ya existe otro vehículo registrado con la placa ${vData.placa}.`,
            background: '#1e293b',
            color: '#fff'
        });
    }

    Swal.fire({ title: 'Guardando...', allowOutsideClick: false, didOpen: () => Swal.showLoading(), background: '#1e293b', color: '#fff' });

    try {
        console.log("📝 Enviando actualización de vehículo:", id, vData);
        const result = await SupabaseClient.vehiculos.update(id, vData);

        if (result.success) {
            // OPTIMIZACIÓN: Actualizar cache local en lugar de recargar TODO
            const index = FLOTA_VEHICULOS.findIndex(v => v.id === id);
            if (index !== -1) {
                FLOTA_VEHICULOS[index] = { ...FLOTA_VEHICULOS[index], ...vData };
            }

            await listarVehiculos(); // Esto ahora usará el cache actualizado
            ocultarModalVehiculo();
            Swal.fire({ icon: 'success', title: 'Actualizado', text: 'Vehículo actualizado correctamente', timer: 1500, showConfirmButton: false, background: '#1e293b', color: '#fff' });
        } else {
            console.error("❌ Error al actualizar vehículo:", result.error);
            Swal.fire({
                icon: 'error',
                title: 'Error al Guardar',
                text: 'No se pudo actualizar el vehículo: ' + (result.error || 'Error desconocido'),
                background: '#1e293b',
                color: '#fff'
            });
        }
    } catch (e) {
        console.error("❌ Error Crítico en guardarCambiosVehiculo:", e);
        Swal.fire({ icon: 'error', title: 'Error Crítico', text: 'Ocurrió un error inesperado al procesar la solicitud.', background: '#1e293b', color: '#fff' });
    }
}

async function toggleEstadoVehiculo(id, estadoActual, placa) {
    const OPCIONES = [
        { key: 'activo',   label: 'Activo',    desc: 'Puede registrar fletes',        icon: 'ri-checkbox-circle-line', color: '#10b981', bg: 'rgba(16,185,129,0.12)'  },
        { key: 'temporal', label: 'Temporal',  desc: 'Habilitado temporalmente',       icon: 'ri-time-line',            color: '#f97316', bg: 'rgba(249,115,22,0.12)'  },
        { key: 'inactivo', label: 'Inactivo',  desc: 'No puede registrar fletes',      icon: 'ri-close-circle-line',    color: '#ef4444', bg: 'rgba(239,68,68,0.12)'   },
    ];

    const botonesHtml = OPCIONES
        .filter(o => o.key !== estadoActual)
        .map(o => `
            <button type="button"
                data-estado="${o.key}"
                style="
                    display:flex; align-items:center; gap:12px;
                    width:100%; padding:12px 16px; margin-bottom:8px;
                    background:${o.bg}; border:1px solid ${o.color}40;
                    border-radius:10px; cursor:pointer; transition:all 0.2s;
                    color:#f8fafc; text-align:left;
                "
                onmouseover="this.style.background='${o.bg.replace('0.12','0.22')}'; this.style.borderColor='${o.color}99';"
                onmouseout="this.style.background='${o.bg}'; this.style.borderColor='${o.color}40';"
                onclick="Swal.clickConfirm(); this.closest('.swal2-popup').setAttribute('data-chosen','${o.key}')">
                <i class="${o.icon}" style="font-size:1.4rem; color:${o.color}; flex-shrink:0;"></i>
                <span>
                    <strong style="color:${o.color}; display:block; font-size:0.95rem;">${o.label}</strong>
                    <span style="color:#94a3b8; font-size:0.8rem;">${o.desc}</span>
                </span>
            </button>
        `).join('');

    const labelActual = OPCIONES.find(o => o.key === estadoActual);
    const popup = await Swal.fire({
        title: `Cambiar estado de <strong>${placa}</strong>`,
        html: `
            <p style="color:#94a3b8; font-size:0.85rem; margin:0 0 16px;">
                Estado actual:
                <span style="color:${labelActual?.color || '#fff'}; font-weight:700;">
                    <i class="${labelActual?.icon || ''}"></i> ${labelActual?.label || estadoActual}
                </span>
            </p>
            <div id="swal-estado-btns">${botonesHtml}</div>
        `,
        showConfirmButton: false,
        showCancelButton: true,
        cancelButtonText: 'Cancelar',
        cancelButtonColor: '#64748b',
        background: '#1e293b',
        color: '#f8fafc',
        width: 420,
        didOpen: (popup) => { popup.setAttribute('data-chosen', ''); }
    });

    // Leer la opción elegida del atributo que seteamos al hacer click
    const nuevoEstado = document.querySelector('.swal2-popup')?.getAttribute('data-chosen') || '';
    if (!nuevoEstado || popup.isDismissed) return;

    // Calcular campos a actualizar (activo booleano + estado_vehiculo texto)
    const activo = nuevoEstado === 'activo';
    const result = await SupabaseClient.vehiculos.update(id, {
        activo,
        estado_vehiculo: nuevoEstado
    });

    if (result.success) {
        // Parchear cache local en lugar de descartar todo
        const idx = FLOTA_VEHICULOS.findIndex(v => v.id === id);
        if (idx !== -1) {
            FLOTA_VEHICULOS[idx].activo = activo;
            FLOTA_VEHICULOS[idx].estado_vehiculo = nuevoEstado;
        }
        await listarVehiculos();
        await actualizarKPI();

        const labelEstado = { activo: 'Activado', temporal: 'Marcado como Temporal', inactivo: 'Inactivado' };
        Swal.fire({
            title: labelEstado[nuevoEstado] || 'Actualizado',
            icon: 'success',
            timer: 1500,
            showConfirmButton: false,
            background: '#1e293b',
            color: '#f8fafc'
        });
    } else {
        Swal.fire({ icon: 'error', title: 'Error', text: 'No se pudo actualizar el estado del vehículo.', background: '#1e293b', color: '#f8fafc' });
    }
}

/**
 * Confirmación y ejecución de eliminación de vehículo (soft-delete).
 * El vehículo queda en la BD con estado 'eliminado' para preservar
 * el historial de fletes, pero desaparece de todas las listas.
 */
async function confirmarEliminarVehiculo(id, placa) {
    const { isConfirmed } = await Swal.fire({
        title: `<span style="color:#ef4444;"><i class="ri-delete-bin-line"></i> Eliminar Vehículo</span>`,
        html: `
            <p style="color:#94a3b8; margin:0 0 12px;">
                ¿Estás seguro de que deseas eliminar el vehículo<br>
                <strong style="color:#f8fafc; font-size:1.1rem;">${placa}</strong>?
            </p>
            <div style="background:rgba(239,68,68,0.08); border:1px solid rgba(239,68,68,0.3);
                        border-radius:8px; padding:10px 14px; font-size:0.82rem; color:#fca5a5; text-align:left;">
                <i class="ri-information-line"></i>
                El vehículo <strong>no se borrará físicamente</strong> de la base de datos —
                su historial de fletes se conserva — pero dejará de aparecer
                en la lista de flota y en los registros de nuevos fletes.
            </div>
        `,
        icon: 'warning',
        showCancelButton: true,
        confirmButtonText: '<i class="ri-delete-bin-line"></i> Sí, eliminar',
        cancelButtonText: 'Cancelar',
        confirmButtonColor: '#ef4444',
        cancelButtonColor: '#475569',
        background: '#1e293b',
        color: '#f8fafc',
        reverseButtons: true
    });

    if (!isConfirmed) return;

    Swal.fire({ title: 'Eliminando...', allowOutsideClick: false, didOpen: () => Swal.showLoading(), background: '#1e293b', color: '#fff' });

    try {
        const result = await SupabaseClient.vehiculos.delete(id);

        if (result.success) {
            // Actualizar cache local: marcar como eliminado (sin recargar todo)
            const idx = FLOTA_VEHICULOS.findIndex(v => v.id === id);
            if (idx !== -1) {
                FLOTA_VEHICULOS[idx].estado_vehiculo = 'eliminado';
                FLOTA_VEHICULOS[idx].activo = false;
            }

            await listarVehiculos();
            await actualizarKPI();

            Swal.fire({
                title: 'Eliminado',
                text: `El vehículo ${placa} fue eliminado de la flota.`,
                icon: 'success',
                timer: 2000,
                showConfirmButton: false,
                background: '#1e293b',
                color: '#f8fafc'
            });
        } else {
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: 'No se pudo eliminar el vehículo: ' + (result.error || 'Error desconocido'),
                background: '#1e293b',
                color: '#f8fafc'
            });
        }
    } catch (e) {
        console.error('❌ Error en confirmarEliminarVehiculo:', e);
        Swal.fire({ icon: 'error', title: 'Error Crítico', text: 'Ocurrió un error inesperado.', background: '#1e293b', color: '#fff' });
    }
}

async function registrarVehiculoOperario() {
    const getVal = (id) => document.getElementById(id)?.value?.trim() || "";

    const placa = getVal("op_placa").toUpperCase().replace(/[\s-]/g, '');
    const conductor = getVal("op_conductor");
    const proveedor = getVal("op_proveedor");
    const cedula_conductor = getVal("op_cedula_conductor");
    const telefono_conductor = getVal("op_telefono_conductor");
    const modelo = getVal("op_modelo") || "Estándar";
    const carroceria = getVal("op_carroceria");
    const capacidad = getVal("op_capacidad");
    const servicio = getVal("op_servicio");
    const contrato = getVal("op_contrato") || "SI";
    const contratista = getVal("op_contratista") || MAPA_CONTRATISTAS[placa] || "N/A";
    const doc_contratista = getVal("op_doc_contratista");
    const titular_contrato = getVal("op_titular_contrato");
    const licencia_transito = getVal("op_licencia_transito");

    // Datos Documentación
    const soat_vencimiento = getVal("op_soat_vencimiento") || null;
    const tecnomecanica_vencimiento = getVal("op_tecnomecanica_vencimiento") || null;
    const inspeccion_sanitaria_vencimiento = getVal("op_inspeccion_sanitaria_vencimiento") || null;
    const fumigacion_vencimiento = getVal("op_fumigacion_vencimiento") || null;
    const carnet_bpm_vencimiento = getVal("op_carnet_bpm_vencimiento") || null;
    const licencia_conduccion_vencimiento = getVal("op_licencia_conduccion_vencimiento") || null;
    const num_licencia_conduccion = getVal("op_num_licencia_conduccion");
    const arl_afiliacion = getVal("op_arl_afiliacion");
    const examenes_medicos_vencimiento = getVal("op_examenes_medicos_vencimiento") || null;
    const eps_afiliacion = getVal("op_eps_afiliacion");
    const docCheckbox = document.getElementById("op_documentacion_completa")?.checked || false;
    const tieneCamposMinimos = !!(doc_contratista && licencia_transito && soat_vencimiento && tecnomecanica_vencimiento);
    const documentacion_completa = docCheckbox || tieneCamposMinimos;

    if (!placa || !conductor) {
        return Swal.fire({ icon: 'warning', title: 'Faltan Datos', text: 'Ingrese Placa y Conductor', background: '#1a1a1a', color: '#fff' });
    }

    Swal.fire({ title: 'Registrando...', allowOutsideClick: false, didOpen: () => Swal.showLoading(), background: '#1a1a1a', color: '#fff' });

    try {
        const sesion = await SupabaseClient.auth.getSession();
        const userId = sesion?.user?.id || sesion?.session?.user?.id;

        const result = await SupabaseClient.vehiculos.create({
            placa,
            conductor,
            proveedor,
            cedula_conductor,
            telefono_conductor,
            modelo,
            carroceria,
            capacidad,
            servicio,
            contrato,
            contratista,
            doc_contratista,
            titular_contrato,
            licencia_transito,
            soat_vencimiento,
            tecnomecanica_vencimiento,
            inspeccion_sanitaria_vencimiento,
            fumigacion_vencimiento,
            carnet_bpm_vencimiento,
            licencia_conduccion_vencimiento,
            num_licencia_conduccion,
            arl_afiliacion,
            examenes_medicos_vencimiento,
            eps_afiliacion,
            documentacion_completa,
            fecha_actualizacion_docs: documentacion_completa ? new Date().toISOString() : null,
            created_by: userId
        });

        if (result.success) {
            FLOTA_VEHICULOS = []; // Forzar recarga completa para incluir el nuevo registro con ID
            await listarVehiculos();
            await actualizarKPI();

            // Limpiar campos manualmente
            const inputs = document.querySelectorAll('#operario-vehiculos .input-group input');
            inputs.forEach(i => { if (i.type === 'checkbox') i.checked = false; else i.value = ""; });

            Swal.fire({
                icon: documentacion_completa ? 'success' : 'warning',
                title: 'Vehículo Registrado',
                text: documentacion_completa
                    ? 'El vehículo y su documentación fueron guardados exitosamente.'
                    : 'Vehículo guardado SIN documentación completa. No se le podrán asignar fletes hasta completar su documentación.',
                timer: documentacion_completa ? 1500 : 3500,
                showConfirmButton: !documentacion_completa,
                background: '#1a1a1a', color: '#fff'
            });
        } else {
            Swal.fire({
                icon: 'error',
                title: 'Error de Registro',
                text: 'No se pudo registrar el vehículo: ' + (result.error || 'Asegúrate de haber ejecutado el SQL en Supabase.'),
                background: '#1a1a1a',
                color: '#fff'
            });
        }
    } catch (e) {
        console.error("Error en registrarVehiculoOperario:", e);
        Swal.fire({ icon: 'error', title: 'Error Crítico', text: 'Ocurrió un error inesperado al registrar el vehículo.', background: '#1a1a1a', color: '#fff' });
    }
}

// ==========================================================
// 💰 CÁLCULO DE TOTALES BASADO EN POBLACIÓN
// ==========================================================

// Precios por población
const PRECIOS_POBLACION = {
    "AGUADAS": 690000,
    "AGUADAS-PACORA": 728000,
    "AGUILA-ANSERMA NUEVO": 317000,
    "ALCALA ULLOA": 235000,
    "ANSERMA": 332000,
    "ANSERMA NUEVO": 280000,
    "APIA- PUEBLO RICO": 320000,
    "ARABIA - ALTAGRACIA": 230000,
    "ARANZAZU FILADELFIA": 425000,
    "ARGELIA EL CAIRO": 335000,
    "ARGELIA-EL CAIRO": 338000,
    "ARMENIA": 295000,
    "BALBOA LA CELIA": 350000,
    "BELAL RDA SJOSE": 320000,
    "BELEN": 305000,
    "BELEN MISTRATO": 425000,
    "CAICEDONIA": 336000,
    "CAIMO BARCELONA": 315000,
    "CALARCA": 312000,
    "CARTAGO": 250000,
    "CHINCHINA": 250000,
    "CIRCASIA": 294000,
    "CORDOBA PIJAO BVISTA": 350000,
    "CUBA": 200000,
    "DOSQUEBRADAS": 208000,
    "EL AGUILA": 305000,
    "EL AGUILA - VILLANUEVA": 330000,
    "FILANDIA": 350000,
    "GENOVA": 385000,
    "GUATICA": 368000,
    "IRRA LA FELISA LA MERCED": 445000,
    "LA VIRGINIA": 230000,
    "LA VIRGINA -BELALCAZAR": 282000,
    "MANIZALES": 245000,
    "MANIZALES - VILLAMARIA": 325000,
    "MANIZALES-DESDE PEREIRA-CARGA EXTRA": 295000,
    "MARMATO": 499000,
    "MARSELLA": 259000,
    "MISTRATO": 362000,
    "MONTENEGRO": 260000,
    "MONTENEGRO - P TAPAO": 275000,
    "NEIRA": 340000,
    "PACORA": 670000,
    "PALESTINA ARAUCA LA PLATA": 280000,
    "PEREIRA": 208000,
    "PEREIRA-DOSQUEBRADAS": 230000,
    "PUEBLO RICO": 305000,
    "QUIMBAYA": 245000,
    "QUINCHIA": 439000,
    "RIOSUCIO": 545000,
    "SANTA CECILIA": 368000,
    "SANTA ROSA": 212000,
    "SANTUARIO": 284000,
    "SANTUARIO APIA": 284000,
    "SUPIA": 505000,
    "SUPIA-MARMATO": 590000,
    "TEBAIDA": 305000,
    "VITERBO": 323000
};

// Precios BASE para TAT (Poblaciones comunes a UNILEVER y FAMILIA)
const PRECIOS_TAT_BASE = {
    'PEREIRA MM CARRO GRANDE': 230000,
    'PEREIRA-DOSQUEBRADAS': 230000,
    'PEREIRA': 195000,
    'DOSQUEBRADAS': 195000,
    'MANIZALES': 191000,
    'SANTA ROSA DE C': 210000,
    'LA VIRGINIA': 226000,
    'BELEN DE UMBRIA': 318000,
    'MISTRATO-VITERBO': 435000,
    'VITERBO': 238000,
    'BELALCAZAR-SAN JOSE': 290000,
    'BELALCAZAR-SAN JOSE-VITERBO': 369000,
    'MARSELLA': 226000,
    'BALBOA-LA CELIA': 277000,
    'SANTUARIO': 265000,
    'APIA': 265000,
    'SANTUARIO APIA': 350000,
    'PUEBLO RICO': 316000,
    'SANTA CECILIA': 395000,
    'PUEBLO RICO-SANTA CECILIA': 435000,
    'MANIZALES MM': 300000,
    'MANIZALES DESDE PEREIRA': 300000,
    'CHINCHINA': 250000,
    'CHINCHINA CON CROSDOQUI': 302000,
    'MANIZALES- LA PLATA- CHINCHINA': 400000,
    'PALESTINA': 226000,
    'ARAUCA': 260000,
    'PALESTINA-ARAUCA': 270000,
    'ARAUCA DESDE BODEGA': 377000,
    'MANIZALES- ARAUCA- QUINCHIA': 437000,
    'SUPIA': 490000,
    'SUPIA-SAN LORENZO': 500000,
    'RIOSUCIO-BONAFON': 550000,
    'ANSERMA': 437000,
    'QUINCHIA-IRRA-41': 408000,
    'PACORA-AGUADAS': 728000,
    'SALAMINA-ARANZASU-NEIRA MM': 487000,
    'MARMATO - LA MERCED-FILADELFIA': 474000,
    'NEIRA': 321000,
    'NEIRA- ARAUCA': 360000,
    'GUATICA-RISARALDA': 437000,
    'MANIZALES CROS': 191000,
};

// Precios ESPECIFICOS para TAT (Combinando base + mayoristas propios)
const PRECIOS_TAT_UNILEVER = {
    ...PRECIOS_TAT_BASE,
    'NEGOCIACIÓN MYMY 1-4 MILLONES': 80000,
    'NEGOCIACIÓN MY1-8 MILLONES': 200000,
    'NEGOCIACION 8-15 MILLONES': 250000,
    'NEGOCIACION MY +15 MILLONES': 300000
};

const PRECIOS_TAT_FAMILIA = {
    'DOSQUEBRADAS': 210000,
    'DOSQUEBRADAS TODO': 290000,
    'VITERBO': 280000,
    'LA VIRGINIA': 235000,
    'LA VIRGINIA-VITERBO': 350000,
    'PEREIRA': 210000,
    'SANTA ROSA': 215000,
    'SANTA ROSA-CENTRO PEREIRA': 300000,
    'MARSELLA-COMBIA': 250000,
    'CENTRO-MARSELLA-COMBIA': 320000,
    'CUBA': 210000,
    'CUBA-CENTRO': 250000,
    'PUEBLO RICO-SANTA CECILIA': 470000,
    'QUINCHIA': 450000,
    'GUATICA': 378000,
    'QUINCHIA-GUATICA': 600000,
    'APIA-SANTUARIO': 310000,
    'LA CELIA-BALBOA': 290000,
    'APIA SANTURIO-CELIA-BALBOA': 400000,
    'MISTRATO': 350000,
    'BELEN': 328000,
    'BELEN-MISTRATO': 400000,
    'SAN JOSE-BELALCAZAR': 325000,
    'SAN JOSE-BELALCAZAR-PAQUE INDUSTRIAL': 360000,
};

// Precios ESPECIFICOS para TAT-POSTOBON
const PRECIOS_TAT_POSTOBON = {
    'PEREIRA': 250000,
    'DOSQUEBRADAS': 240000
};

// Mantenemos este para los reportes unificados
const PRECIOS_TAT_UNIFICADO = {
    ...PRECIOS_TAT_UNILEVER,
    ...PRECIOS_TAT_FAMILIA,
    ...PRECIOS_TAT_POSTOBON
};

// Precios ESPECIFICOS para ALPINA y FLEISCHMANN (Actualizado 2026)
const PRECIOS_ALPINA = {
    "AGUADAS PACORA": 800000,
    "ARANZAZU FILADELFIA": 460000,
    "PACORA SALAMINA": 725000,
    "NEIRA": 368000,
    "CHINCHINA": 272000,
    "RDA S JOSE BELALCAZAR": 346000,
    "PALESTINA ARAUCA": 303000,
    "IRRA LA FELISA VER RIOSUCIO": 530000,
    "QUINCHIA": 470000,
    "RIOSUCIO": 580000,
    "MARMATO LA MERCED": 620000,
    "MARMATO": 565000,
    "SUPIA": 550000,
    "MANIZALES VILLAMARIA": 330000,
    "ALCALA ULLOA": 275000,
    "MONTENEGRO": 300000,
    "MONTENEGRO PTAPAO": 325000,
    "QUIMBAYA": 275000,
    "CAIMO BARCELONA": 360000,
    "FILANDIA": 300000,
    "SALENTO": 300000,
    "CIRCASIA": 300000,
    "CORDOBA PIJAO BVISTA": 379000,
    "CAICEDONIA": 398000,
    "TEBAIDA": 355000,
    "GENOVA": 430000,
    "ARMENIA": 330000,
    "CALARCA": 345000,
    "ANSERMA": 360000,
    "BELEN DE UMBRIA": 360000,
    "GUATICA": 398000,
    "VITERBO": 295000,
    "MISTRATO": 390000,
    "ANSERMA NUEVO 2T": 302000,
    "ARGELIA EL CAIRO": 370000,
    "EL AGUILA": 335000,
    "EL AGUILA VILLA NUEVA": 360000,
    "BALBOA LA CELIA": 325000,
    "LA VIRGINIA": 255000,
    "PUEBLO RICO": 370000,
    "SANTA CECILIA": 450000,
    "SANTUARIO": 330000,
    "APIA": 330000,
    "SANTA ROSA": 238000,
    "PEREIRA-DOSQUEBRADAS": 224000,
    "CARTAGO": 290000,
    "MARSELLA": 290000,
    "ARABIA ALTAGRACIA": 235000,
    "ARMENIA FLEISCHMANN": 350000,
    "SANTA ROSA FLEISCHMANN": 300000,
    "PEREIRA FLEISCHMANN": 230000,
    "CHINCHINA SUPERMERCADO": 320000,
    "RIOSUCIO-SUPIA SUPERMERCADO": 625000,
    "ARMENIA SUPERMERCADO": 350000,
    "CALARCA SUPERMERCADO": 370000,
    "MANIZALES SUPERMERCADO": 365000
};

// Precios ESPECIFICOS para ZENU (Actualizado 2026)
const PRECIOS_ZENU = {
    "PEREIRA": 224000,
    "DOSQUEBRADAS": 224000,
    "CARTAGO": 290000,
    "SANTA ROSA": 228000,
    "BELEN": 329000,
    "ARGELIA-EL CAIRO": 365000,
    "ARABIA-ALTAGRACIA": 248000,
    "MARSELLA": 280000,
    "BALBOA LA CELIA": 378000,
    "LA VIRGINA -BELALCAZAR": 304000,
    "PEREIRA-DOSQUEBRADAS": 248000,
    "BELEN MISTRATO": 459000,
    "AGUILA-ANSERMA NUEVO": 295000,
    "VITERBO": 348000,
    "APIA- PUEBLO RICO": 345000,
    "SANTUARIO": 306000
};

// Precios ESPECIFICOS para POLAR
const PRECIOS_POLAR = {
    "ARMENIA": 295000,
    "MANIZALES-DESDE PEREIRA-CARGA EXTRA": 300000,
    "MANIZALES": 205000,
    "PEREIRA-DOSQUEBRADAS": 230000
};

const COSTO_ADICIONAL = 60000;
const COSTO_POR_AUXILIAR = 30000; // Costo adicional por cada auxiliar

const ZONAS_RISARALDA = ["M9453", "M9454", "M9455", "M9456", "M9457", "M9458", "M9459", "M9460", "M9461", "P7004", "P7005", "P7006", "P7007", "P7005B", "M9450", "M9451", "E7001-RISARALDA", "DOBLE F"];
const POBLACIONES_RISARALDA = [
    "PEREIRA", "DOSQUEBRADAS", "SANTA ROSA", "SANTA ROSA DE C", "LA VIRGINIA",
    "BELEN DE UMBRIA", "BELEN", "MISTRATO", "GUATICA", "QUINCHIA", "APIA",
    "SANTUARIO", "PUEBLO RICO", "SANTA CECILIA", "BALBOA LA CELIA", "BALBOA-LA CELIA",
    "MARSELLA", "SANTUARIO APIA", "APIA- PUEBLO RICO", "BELEN MISTRATO",
    "PUEBLO RICO-SANTA CECILIA", "GUATICA-RISARALDA", "PEREIRA-DOSQUEBRADAS", "PEREIRA FLEISCHMANN",
    "PEREIRA MM CARRO GRANDE", "MANIZALES", "CARTAGO", "CARTAGO 2T", "SAN JOSÉ-BELALCAZAR",
    "ANSERMA", "ANSERMA NUEVO", "ANSERMA NUEVO 2T", "ARGELIA EL CAIRO", "EL AGUILA", "EL AGUILA - VILLANUEVA",
    "ARABIA - ALTAGRACIA", "VITERBO", "CUBA", "ARABIA ALTAGRACIA"
];

const ZONAS_CALDAS = ["M9552", "M9553", "M9554", "M9555", "M9556", "M9557", "M9560", "M9558", "M9559", "P7002", "M9550", "P7000", "P7001", "E7001-CALDAS", "DOBLE F"];
const POBLACIONES_CALDAS = [
    "MANIZALES", "VILLAMARIA", "MANIZALES - VILLAMARIA", "CHINCHINA", "NEIRA", "PALESTINA ARAUCA LA PLATA",
    "ARANZAZU FILADELFIA", "RIOSUCIO", "SUPIA", "MARMATO", "PACORA", "AGUADAS",
    "AGUADAS-PACORA", "SALAMINA - PACORA", "SUPIA-MARMATO", "IRRA LA FELISA LA MERCED", "ANSERMA",
    "BELEN", "VITERBO", "ANSERMA NUEVO", "SAN JOSÉ-BELALCAZAR", "IRRA, LA FELISA, VER RIOSUCIO",
    "CHINCHINA SUPERMERCADO", "RIOSUCIO-SUPIA SUPERMERCADO", "MANIZALES SUPERMERCADO"
];

const ZONAS_QUINDIO = ["M9601", "M9602", "M9603", "M9604", "M9605", "M9606", "M9600", "P7008", "P7009", "P7010", "DOBLE F"];
const POBLACIONES_QUINDIO = [
    "ARMENIA", "ARMENIA 2T", "QUIMBAYA", "MONTENEGRO", "MONTENEGRO - P TAPAO",
    "CALARCA", "CIRCASIA", "LA TEBAIDA", "TEBAIDA", "FILANDIA", "SALENTO",
    "GENOVA", "PIJAO", "BUENAVISTA", "CORDOBA PIJAO BVISTA", "CAIMO BARCELONA", "CAICEDONIA", "ALCALÁ ULLOA", "MONTENEGRO, PTAPAO",
    "ARMENIA SUPERMERCADO", "CALARCA SUPERMERCADO"
];

// Master list storage
let MASTER_ZONAS = [];
let MASTER_ZONAS_MODAL = [];
// Cache para poblaciones
let MASTER_POBLACIONES = null;

// Grupos de zonas que suelen ir juntas (según Rutero)
const GRUPOS_ZONAS = {
    "M9552": ["PRADERA", "FC01", "SUPERCENTRO", "MANA", "UNO"],
    "PRADERA": ["M9552", "FC01"],
    "FC01": ["M9552", "PRADERA", "M9553", "M9554", "UNO", "SUPERCENTRO", "PALERMO", "MANA", "MERCA", "PUNTO", "FLORIA", "M9555", "M9556", "MERCAPLAZA", "DEL", "FLORIDA"],
    "M9553": ["FC01", "PALERMO", "MERCA", "MANA", "MERCAPLAZA"],
    "M9554": ["UNO", "FC01", "PUNTO", "FLORIA", "FC03"],
    "UNO": ["M9554", "FC01", "M9555", "M9552"],
    "M9555": ["FC03", "UNO", "FC01", "DEL"],
    "FC03": ["M9555", "M9556", "PARQUE", "M9554"],
    "M9556": ["PARQUE", "FC03", "FC01", "PUNTO", "FLORIDA"],
    "PARQUE": ["M9556", "FC03"],
    "SUPERCENTRO": ["M9552", "FC01"],
    "PALERMO": ["M9553", "FC01"],
    "MANA": ["M9552", "FC01", "M9553"],
    "MERCA": ["M9553", "FC01"],
    "PUNTO": ["M9554", "FLORIA", "FC01", "M9556"],
    "FLORIA": ["M9554", "PUNTO", "FC01"],
    "MERCAPLAZA": ["M9553", "FC01"],
    "M9557": ["M9560"],
    "M9560": ["M9557"],
    "M9559": ["P70002"],
    "P70002": ["M9559"],
    "DEL": ["M9555", "FC01"],
    "FLORIDA": ["M9556", "FC01"],
    "M9601": ["CANASTA", "BENIS", "P7009"],
    "CANASTA": ["M9601"],
    "M9602": ["PROGRESO", "RINDEMAX", "ANDY", "RINDEMAZ"],
    "PROGRESO": ["M9602"],
    "M9604": ["MERCAMOS", "LA"],
    "MERCAMOS": ["M9604"],
    "BENIS": ["M9601"],
    "RINDEMAX": ["M9602"],
    "M9603": ["HOREB", "LA"],
    "HOREB": ["M9603"],
    "ANDY": ["M9602"],
    "LA": ["M9604", "M9603"],
    "M9606": ["M9600"],
    "M9600": ["M9606"],
    "P7009": ["M9601"],
    "M9605": ["P7008"],
    "P7008": ["M9605"],
    "RINDEMAZ": ["M9602"],
    "P7006": ["M9450"],
    "M9450": ["P7006", "P7005"],
    "P7007": ["M9451"],
    "M9451": ["P7007"],
    "P7005": ["M9450"]
};

// Variable para rastrear la última zona seleccionada manualmente
let ULTIMA_ZONA_SELECCIONADA = { "": null, "modal-": null };

// Mapping Automático para Alpina / Fleischmann (Extraído de Rutero)
const MAPA_ZONA_POBLACION_ALPINA = {
    "Lunes": {
        "M9552": "MANIZALES VILLAMARIA",
        "PRADERA": "MANIZALES VILLAMARIA",
        "FC01": "MANIZALES VILLAMARIA",
        "M9555": "MANIZALES VILLAMARIA",
        "FC03": "MANIZALES VILLAMARIA",
        "M9556": "MANIZALES VILLAMARIA",
        "PARQUE": "MANIZALES VILLAMARIA",
        "M9553": "MANIZALES VILLAMARIA",
        "PALERMO": "MANIZALES VILLAMARIA",
        "M9554": "MANIZALES VILLAMARIA",
        "UNO A GALERIA": "MANIZALES VILLAMARIA",
        "M9558": "ARANZAZU FILADELFIA",
        "M9601": "QUIMBAYA",
        "CANASTA": "QUIMBAYA",
        "M9602": "CALARCA",
        "PROGRESO": "CALARCA",
        "M9603": "CALARCA",
        "M9604": "QUIMBAYA",
        "MERCAMOS": "QUIMBAYA",
        "M9605": "CAIMO BARCELONA",
        "M9606": "CALARCA",
        "M9453": "CARTAGO",
        "M9454": "CARTAGO",
        "M9455": "SANTA ROSA",
        "M9456": "SANTA ROSA",
        "M9457": "SANTA ROSA",
        "M9458": "CARTAGO",
        "M9459": "SANTA ROSA",
        "M9460": "SANTA ROSA",
        "P7004": "CARTAGO",
        "P7005": "CARTAGO",
        "P7006": "LA VIRGINIA",
        "M9450": "LA VIRGINIA",
        "P7007": "ANSERMA",
        "M9451": "ANSERMA",
        "P7005B": "CARTAGO",
        "DOBLE FRECUENCIA": "DOSQUEBRADAS"
    },
    "Martes": {
        "M9552": "MANIZALES",
        "MANA": "MANIZALES",
        "FC01": "MANIZALES",
        "FC03": "MANIZALES",
        "M9553": "MANIZALES",
        "MERCA": "MANIZALES",
        "MERCAPLAZA": "MANIZALES",
        "M9554": "MANIZALES",
        "PUNTO": "MANIZALES",
        "FLORIA": "MANIZALES",
        "M9555": "MANIZALES",
        "UNO": "MANIZALES",
        "UNO A CENTRO": "MANIZALES",
        "M9556": "MANIZALES",
        "M9557": "SUPIA",
        "M9559": "CHINCHINA",
        "M9601": "ARMENIA",
        "M9602": "ARMENIA",
        "ANDY": "ARMENIA",
        "M9603": "ARMENIA",
        "M9604": "ARMENIA",
        "LA": "ARMENIA",
        "M9605": "TEBAIDA",
        "M9606": "FILANDIA",
        "M9600": "FILANDIA",
        "FLEISCHMANN": "ARMENIA",
        "P7009": "MONTENEGRO",
        "M9453": "PEREIRA",
        "M9454": "PEREIRA",
        "M9455": "PEREIRA",
        "M9456": "PEREIRA",
        "M9457": "PEREIRA",
        "M9458": "PEREIRA",
        "M9459": "PEREIRA",
        "M9460": "PEREIRA",
        "P7004": "MARSELLA",
        "P7005": "ARGELIA EL CAIRO",
        "P7006": "SANTUARIO",
        "P7007": "BELEN DE UMBRIA",
        "M9451": "BELEN DE UMBRIA"
    },
    "Miercoles": {
        "M9557": "MARMATO",
        "M9558": "AGUADAS PACORA",
        "M9559": "PALESTINA ARAUCA",
        "M9552": "MANIZALES",
        "UNO": "MANIZALES",
        "FC01": "MANIZALES",
        "M9553": "MANIZALES",
        "MERCAPLAZA": "MANIZALES",
        "M9554": "MANIZALES",
        "FC03": "MANIZALES",
        "M9555": "MANIZALES",
        "M9556": "MANIZALES",
        "PUNTO": "MANIZALES",
        "M9560": "RIOSUCIO",
        "P70002": "CHINCHINA",
        "M9606": "CIRCASIA",
        "M9600": "CIRCASIA",
        "M9601": "ARMENIA",
        "M9602": "ARMENIA",
        "ANDY": "ARMENIA",
        "M9603": "ARMENIA",
        "LA": "ARMENIA",
        "M9604": "ARMENIA",
        "M9605": "CORDOBA PIJAO BVISTA",
        "P7008": "TEBAIDA",
        "M9453": "PEREIRA",
        "M9454": "PEREIRA",
        "M9455": "PEREIRA",
        "M9456": "PEREIRA",
        "M9457": "DOSQUEBRADAS",
        "M9458": "PEREIRA",
        "M9459": "PEREIRA",
        "M9460": "DOSQUEBRADAS",
        "P7005": "ANSERMA NUEVO",
        "M9450": "ANSERMA NUEVO",
        "P7004": "PEREIRA",
        "FC02": "MANIZALES",
        "FLEISCHMANN": "PEREIRA - DOSQUEBRADAS",
        "P7006": "BALBOA LA CELIA",
        "P7007": "GUATICA",
        "M9451": "GUATICA"
    },
    "Jueves": {
        "M9552": "MANIZALES",
        "M9553": "MANIZALES",
        "MANA": "MANIZALES",
        "M9554": "NEIRA",
        "M9555": "MANIZALES",
        "M9556": "MANIZALES",
        "UNO": "MANIZALES",
        "M9557": "RIOSUCIO",
        "M9560": "RIOSUCIO",
        "M9559": "SAN JOSÉ-BELALCAZAR",
        "M9601": "MONTENEGRO",
        "P7009": "MONTENEGRO",
        "M9602": "ARMENIA",
        "M9603": "ARMENIA",
        "M9604": "MONTENEGRO - P TAPAO",
        "M9605": "CAICEDONIA",
        "M9606": "ALCALÁ ULLOA",
        "P7008": "CALARCA",
        "M9453": "DOSQUEBRADAS",
        "M9454": "DOSQUEBRADAS",
        "M9455": "DOSQUEBRADAS",
        "M9456": "DOSQUEBRADAS",
        "M9457": "DOSQUEBRADAS",
        "M9458": "DOSQUEBRADAS",
        "M9459": "DOSQUEBRADAS",
        "M9460": "DOSQUEBRADAS",
        "P7004": "ARABIA - ALTAGRACIA",
        "P7005": "CARTAGO",
        "P7006": "LA VIRGINIA",
        "P7007": "ANSERMA",
        "M9451": "ANSERMA",
        "FLEISCHMANN": "CUBA",
        "DOBLE": "SANTA ROSA"
    },
    "Viernes": {
        "M9453": "PEREIRA CUBA PANORAMAS",
        "M9454": "PEREIRA VIA ARMENIA",
        "M9455": "PEREIRA CENTRO CUBA",
        "M9456": "PEREIRA CUBA GUAYACANES",
        "M9457": "PEREIRA CUBA MONTELIBANO",
        "M9458": "PEREIRA PROVIDENCIA",
        "M9459": "PEREIRA SAMARIA",
        "M9460": "PEREIRA PERLA DEL SUR",
        "P7004": "GALICIA CERRITOS",
        "P7005": "CARTAGO",
        "M9450": "CARTAGO",
        "P7006": "APIA LA VIRGINIA",
        "P7007": "MISTRATO BELEN",
        "M9451": "MISTRATO BELEN",
        // Armenia
        "M9601": "ARMENIA",
        "M9602": "ARMENIA",
        "ANDY": "ARMENIA",
        "M9603": "ARMENIA",
        "LA 50": "ARMENIA",
        "M9604": "ARMENIA",
        "P ESPEJO": "ARMENIA",
        "M9605": "TEBAIDA",
        "P7008": "TEBAIDA",
        "M9606": "SALENTO",
        "M9600": "SALENTO",
        // Manizales
        "M9552": "VILLAMARIA",
        "UNO A CENTRO": "MANIZALES",
        "FC01": "MANIZALES",
        "M9553": "MANIZALES",
        "MERCAPLAZA": "MANIZALES",
        "FC03": "VILLAMARIA",
        "M9554": "MANIZALES",
        "M9555": "VILLAMARIA",
        "M9556": "VILLAMARIA",
        "PUNTO MERCO": "MANIZALES",
        "M9557": "IRRA LA FELISA VER RIOSUCIO",
        "M9560": "IRRA LA FELISA VER RIOSUCIO",
        "M9558": "PACORA SALAMINA",
        "M9559": "CHINCHINA",
        "P70002": "CHINCHINA"
    },
    "Sabado": {
        "M9453": "PEREIRA",
        "M9454": "PEREIRA",
        "M9455": "PEREIRA",
        "M9456": "PEREIRA",
        "M9457": "DOSQUEBRADAS",
        "M9458": "PEREIRA",
        "M9459": "PEREIRA",
        "M9460": "DOSQUEBRADAS",
        "P7004": "PEREIRA",
        "P7005": "EL AGUILA",
        "P7006": "PUEBLO RICO",
        "M9450": "PUEBLO RICO",
        "P7007": "VITERBO",
        "M9451": "VITERBO",
        "FLEISCHMANN": "DOSQUEBRADAS",
        // Armenia
        "M9601": "ARMENIA",
        "M9602": "ARMENIA",
        "M9603": "ARMENIA",
        "M9604": "ARMENIA",
        "M9605": "GENOVA",
        "M9606": "CIRCASIA",
        // Manizales
        "M9552": "VILLAMARIA",
        "SUPERCENTRO": "MANIZALES",
        "FC01": "MANIZALES",
        "M9553": "MANIZALES",
        "M9554": "MANIZALES",
        "FC03": "VILLAMARIA",
        "M9555": "MANIZALES",
        "DEL CAMPO": "MANIZALES",
        "M9556": "MANIZALES",
        "FLORIDA": "MANIZALES",
        "M9557": "QUINCHIA",
        "M9558": "PACORA SALAMINA",
        "M9559": "CHINCHINA"
    }
};

function actualizarPoblaciones(prefix = "") {
    const provEl = document.getElementById(prefix + "proveedor");
    const pobEl = document.getElementById(prefix + "poblacion");

    if (!provEl || !pobEl) return;

    const proveedor = provEl.value;
    const isAlpinaDeptLogic = (proveedor === 'ALPINA' || proveedor === 'ALPINA-FLEISCHMANN');
    const zonaContainerId = prefix === "" ? "zona-container" : "modal-zona-container";
    const zonaContainer = document.getElementById(zonaContainerId);

    // Guardar lista maestra de poblaciones si no existe
    if (!MASTER_POBLACIONES || !MASTER_POBLACIONES.includes("PEREIRA-DOSQUEBRADAS")) {
        // Usamos las keys de PRECIOS_POBLACION como base general
        MASTER_POBLACIONES = Object.keys(PRECIOS_POBLACION).sort();
    }

    const isAlpinaLike = (proveedor === 'ALPINA' || proveedor === 'FLEISCHMANN' || proveedor === 'ALPINA-FLEISCHMANN');
    const isZenu = (proveedor === 'ZENU');
    const isFamilia = (proveedor === 'FAMILIA');

    // Determinar qué lista usar
    let listaUsar = MASTER_POBLACIONES;
    if (isAlpinaLike) {
        listaUsar = Object.keys(PRECIOS_ALPINA).sort();
    } else if (isZenu) {
        listaUsar = Object.keys(PRECIOS_ZENU).sort();
    } else if (proveedor === 'FAMILIA') {
        listaUsar = Object.keys(PRECIOS_TAT_FAMILIA).sort();
    } else if (proveedor === 'POSTOBON') {
        listaUsar = Object.keys(PRECIOS_TAT_POSTOBON).sort();
    }

    // --- LÓGICA DE FILTRADO POR DEPARTAMENTO DESHABILITADA (Solicitud del Usuario) ---
    // El usuario indicó que desea ver "todas las zonas y todas las poblaciones" 
    // para seleccionar manualmente sin restricciones.
    // La variable `listaUsar` permanece intacta con todo el catálogo de PRECIOS_ALPINA.

    // Guardar valor actual para intentar mantenerlo
    const currentVal = pobEl.value;

    // Repoblar
    pobEl.innerHTML = '<option value="" disabled selected>Seleccione Población</option>';
    listaUsar.forEach(pob => {
        const opt = document.createElement("option");
        opt.value = pob;
        opt.textContent = pob;
        pobEl.appendChild(opt);
    });

    // Resetear bloqueo (por si estaba deshabilitado)
    pobEl.disabled = false;
    pobEl.classList.remove('input-locked');

    // 1. PRIORIDAD: Lógica de AUTO-FILL para Alpina/Fleischmann
    let autoFound = false;
    /* --- AUTO-FILL DESHABILITADO POR SOLICITUD DEL USUARIO ---
    if (isAlpinaLike && zonaContainer) {
        const diaInput = document.getElementById(prefix + "dia");
        let diaActual = diaInput ? diaInput.value : "";
        if (!diaActual) {
            const diasSemana = ['Domingo', 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado'];
            diaActual = diasSemana[new Date().getDay()];
        }

        const normalize = (s) => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace('é', 'e');
        const diaBusqueda = normalize(diaActual);

        // Intentar usar la última zona clickeada, si no, la primera que esté marcada
        let zonaParaAutoFill = ULTIMA_ZONA_SELECCIONADA[prefix];
        if (!zonaParaAutoFill) {
            const firstChecked = zonaContainer.querySelector('input[type="checkbox"]:checked');
            if (firstChecked) zonaParaAutoFill = firstChecked.value;
        }

        if (zonaParaAutoFill) {
            let autoPobName = null;

            const placaEl = document.getElementById(prefix + "placa");
            const placaVal = placaEl ? placaEl.value.toUpperCase().replace(/[\s-]/g, '') : "";

            for (let dayKey in MAPA_ZONA_POBLACION_ALPINA) {
                if (normalize(dayKey) === diaBusqueda) {
                    // Lógica especial para la zona FLEISCHMANN los sábados (Ambigüedad entre Armenia y Pereira)
                    if (zonaParaAutoFill === 'FLEISCHMANN' && normalize(dayKey) === 'Sabado') {
                        if (placaVal === 'SQB119') { autoPobName = 'ARMENIA'; break; }
                        if (placaVal === 'EQY944') { autoPobName = 'DOSQUEBRADAS'; break; }
                    }
                    autoPobName = MAPA_ZONA_POBLACION_ALPINA[dayKey][zonaParaAutoFill];
                    break;
                }
            }
            if (!autoPobName) {
                for (let dayKey in MAPA_ZONA_POBLACION_ALPINA) {
                    if (MAPA_ZONA_POBLACION_ALPINA[dayKey][zonaParaAutoFill]) {
                        autoPobName = MAPA_ZONA_POBLACION_ALPINA[dayKey][zonaParaAutoFill];
                        break;
                    }
                }
            }

            if (autoPobName) {
                let name = autoPobName.toUpperCase().trim();

                // Mapeo manual de barrios/sectores del Excel a Ciudades de la App
                const manualMapeo = {
                    "LA ENEA": "MANIZALES",
                    "MALTERIA": "MANIZALES",
                    "LA FLORIDA": "MANIZALES",
                    "PALERMO": "MANIZALES",
                    "VILLAMARIA": "VILLAMARIA",
                    "CENTRO GALERIA": "MANIZALES",
                    "CENTRO LA CABAÑA": "MANIZALES",
                    "LA FRANCIA": "MANIZALES",
                    "SAN JOAQUIN": "MANIZALES",
                    "EL CARMEN": "MANIZALES",
                    "BARCELONA CALARCA": "CAIMO BARCELONA",
                    "ARANZAZU - FILADELFIA": "ARANZAZU FILADELFIA",
                    "SANTA ROSA DE C": "SANTA ROSA"
                };

                const mappedName = manualMapeo[name] || name;
                const searchPob = mappedName.replace(/[\s-]/g, '');

                // Buscar coincidencia exacta primero (prioridad máxima)
                let found = listaUsar.find(p => p.toUpperCase().replace(/[\s-]/g, '') === searchPob);

                // Si no hay exacta, buscar por contención (menos estricto)
                if (!found) {
                    found = listaUsar.find(p => {
                        const candidate = p.toUpperCase().trim().replace(/[\s-]/g, '');
                        return candidate.includes(searchPob) || searchPob.includes(candidate);
                    });
                }

                if (found) {
                    pobEl.value = found;
                    autoFound = true;

                    // Bloquear SIEMPRE si se auto-detecta por sistema (Regla de negocio)
                    pobEl.disabled = true;
                    pobEl.classList.add('input-locked'); // Feedback visual
                }
            }
        }
    }
    */

    // 2. Restaurar valor previo SOLO si no se auto-detectó algo nuevo
    if (!autoFound && listaUsar.includes(currentVal)) {
        pobEl.value = currentVal;
    }

    // Recalcular precio porque la población (o su precio base) puede haber cambiado
    calcularTotal(prefix);
}

function handleAuxiliarExtraChange(prefix = "") {
    const auxEl = document.getElementById(prefix + "auxiliares");
    const container = document.getElementById(prefix + "auxiliares_extra_container");
    const extraInput = document.getElementById(prefix + "auxiliares_extra");

    if (auxEl && container) {
        if (auxEl.value === "EXTRA") {
            container.style.display = "block";
            if (extraInput) extraInput.focus();
        } else {
            container.style.display = "none";
            if (extraInput) extraInput.value = "";
        }
    }
}

function actualizarListaAuxiliares(prefix = "") {
    const provEl = document.getElementById(prefix + "proveedor");
    const auxEl = document.getElementById(prefix + "auxiliares");
    if (!provEl || !auxEl) return;

    const proveedor = provEl.value;
    let lista = [];

    if (proveedor === "ALPINA" || proveedor === "FLEISCHMANN" || proveedor === "ALPINA-FLEISCHMANN") {
        lista = LISTA_AUXILIARES_ALPINA;
    } else if (proveedor === "ZENU") {
        lista = LISTA_AUXILIARES_ZENU;
    } else if (["FAMILIA"].includes(proveedor)) {
        lista = LISTA_AUXILIARES_TAT;
    } else if (CURRENT_RAZON_SOCIAL === 'TAT' && !proveedor) {
        // Para TAT, todos los proveedores usan la misma lista, así que podemos mostrarla de entrada
        lista = LISTA_AUXILIARES_TAT;
    }

    // Repoblar el select
    const currentVal = auxEl.value;
    const placeholderText = lista.length === 0 ? "Elija proveedor primero" : "Seleccione...";
    auxEl.innerHTML = `<option value="" disabled selected>${placeholderText}</option>`;

    // Ordenar alfabéticamente
    const listaOrdenada = [...lista].sort();

    listaOrdenada.forEach(nombre => {
        const opt = document.createElement("option");
        opt.value = nombre;
        opt.textContent = nombre;
        auxEl.appendChild(opt);
    });

    // --- AGREGAR OPCIÓN EXTRA (SOLO TAT) ---
    if (CURRENT_RAZON_SOCIAL === 'TAT') {
        const optExtra = document.createElement("option");
        optExtra.value = "EXTRA";
        optExtra.textContent = "OTRO (ESCRIBIR NOMBRE)";
        optExtra.style.fontWeight = "bold";
        optExtra.style.color = "var(--accent-orange)";
        auxEl.appendChild(optExtra);
    }

    // Intentar mantener selección si el nombre está en la nueva lista o es EXTRA
    if (lista.includes(currentVal) || currentVal === "EXTRA") {
        auxEl.value = currentVal;
    }

    // Actualizar visibilidad del campo extra
    handleAuxiliarExtraChange(prefix);
}

function actualizarZonasPorProveedor(prefix = "") {
    const provEl = document.getElementById(prefix + "proveedor");
    // ID unified logic: "zona-container" vs "modal-zona-container"
    const zonaElId = prefix === "" ? "zona-container" : "modal-zona-container";
    const zonaEl = document.getElementById(zonaElId);
    // Fix: en dashboard.html puse ids: "zona-container" y "modal-zona-container"
    // asi que prefix + "zona-container" es correcto (modal-zona-container)

    if (!provEl || !zonaEl) return;

    // Actualizar también la lista de auxiliares según el proveedor
    actualizarListaAuxiliares(prefix);

    const proveedor = provEl.value;

    // Listado Maestro de Zonas TYM (Hardcoded porque ya no existen en el HTML)
    const DEFAULT_ZONES = [
        { value: "M9450", text: "M9450" }, { value: "M9451", text: "M9451" }, { value: "M9453", text: "M9453" },
        { value: "M9454", text: "M9454" }, { value: "M9455", text: "M9455" }, { value: "M9456", text: "M9456" },
        { value: "M9457", text: "M9457" }, { value: "M9458", text: "M9458" }, { value: "M9459", text: "M9459" },
        { value: "M9460", text: "M9460" }, { value: "M9461", text: "M9461" }, { value: "P7004", text: "P7004" }, { value: "P7005", text: "P7005" },
        { value: "P7005B", text: "P7005B" },
        { value: "P7006", text: "P7006" }, { value: "P7007", text: "P7007" },
        { value: "P7000", text: "P7000" }, { value: "P7001", text: "P7001" }, { value: "P7002", text: "P7002" },
        { value: "E7001-CALDAS", text: "E7001 CALDAS" }, { value: "E7001-RISARALDA", text: "E7001 RISARALDA" },
        { value: "M9550", text: "M9550" }, { value: "M9552", text: "M9552" },
        { value: "M9553", text: "M9553" }, { value: "M9554", text: "M9554" }, { value: "M9555", text: "M9555" },
        { value: "M9556", text: "M9556" }, { value: "M9557", text: "M9557" }, { value: "M9558", text: "M9558" },
        { value: "M9559", text: "M9559" }, { value: "M9560", text: "M9560" },
        { value: "M9600", text: "M9600" }, { value: "M9601", text: "M9601" }, { value: "M9602", text: "M9602" },
        { value: "M9603", text: "M9603" }, { value: "M9604", text: "M9604" }, { value: "M9605", text: "M9605" },
        { value: "M9606", text: "M9606" },
        { value: "P7008", text: "P7008" }, { value: "P7009", text: "P7009" }, { value: "P7010", text: "P7010" },
        { value: "25021", text: "25021" }, { value: "25022", text: "25022" },
        { value: "25023", text: "25023" }, { value: "25024", text: "25024" }, { value: "25025", text: "25025" },
        { value: "25026", text: "25026" }, { value: "25027", text: "25027" }, { value: "25028", text: "25028" },
        { value: "25029", text: "25029" }, { value: "FC01", text: "FC01" }, { value: "FC02", text: "FC02" },
        { value: "FC03", text: "FC03" }, { value: "FQ04", text: "FQ04" }, { value: "FQ05", text: "FQ05" },
        { value: "FQ06", text: "FQ06" }, { value: "FR07", text: "FR07" }, { value: "FR08", text: "FR08" },
        { value: "FR09", text: "FR09" }, { value: "P70002", text: "P70002" },
        { value: "ANDY", text: "ANDY" }, { value: "LA 50", text: "LA 50" }, { value: "P ESPEJO", text: "P ESPEJO" },
        { value: "UNO A CENTRO", text: "UNO A CENTRO" }, { value: "MERCAPLAZA", text: "MERCAPLAZA" }, { value: "PUNTO MERCO", text: "PUNTO MERCO" },
        { value: "FLEISCHMANN", text: "FLEISCHMANN" }, { value: "DOBLE F", text: "DOBLE F" }, { value: "TSS", text: "TSS" }
    ];

    // Usar la lista hardcoded en lugar de intentar leer el DOM vacío
    if (MASTER_ZONAS.length === 0) MASTER_ZONAS = DEFAULT_ZONES;
    if (MASTER_ZONAS_MODAL.length === 0) MASTER_ZONAS_MODAL = DEFAULT_ZONES;

    const master = prefix === "" ? MASTER_ZONAS : MASTER_ZONAS_MODAL;
    let filtered = [];

    if (!proveedor) {
        filtered = master;
    }
    // ====== PROVEEDORES TAT ======
    else if (proveedor === "FAMILIA") {
        filtered = CONFIG_TAT.zonas['FAMILIA'] || [];
    }
    // ====== PROVEEDORES TYM ======
    else if (proveedor === "ALPINA" || proveedor === "FLEISCHMANN" || proveedor === "ALPINA-FLEISCHMANN") {
        // Solicitud del usuario: Mostrar TODAS las zonas disponibles ("que salgan todas las zonas")
        // Mostraremos todo el maestro de zonas, excluyendo solo los de ZENU (250xx) para no ensuciar.
        filtered = master.filter(z => !z.value.startsWith("250"));
    } else if (proveedor === "ZENU") {
        filtered = master.filter(z => z.value.startsWith("250") || z.value === "");
    } else {
        filtered = master;
    }

    // --- FILTRADO POR DÍA PARA OPERARIOS (Deshabilitado a petición del usuario) ---
    /*
    if (CURRENT_ROLE !== 'admin' && (proveedor === 'ALPINA' || proveedor === 'FLEISCHMANN' || proveedor === 'ALPINA-FLEISCHMANN')) {
        const diaInput = document.getElementById(prefix + "dia");
        let diaActual = diaInput ? diaInput.value : "";
        if (!diaActual) {
            const diasSemana = ['Domingo', 'Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado'];
            diaActual = diasSemana[new Date().getDay()];
        }
        const normalize = (s) => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace('é', 'e');
        const diaBusqueda = normalize(diaActual);

        // Obtener zonas válidas para hoy según el mapa
        let zonasHoy = [];
        for (let dayKey in MAPA_ZONA_POBLACION_ALPINA) {
            if (normalize(dayKey) === diaBusqueda) {
                zonasHoy = Object.keys(MAPA_ZONA_POBLACION_ALPINA[dayKey]);
                break;
            }
        }

        // Si encontramos el día, filtramos. Si no (ej: Domingo), dejamos todas o ninguna.
        if (zonasHoy.length > 0) {
            filtered = filtered.filter(z => zonasHoy.includes(z.value) || z.value === "DOBLE F");
        }
    }
    */

    // Repoblar con Checkboxes
    const currentValues = []; // No hay valor único
    zonaEl.innerHTML = "";

    if (filtered.length === 0) {
        zonaEl.innerHTML = '<div style="padding:10px; color:#666;">No hay zonas disponibles</div>';
        return;
    }

    filtered.forEach(z => {
        if (!z.value) return; // Skip empty option

        const label = document.createElement("label");
        label.className = "checkbox-item";

        const input = document.createElement("input");
        input.type = "checkbox";
        input.value = z.value;
        input.name = (prefix === "" ? "zona" : "modal-zona") + "[]";

        // Si solo hay una zona tras el filtro (común para operarios), marcarla automáticamente
        if (filtered.length === 1 || (filtered.length === 2 && filtered.some(f => f.value === "DOBLE F") && z.value !== "DOBLE F")) {
            input.checked = true;
        }

        // Evento para recalcular precio y actualizar poblaciones (Risaralda logic)
        input.onchange = (e) => {
            if (e.target.checked) {
                ULTIMA_ZONA_SELECCIONADA[prefix] = e.target.value;
            } else if (ULTIMA_ZONA_SELECCIONADA[prefix] === e.target.value) {
                ULTIMA_ZONA_SELECCIONADA[prefix] = null;
            }
            actualizarPoblaciones(prefix);
            calcularTotal(prefix);
        };

        const span = document.createElement("span");
        span.textContent = z.text;

        label.appendChild(input);
        label.appendChild(span);
        zonaEl.appendChild(label);
    });

    // Gatillar actualización si hay alguna zona marcada por defecto
    const checked = zonaEl.querySelector('input[type="checkbox"]:checked');
    if (checked) {
        if (!ULTIMA_ZONA_SELECCIONADA[prefix]) ULTIMA_ZONA_SELECCIONADA[prefix] = checked.value;
        actualizarPoblaciones(prefix);
        calcularTotal(prefix);
    } else {
        // Si no hay nada marcado, limpiar
        actualizarPoblaciones(prefix);
    }
}

function calcularTotal(prefix = "") {
    const poblacionId = prefix + "poblacion";
    const noAuxId = prefix + "no_auxiliares";
    const totalId = prefix + "total_flete";
    const rutaId = prefix + "valor_ruta";
    const porcId = prefix + "porcentaje_ruta";
    const provId = prefix + "proveedor";
    const adicNegociadoId = prefix + "valor_adicional"; // NUEVO

    const poblacionEl = document.getElementById(poblacionId);
    const noAuxEl = document.getElementById(noAuxId);
    const totalEl = document.getElementById(totalId);
    const rutaEl = document.getElementById(rutaId);
    const porcEl = document.getElementById(porcId);
    const provEl = document.getElementById(provId);
    const adicNegociadoEl = document.getElementById(adicNegociadoId); // NUEVO

    if (!poblacionEl || !totalEl) return;

    const poblacion = poblacionEl.value;
    const proveedor = provEl ? provEl.value : "";

    // Seleccionar lista de precios según proveedor
    let precioBase = 0;
    if (proveedor === 'ALPINA' || proveedor === 'FLEISCHMANN' || proveedor === 'ALPINA-FLEISCHMANN') {
        precioBase = PRECIOS_ALPINA[poblacion] || 0;
    } else if (proveedor === 'ZENU') {
        precioBase = PRECIOS_ZENU[poblacion] || 0;
    } else if (proveedor === 'FAMILIA') {
        precioBase = PRECIOS_TAT_FAMILIA[poblacion] || 0;
    } else if (proveedor === 'POSTOBON') {
        precioBase = PRECIOS_TAT_POSTOBON[poblacion] || 0;
    } else {
        precioBase = PRECIOS_POBLACION[poblacion] || 0;
    }

    // Calcular Valor Flete (total a pagar) basado en población
    let total = precioBase;




    // Sumar costo por auxiliares (DESACTIVADO por solicitud del usuario)
    // const numAuxiliares = parseInt(noAuxEl?.value || 0);
    // total += (numAuxiliares * COSTO_POR_AUXILIAR);

    // NUEVO: Sumar adicional por negociación
    const adicionalNegociado = adicNegociadoEl ? parseMoney(adicNegociadoEl.value) : 0;
    total += adicionalNegociado;

    totalEl.value = moneyFormatter.format(total);

    // Lógica del 4% (Valor Ruta / Total Flete)
    // El usuario pide que NO se cuente el adicional de 60k para el % de participación
    if (rutaEl && porcEl) {
        const valorPedidos = parseMoney(rutaEl.value);
        if (total > 0 && valorPedidos > 0) {
            const totalParaPorcentaje = total - adicionalNegociado;
            const porcentaje = (totalParaPorcentaje / valorPedidos) * 100;
            porcEl.value = porcentaje.toFixed(1) + "%";

            if (porcentaje > 4) {
                porcEl.style.color = "#ff4d4d"; // Rojo vibrante
            } else {
                porcEl.style.color = "var(--secondary)"; // Verde esmeralda para valores correctos
            }
        } else {
            porcEl.value = "0%";
            porcEl.style.color = "inherit";
        }
    }
}

function setupCalculators(prefix = "") {
    const poblacionId = prefix + "poblacion";
    const noAuxId = prefix + "no_auxiliares";
    const rutaId = prefix + "valor_ruta";

    const selectPoblacion = document.getElementById(poblacionId);
    const selectNoAux = document.getElementById(noAuxId);
    const inputRuta = document.getElementById(rutaId);

    if (selectPoblacion) {
        // Force update list on interaction to avoid "invalid option selected" issues from auto-fill
        selectPoblacion.addEventListener("focus", () => actualizarPoblaciones(prefix));
        selectPoblacion.addEventListener("mousedown", () => actualizarPoblaciones(prefix));
        selectPoblacion.addEventListener("change", () => calcularTotal(prefix));
    }


    if (selectNoAux) {
        selectNoAux.addEventListener("change", () => calcularTotal(prefix));
    }
    // Formatear valor ruta cuando el usuario lo ingresa manualmente
    if (inputRuta) {
        inputRuta.addEventListener("input", function () {
            formatMoneyInput(this);
            calcularTotal(prefix);
        });
    }

    // LISTENER FALTANTE: Adicional negociado
    const adicNegociadoId = prefix + "valor_adicional";
    const inputAdicNegociado = document.getElementById(adicNegociadoId);
    if (inputAdicNegociado) {
        inputAdicNegociado.addEventListener("input", function () {
            formatMoneyInput(this);
            calcularTotal(prefix);
        });
    }

    const selectProveedor = document.getElementById(prefix + "proveedor");
    if (selectProveedor) {
        selectProveedor.addEventListener("change", () => {
            actualizarZonasPorProveedor(prefix);
            actualizarPoblaciones(prefix);
        });
    }
}

// ==========================================================
// 📝 FLETES C.R.U.D
// ==========================================================
function actualizarDiaPorFecha(prefix = "") {
    const p = prefix;
    const fechaInput = document.getElementById(p + "fecha");
    const diaInput = document.getElementById(p + "dia");
    if (fechaInput && fechaInput.value && diaInput) {
        // Enforce 12:00:00 so it doesn't shift by timezone
        const dateObj = new Date(fechaInput.value + "T12:00:00");
        const dayFormatter = new Intl.DateTimeFormat('en-US', {
            timeZone: 'America/Bogota',
            weekday: 'long'
        });
        const weekday = dayFormatter.format(dateObj);
        const mapDias = {
            'Monday': 'Lunes', 'Tuesday': 'Martes', 'Wednesday': 'Miercoles',
            'Thursday': 'Jueves', 'Friday': 'Viernes', 'Saturday': 'Sabado', 'Sunday': 'Domingo'
        };
        diaInput.value = mapDias[weekday] || weekday;
    }
}

async function obtenerDatosFormulario(prefix = "") {
    const p = prefix;
    const val = (id) => document.getElementById(p + id)?.value || "";

    const placa = val("placa").toUpperCase().replace(/[\s-]/g, '').trim();
    const contratista = val("contratista");
    const proveedor = val("proveedor");

    // ZONA MULTI-SELECT (CHECKBOXES)
    // Construct relevant ID: "zona-container" or "modal-zona-container"
    const zonaContainerId = p === "" ? "zona-container" : "modal-zona-container";
    const zonaContainer = document.getElementById(zonaContainerId);

    let zona = "";
    if (zonaContainer) {
        const checked = Array.from(zonaContainer.querySelectorAll('input[type="checkbox"]:checked'));
        zona = checked.map(input => input.value).join(", ");
    }

    let dia = val("dia");
    let fechaInput = val("fecha");
    let fechaDetectada = null;

    // Fecha en formato YYYY-MM-DD para Colombia
    const bogotaFormatter = new Intl.DateTimeFormat('en-CA', {
        timeZone: 'America/Bogota',
        year: 'numeric',
        month: '2-digit',
        day: '2-digit'
    });
    fechaDetectada = bogotaFormatter.format(new Date());

    if (prefix === "" && !dia) {
        const dateObj = fechaInput ? new Date(fechaInput + "T12:00:00") : new Date();
        const dayFormatter = new Intl.DateTimeFormat('en-US', {
            timeZone: 'America/Bogota',
            weekday: 'long'
        });
        const weekday = dayFormatter.format(dateObj);
        const mapDias = {
            'Monday': 'Lunes', 'Tuesday': 'Martes', 'Wednesday': 'Miercoles',
            'Thursday': 'Jueves', 'Friday': 'Viernes', 'Saturday': 'Sabado', 'Sunday': 'Domingo'
        };
        dia = mapDias[weekday] || weekday;
    }
    const poblacion = val("poblacion");
    let auxiliares = val("auxiliares");
    if (auxiliares === "EXTRA") {
        auxiliares = val("auxiliares_extra");
    }
    const noAux = val("no_auxiliares");
    const noPedidos = val("no_pedidos");
    const adicionales = "No"; // Removido selector de UI, siempre es No por defecto para mantener compatibilidad DB


    // NUEVOS CAMPOS: Planilla y Facturas
    const noPlanilla = val("no_planilla");
    const facturasAdicionales = val("facturas_adicionales");

    // NUEVO: Adicionales por negociación
    const valorAdicional = val("valor_adicional");
    const razonAdicional = val("razon_adicional");

    const valorRutaRaw = val("valor_ruta");
    const precioRaw = val("total_flete");

    const { user } = await SupabaseClient.auth.getSession();

    const razonSocialActual = CURRENT_RAZON_SOCIAL || 'TYM';

    // Buscar el ID del vehículo por placa (Filtrado por Empresa)
    let resV = await SupabaseClient.vehiculos.getByPlaca(placa, razonSocialActual);
    let vehiculo = resV.data;

    if (!vehiculo && placa && contratista) {
        // SEGURIDAD: Ya no autocreamos vehículos globalmente sin validar que pertenezcan a la empresa
        // Si no existe en esta empresa, el operario debe crearlo manualmente o el admin asignarlo.
        /* 
        const res = await SupabaseClient.vehiculos.create({
            placa,
            conductor: contratista,
            modelo: 'Autocreado',
            activo: true
        });
        if (res.success) {
            vehiculo = res.data;
        }
        */
        console.warn(`⚠️ Vehículo ${placa} no existe en la empresa ${razonSocialActual}`);
    }

    // VALIDACIÓN: Vehículo inexistente o inactivo para la empresa actual
    if (!vehiculo) {
        Swal.fire({
            icon: 'error',
            title: 'Vehículo no registrado',
            text: `El vehículo con placa ${placa} no está registrado en ${razonSocialActual}. Por favor, regístrelo primero.`,
            background: '#1a1a1a',
            color: '#fff'
        });
        return null;
    }

    if (vehiculo.activo === false && razonSocialActual === 'TAT') {
        Swal.fire({
            icon: 'error',
            title: 'Vehículo Inactivo para TAT',
            text: `El vehículo ${placa} está inactivo en TAT y no puede registrar nuevos fletes.`,
            background: '#1a1a1a',
            color: '#fff'
        });
        return null;
    }

    if (vehiculo.documentacion_completa === false) {
        Swal.fire({
            icon: 'error',
            title: 'Documentación Pendiente',
            text: `La placa ${placa} no tiene la documentación completa en la plataforma (placa nueva o cambio de dueño). Gestión Humana debe actualizar los datos y cargar la documentación.`,
            background: '#1a1a1a',
            color: '#fff'
        });
        return null;
    }

    const finalData = {
        // Campos para la Base de Datos
        db: {
            placa, // GUARDAR PLACA EN TABLA FLETES PARA BÚSQUEDA
            vehiculo_id: vehiculo?.id,
            user_id: user.id,
            razon_social: CURRENT_RAZON_SOCIAL || 'TYM', // Agregar empresa
            contratista,
            proveedor,
            zona,
            dia,
            poblacion,
            valor_ruta: parseMoney(valorRutaRaw),
            precio: parseMoney(precioRaw),
            adicionales,
            no_pedidos: parseInt(noPedidos || 0),
            auxiliares,
            no_auxiliares: parseInt(noAux || 0),
            fecha: val("fecha") || fechaDetectada || new Date().toISOString().split('T')[0],
            // NUEVOS CAMPOS
            no_planilla: noPlanilla,
            facturas_adicionales: facturasAdicionales,
            // NUEVO: Adicionales por negociación
            valor_adicional_negociacion: parseMoney(valorAdicional),
            razon_adicional_negociacion: razonAdicional || null
        },
        // Campos para validación UI
        ui: {
            placa
        }
    };

    if (prefix.includes("modal")) {
        finalData.db.id = ID_FLETE_EDITANDO;
    }

    return finalData;
}

// Interceptar llamados para manejar el null de validación
async function crearFlete() {
    const btn = document.getElementById("btnGestionarFlete");
    if (btn) btn.disabled = true;

    const formData = await obtenerDatosFormulario("");
    if (!formData) {
        if (btn) btn.disabled = false;
        return;
    }
    const { db, ui } = formData;

    if (!ui.placa || !db.contratista || !db.zona || db.precio <= 0 || !db.no_planilla || !db.auxiliares || (db.no_auxiliares === 0 && db.auxiliares !== 'NO APLICA')) {
        Swal.fire({
            icon: 'warning', title: 'Faltan Datos', text: 'Verifique Placa, Conductor, Zona, Valor, Auxiliares y No. Planilla.',
            background: '#1a1a1a', color: '#fff'
        });
        if (btn) btn.disabled = false;
        return;
    }

    // VALIDACIÓN: Motivo de Negociación Obligatorio
    if (db.valor_adicional_negociacion > 0 && !db.razon_adicional_negociacion) {
        Swal.fire({
            icon: 'warning', title: 'Falta Motivo',
            text: 'Debe especificar la razón del valor adicional negociado.',
            background: '#1a1a1a', color: '#fff'
        });
        if (btn) btn.disabled = false;
        return;
    }

    // Alerta de confirmación para Operarios
    const session = CURRENT_SESSION;
    const role = (session?.profile?.rol || session?.user?.user_metadata?.rol || 'operario').toLowerCase();

    if (role === 'operario') {
        const { isConfirmed } = await Swal.fire({
            title: '¿Confirmar Registro?',
            text: '¿Está seguro de ingresar este flete? Una vez guardado no podrá editarlo ni eliminarlo.',
            icon: 'question',
            showCancelButton: true,
            confirmButtonColor: '#3b82f6',
            cancelButtonColor: '#64748b',
            confirmButtonText: 'Sí, registrar',
            cancelButtonText: 'Revisar',
            background: '#1a1a1a',
            color: '#fff'
        });

        if (!isConfirmed) {
            if (btn) btn.disabled = false;
            return;
        }
    }

    // --- Optimistic UI Update ---
    // Guardamos una copia temporal para la UI
    const tempFlete = { ...db, id: 'temp-' + Date.now(), placa: ui.placa };
    CACHED_FLETES.unshift(tempFlete);
    renderTable(CACHED_FLETES);
    limpiarFormulario(""); // Limpiar inmediatamente

    const result = await SupabaseClient.fletes.create(db);

    if (result.success) {
        await listarFletes(true);
        actualizarKPI();

        Swal.fire({
            icon: 'success', title: 'Guardado', text: `Flete de ${ui.placa} registrado.`,
            timer: 1500, showConfirmButton: false, background: '#1a1a1a', color: '#fff'
        });
    } else {
        // Revertir cambio local si falla
        await listarFletes(true);
        Swal.fire({ icon: 'error', title: 'Error', text: 'No se pudo guardar: ' + (result.error || 'Error'), background: '#1a1a1a', color: '#fff' });
    }

    if (btn) btn.disabled = false;
}

async function guardarCambiosFlete() {
    const btn = document.getElementById("btnGuardarModal");
    if (btn) btn.disabled = true;

    const formData = await obtenerDatosFormulario("modal-");
    if (!formData) {
        if (btn) btn.disabled = false;
        return;
    }
    const { db, ui } = formData;
    delete db.id; // IMPORTANTE: Supabase falla si intentas actualizar la PK 'id'

    // VALIDACIÓN DETALLADA
    const camposFaltantes = [];
    if (!ui.placa) camposFaltantes.push("Placa");
    if (!db.contratista) camposFaltantes.push("Conductor/Contratista");
    if (!db.auxiliares) camposFaltantes.push("Nombres Auxiliares");
    if (db.no_auxiliares === 0 && db.auxiliares !== 'NO APLICA') camposFaltantes.push("Cant. Auxiliares");
    // if (!db.zona) camposFaltantes.push("Zona"); // Deshabilitado temporalmente para permitir correcciones
    if (db.precio <= 0) camposFaltantes.push("Precio/Población (Total)");
    // if (!db.no_planilla) camposFaltantes.push("Número de Planilla"); // Deshabilitado para permitir guardado de antiguos

    if (camposFaltantes.length > 0) {
        if (btn) btn.disabled = false;
        return Swal.fire({
            icon: 'warning',
            title: 'Faltan Datos',
            text: `Por favor complete los siguientes campos: ${camposFaltantes.join(", ")}.`,
            background: '#1a1a1a',
            color: '#fff'
        });
    }

    // VALIDACIÓN: Motivo de Negociación Obligatorio (Modal)
    if (db.valor_adicional_negociacion > 0 && !db.razon_adicional_negociacion) {
        if (btn) btn.disabled = false;
        return Swal.fire({
            icon: 'warning', title: 'Falta Motivo',
            text: 'Debe especificar la razón del valor adicional negociado.',
            background: '#1a1a1a', color: '#fff'
        });
    }

    // Optimismo: Actualizar localmente inmediatamente
    const index = CACHED_FLETES.findIndex(f => f.id === ID_FLETE_EDITANDO);
    const oldFlete = index !== -1 ? { ...CACHED_FLETES[index] } : null;

    if (index !== -1) {
        CACHED_FLETES[index] = { ...CACHED_FLETES[index], ...db, placa: ui.placa };
        renderTable(CACHED_FLETES);
    }

    const idToUpdate = ID_FLETE_EDITANDO;
    ocultarModalEdicion();
    const result = await SupabaseClient.fletes.update(idToUpdate, db);

    if (result.success) {
        await listarFletes(true);
        actualizarKPI();
        Swal.fire({ icon: 'success', title: 'Actualizado', background: '#1a1a1a', color: '#fff', timer: 1000, showConfirmButton: false });
    } else {
        // Revertir
        if (oldFlete && index !== -1) CACHED_FLETES[index] = oldFlete;
        renderTable(CACHED_FLETES);
        console.error("Error al actualizar flete:", result.error);
        Swal.fire({ icon: 'error', title: 'Error', text: 'No se pudo actualizar: ' + (result.error || 'Error desconocido'), background: '#1a1a1a', color: '#fff' });
    }

    if (btn) btn.disabled = false;
}

function limpiarFormulario(prefix) {
    const fields = [
        "placa", "contratista", "proveedor", "zona", "dia", "poblacion",
        "auxiliares", "auxiliares_extra", "no_auxiliares", "no_pedidos",
        "valor_ruta", "total_flete",
        "porcentaje_ruta", "fecha", "no_planilla", "facturas_adicionales",
        // Campos de adicionales que faltaban
        "valor_adicional", "razon_adicional"
    ];

    fields.forEach(f => {
        const el = document.getElementById(prefix + f);
        if (!el) return;

        if (el.tagName === 'SELECT') {
            el.selectedIndex = 0;
            // Solo disparar change si no es el total (para evitar bucles)
            if (f !== "total_flete") el.dispatchEvent(new Event('change'));
        } else {
            el.value = "";
        }
    });

    // Resetear visibilidad del campo extra
    handleAuxiliarExtraChange(prefix);

    // Reiniciar fecha a hoy
    const fechaInput = document.getElementById(prefix + "fecha");
    if (fechaInput) {
        const bogotaFormatter = new Intl.DateTimeFormat('en-CA', {
            timeZone: 'America/Bogota',
            year: 'numeric',
            month: '2-digit',
            day: '2-digit'
        });
        fechaInput.value = bogotaFormatter.format(new Date());
    }

    // Limpiar Checkboxes de Zonas (Importante)
    const zonaContainerId = prefix === "" ? "zona-container" : "modal-zona-container";
    const zonaContainer = document.getElementById(zonaContainerId);
    if (zonaContainer) {
        const checkboxes = zonaContainer.querySelectorAll('input[type="checkbox"]');
        checkboxes.forEach(cb => cb.checked = false);
    }

    // Limpiar estilos específicos
    const cond = document.getElementById(prefix + "contratista");
    if (cond) {
        cond.style.borderColor = "var(--glass-border)";
        cond.style.boxShadow = "none";
    }

    const porc = document.getElementById(prefix + "porcentaje_ruta");
    if (porc) {
        porc.style.color = "inherit";
        porc.value = "0%";
    }
}

// ==========================================================
// 📋 LISTADOS & ACCIONES
// ==========================================================
// --- Variables de Paginación ---
let CURRENT_PAGE = 0;
const PAGE_SIZE = 50;
let TOTAL_RECORDS = 0;

async function listarFletes(reset = true) {
    const tbody = document.getElementById("tablaFletes");
    const btnCargarMas = document.getElementById("btnCargarMas");
    if (!tbody) return;

    if (reset) {
        CURRENT_PAGE = 0;
        CACHED_FLETES = []; // Limpiar cache visual al resetear (búsqueda o refresh)
        if (btnCargarMas) btnCargarMas.style.display = 'none';
        tbody.innerHTML = `<tr><td colspan="14" style="text-align:center"><i class="ri-loader-4-line rotate"></i> Cargando...</td></tr>`;
    } else {
        // Si no es reset, es "Cargar Más", aumentamos página
        CURRENT_PAGE++;
        if (btnCargarMas) btnCargarMas.innerHTML = `<i class="ri-loader-4-line rotate"></i> Cargando...`;
        if (btnCargarMas) btnCargarMas.disabled = true;
    }

    // Obtener valor de búsqueda actual
    const busqueda = document.getElementById("buscarFlete")?.value.trim() || "";
    const fZona = document.getElementById("filtroZona")?.value || "";
    const fFecha = document.getElementById("filtroFecha")?.value || "";

    // OPTIMIZACIÓN: Si NO hay búsqueda ni filtros, cargar solo fletes del mes actual
    // Si HAY búsqueda o filtros, no limitamos por fecha para encontrar registros antiguos
    const now = new Date();
    const fechaInicio = (!busqueda && !fZona && !fFecha)
        ? new Date(now.getFullYear(), now.getMonth(), 1).toISOString().split('T')[0]
        : null;

    // Params para Supabase
    const params = {
        busqueda,
        zona: fZona,
        fecha: fFecha,
        fechaInicio,
        page: CURRENT_PAGE,
        pageSize: PAGE_SIZE
    };

    // USAR getAll() DIRECTAMENTE en lugar de la vista para asegurar datos frescos
    const res = await SupabaseClient.fletes.getAll(params);

    if (res.success && res.data) {
        // Aplanar datos del vehículo para compatibilidad con el render
        const newFletes = res.data.map(f => {
            // PARCHE VISUAL: Forzar Miercoles para el 08 de Abril si dice Martes
            let diaDisplay = f.dia;
            if (f.fecha === '2026-04-08' && f.dia === 'Martes') {
                diaDisplay = 'Miercoles';
            }

            // PARCHE VISUAL 06 ABRIL: Forzar negociaciones si no están en DB
            let vNegoc = f.valor_adicional_negociacion || 0;
            let rNegoc = f.razon_adicional_negociacion || '';

            if (f.fecha === '2026-04-06') {
                if (f.placa === 'TNH494' && !rNegoc) { vNegoc = 60000; rNegoc = 'Extra ruta Anserma 7007'; }
                if (f.placa === 'WFV015' && !rNegoc) { vNegoc = 60000; rNegoc = 'Extra ruta Armenia 9602'; }
                if (f.placa === 'WLS478' && !rNegoc) { vNegoc = 30000; rNegoc = 'Entrega de pedidos extraruta de Fleischmann'; }
                if (f.placa === 'SNP761' && !rNegoc) { vNegoc = 160000; rNegoc = 'Flete Quimbaya + 50% flete Armenia'; }
                if (f.placa === 'EYX091' && !rNegoc) { vNegoc = 262500; rNegoc = 'Flete Supia + 50% flete Riosucio'; }
            }

            return {
                ...f,
                dia: diaDisplay,
                valor_adicional_negociacion: vNegoc,
                razon_adicional_negociacion: rNegoc,
                placa: f.vehiculo?.placa || f.placa || 'N/A',
                conductor: f.vehiculo?.conductor || f.contratista || 'N/A'
            };
        });

        if (reset) {
            CACHED_FLETES = newFletes;
        } else {
            // Append
            CACHED_FLETES = [...CACHED_FLETES, ...newFletes];
        }

        TOTAL_RECORDS = res.count || 0; // Guardar total real de DB

        renderTable(CACHED_FLETES);

        // Controlar botón "Cargar Más"
        if (btnCargarMas) {
            btnCargarMas.disabled = false;
            btnCargarMas.innerHTML = `<i class="ri-loader-2-line"></i> Cargar más antiguos...`;
            // Si la cantidad mostrada es menor al total real, mostrar botón
            if (CACHED_FLETES.length < TOTAL_RECORDS) {
                btnCargarMas.style.display = 'inline-block';
            } else {
                btnCargarMas.style.display = 'none'; // Ya mostramos todo
            }
        }
    } else {
        if (!reset && btnCargarMas) {
            btnCargarMas.disabled = false;
            btnCargarMas.innerHTML = `Error al cargar. Intentar de nuevo.`;
        }
    }
}

function cargarMasFletes() {
    listarFletes(false); // false = no reset (append)
}

function renderTable(fletes) {
    const tbody = document.getElementById("tablaFletes");
    if (!tbody) return;

    // Filtros sobre cache (Instantáneo)
    const q = document.getElementById("buscarFlete")?.value.toLowerCase() || "";
    const fZona = document.getElementById("filtroZona")?.value || "";
    const fFecha = document.getElementById("filtroFecha")?.value || "";

    const session = CURRENT_SESSION;
    const role = (session?.profile?.rol || session?.user?.user_metadata?.rol || 'operario').toLowerCase();
    const currentUserId = session?.user?.id;

    const filtered = fletes; // El filtrado ahora viene del servidor

    if (filtered.length === 0) {
        tbody.innerHTML = `<tr><td colspan="14" style="text-align:center">No se encontraron fletes</td></tr>`;
        return;
    }

    // OPTIMIZACIÓN DE RENDIMIENTO: Construir el fragmento de una vez
    const fragment = document.createDocumentFragment();

    filtered.forEach(f => {
        const tr = document.createElement("tr");
        const opacity = (f.id && f.id.toString().startsWith('temp-')) ? 'opacity: 0.5;' : '';



        tr.style = opacity;

        tr.innerHTML = `
            <td>${f.fecha}</td>
            <td>${f.dia || '-'}</td>
            <td><span class="badge" style="background: var(--accent-blue); font-size: 0.7rem; padding: 2px 6px;">${f.proveedor || '-'}</span></td>
            <td><strong>${f.conductor}</strong></td>
            <td><span class="badge-plate">${f.placa}</span></td>
            <td style="font-weight: 600; color: var(--accent-orange);">${f.no_planilla || '-'}</td>
            <td>${f.zona || '-'}</td>
            <td>${f.poblacion || 'N/A'}</td>
            <td>${f.no_auxiliares || 0} (${f.auxiliares || '-'})</td>
            <td class="price-cell" style="color: var(--info);">${moneyFormatter.format(f.valor_adicional_negociacion || 0)}</td>
            <td style="font-size: 0.85rem; color: var(--text-muted); white-space: normal;" title="${f.razon_adicional_negociacion || ''}">${f.razon_adicional_negociacion || '-'}</td>
            <td class="price-cell">${moneyFormatter.format(f.valor_ruta || 0)}</td>
            <td class="price-cell">${moneyFormatter.format(f.precio)}</td>
            ${(role === 'admin' || (role === 'operario' && CURRENT_RAZON_SOCIAL === 'TYM')) ? `
            <td class="actions-cell">
                <button class="btn-icon edit" onclick="editarFlete('${f.id}')" title="Editar Costos"><i class="ri-pencil-line"></i></button>
                ${role === 'admin' ? `<button class="btn-icon delete" onclick="eliminarFlete('${f.id}')" title="Eliminar"><i class="ri-delete-bin-line"></i></button>` : ''}
                ${role === 'admin' ? `<button class="btn-icon" onclick="togglePagoFlete('${f.id}','${f.estado_pago || 'PENDIENTE'}')" title="${(f.estado_pago === 'PAGADO') ? 'Marcar pendiente' : 'Marcar pagado'}" style="color:${(f.estado_pago === 'PAGADO') ? '#22c55e' : '#94a3b8'};"><i class="ri-${(f.estado_pago === 'PAGADO') ? 'checkbox-circle' : 'checkbox-blank-circle'}-line"></i></button>` : ''}
            </td>` : ''}
        `;
        fragment.appendChild(tr);
    });

    tbody.innerHTML = "";
    tbody.appendChild(fragment);
}

// Versión debounced de la búsqueda para no saturar Supabase
const buscarFletesDebounced = debounce(() => {
    listarFletes(true);
}, 400);

function buscarFletes() {
    buscarFletesDebounced();
}

window.editarFlete = async function (id) {
    // PERMISO: Verificar contra el perfil cargado que es más seguro
    const role = (CURRENT_SESSION?.profile?.rol || CURRENT_SESSION?.session?.user?.user_metadata?.rol || 'operario').toLowerCase();

    if (role !== 'admin' && !(role === 'operario' && CURRENT_RAZON_SOCIAL === 'TYM')) {
        return Swal.fire({ icon: 'error', title: 'Acceso Denegado', text: 'No tienes permisos para editar fletes.', background: '#1a1a1a', color: '#fff' });
    }

    // Mostrar loader mientras se obtienen los datos más frescos
    Swal.fire({
        title: 'Cargando datos...',
        allowOutsideClick: false,
        didOpen: () => Swal.showLoading(),
        background: '#1a1a1a',
        color: '#fff'
    });

    ID_FLETE_EDITANDO = id;

    // Obtener flete específico de la base de datos (datos más frescos desde TABLA)
    // CAMBIO: Usamos 'fletes' y join manual para asegurar que traiga columnas nuevas como no_planilla
    // que podrían faltar si la vista 'vista_fletes_completos' no se actualizó.
    const { data: fRaw, error } = await SupabaseClient.supabase
        .from('fletes')
        .select('*, vehiculo:vehiculos(placa, conductor)')
        .eq('id', id)
        .single();

    Swal.close();

    if (error || !fRaw) {
        return Swal.fire({ icon: 'error', title: 'Error', text: 'No se pudo cargar la información del flete.', background: '#1a1a1a', color: '#fff' });
    }

    // Aplanar objeto para compatibilidad con código existente
    const f = {
        ...fRaw,
        placa: fRaw.vehiculo?.placa || fRaw.placa || '',
        contratista: fRaw.vehiculo?.conductor || fRaw.contratista || ''
    };

    // Actualizar indicador de planilla en el título
    const infoTit = document.getElementById("modal-title-info");
    if (infoTit) {
        infoTit.innerHTML = `| Planilla: <span style="color: var(--accent-orange); font-weight: 800;">${f.no_planilla || 'N/A'}</span>`;
    }

    // Helper para establecer valores
    const set = (k, v) => {
        const el = document.getElementById("modal-" + k);
        if (el) el.value = v || "";
    };

    // PASO 1: Establecer SOLO el proveedor para disparar la actualización de dropdowns
    set("proveedor", f.proveedor);

    // PASO 2: Actualizar las listas dinámicas basadas en el proveedor
    actualizarZonasPorProveedor("modal-");
    actualizarPoblaciones("modal-");

    // PASO 3: Después de un delay, establecer TODOS LOS CAMPOS
    // Esto asegura que los dropdowns ya estén actualizados y no se sobrescriban los valores
    setTimeout(() => {
        // Campos básicos
        set("fecha", f.fecha);
        set("placa", f.placa);
        set("contratista", f.contratista);
        set("dia", f.dia);
        // Nombres Auxiliares (Lógica para EXTRA)
        const auxSelect = document.getElementById("modal-auxiliares");
        let existsInList = false;
        if (auxSelect && f.auxiliares) {
            for (let i = 0; i < auxSelect.options.length; i++) {
                if (auxSelect.options[i].value === f.auxiliares) {
                    existsInList = true;
                    break;
                }
            }
        }

        if (existsInList) {
            set("auxiliares", f.auxiliares);
        } else if (f.auxiliares) {
            set("auxiliares", "EXTRA");
            set("auxiliares_extra", f.auxiliares);
            handleAuxiliarExtraChange("modal-");
        } else {
            set("auxiliares", "");
        }
        set("no_auxiliares", f.no_auxiliares);
        set("no_pedidos", f.no_pedidos);

        // Campos monetarios
        set("valor_ruta", moneyFormatter.format(f.valor_ruta || 0));
        set("is_adicionales", f.adicionales);

        // Campos de planilla y facturas
        set("no_planilla", f.no_planilla || "");
        set("facturas_adicionales", f.facturas_adicionales || "");

        // Adicionales por negociación
        if (f.valor_adicional_negociacion) {
            set("valor_adicional", moneyFormatter.format(f.valor_adicional_negociacion));
        } else {
            set("valor_adicional", "");
        }

        if (f.razon_adicional_negociacion) {
            set("razon_adicional", f.razon_adicional_negociacion);
        } else {
            set("razon_adicional", "");
        }

        // Establecer ZONAS (checkboxes)
        const zonaVals = (f.zona || '').split(',').map(s => s.trim()).filter(v => v);
        const zonaContainer = document.getElementById("modal-zona-container");
        if (zonaContainer) {
            const checkboxes = zonaContainer.querySelectorAll('input[type="checkbox"]');
            checkboxes.forEach(chk => {
                chk.checked = zonaVals.includes(chk.value);
            });
        }

        // Establecer POBLACIÓN (después de que el dropdown se haya actualizado)
        set("poblacion", f.poblacion);

        // Recalcular total
        calcularTotal("modal-");

        // Mostrar modal DESPUÉS de poblar
        document.getElementById("modalEdicionFlete").classList.add("visible");

        // Ocultar "Adicional Negociado" si el rol no lo permite
        const _roleModal = (CURRENT_SESSION?.profile?.rol || CURRENT_SESSION?.session?.user?.user_metadata?.rol || 'operario').toLowerCase();
        const _puedeVerAdicional = ['admin', 'aprobador'].includes(_roleModal);
        ['modal-grp-adicional-negociado', 'modal-grp-razon-adicional'].forEach(id => {
            const el = document.getElementById(id);
            if (el) el.style.display = _puedeVerAdicional ? '' : 'none';
        });
    }, 200);
};

window.eliminarFlete = async function (id) {
    // PERMISO: Verificar contra el perfil cargado
    const role = (CURRENT_SESSION?.profile?.rol || CURRENT_SESSION?.session?.user?.user_metadata?.rol || 'operario').toLowerCase();

    if (role !== 'admin') {
        Swal.fire({ icon: 'error', title: 'Acceso Denegado', text: 'Solo administradores pueden eliminar.', background: '#1a1a1a', color: '#fff' });
        return;
    }

    const { isConfirmed } = await Swal.fire({
        title: '¿Eliminar?', icon: 'warning', showCancelButton: true,
        confirmButtonColor: '#d33', confirmButtonText: 'Eliminar', background: '#1a1a1a', color: '#fff'
    });

    if (isConfirmed) {
        // Optimismo: Eliminar localmente
        const index = CACHED_FLETES.findIndex(f => f.id === id);
        const removed = index !== -1 ? CACHED_FLETES[index] : null;

        if (index !== -1) {
            CACHED_FLETES.splice(index, 1);
            renderTable(CACHED_FLETES);
        }

        const result = await SupabaseClient.fletes.delete(id);
        if (result) {
            actualizarKPI();
            Swal.fire({ title: 'Eliminado', icon: 'success', background: '#1a1a1a', color: '#fff', timer: 1000, showConfirmButton: false });
        } else {
            // Revertir
            if (removed) CACHED_FLETES.splice(index, 0, removed);
            renderTable(CACHED_FLETES);
            Swal.fire({ icon: 'error', title: 'Error', background: '#1a1a1a', color: '#fff' });
        }
    }
};

function ocultarModalEdicion() {
    document.getElementById("modalEdicionFlete").classList.remove("visible");
    limpiarFormulario("modal-");
    ID_FLETE_EDITANDO = null;
}

// ==========================================================
// 📊 KPI & DASHBOARD ENRICHMENT
// ==========================================================
async function actualizarKPI() {
    // OPTIMIZACIÓN: Obtener TODOS los datos del dashboard en una sola petición RPC
    const stats = await SupabaseClient.fletes.getDashboardData();

    // 1. Total Fletes
    const el = document.getElementById("cantFletes");
    if (el) el.innerText = stats.totalFletes || 0;

    // 2. Registros Mes Actual
    const kpiRegistros = document.getElementById("kpiRegistros");
    if (kpiRegistros) kpiRegistros.innerText = moneyFormatter.format(stats.ingresosMes || 0);

    // 3. Vehiculos Activos
    const kpiVehiculos = document.getElementById("kpiVehiculos");
    if (kpiVehiculos) kpiVehiculos.innerText = stats.vehiculosActivos || 0;

    // Pasar los datos ya cargados a la función de gráficos para evitar segunda consulta
    await generarGraficos(stats);
}

// ==========================================================
// 🚗 LISTA RÁPIDA DE FLOTA DESDE DASHBOARD
// ==========================================================

/**
 * Muestra un popup con la lista de vehículos filtrada por estado.
 * Si el cache FLOTA_VEHICULOS está vacío lo carga primero.
 * @param {'activo'|'inactivo'|'temporal'|'todos'} filtro
 */
async function mostrarListaFlota(filtro = 'todos') {
    // Cargar flota si el cache está vacío (p.ej. usuario llega directo al dashboard)
    if (FLOTA_VEHICULOS.length === 0) {
        Swal.fire({ title: 'Cargando flota...', allowOutsideClick: false, didOpen: () => Swal.showLoading(), background: '#1e293b', color: '#fff' });
        const res = await SupabaseClient.vehiculos.getAll();
        FLOTA_VEHICULOS = res.success ? res.data : [];
        Swal.close();
    }

    const CFG = {
        activo:    { label: 'Vehículos Activos',   color: '#10b981', icon: 'ri-checkbox-circle-line' },
        inactivo:  { label: 'Vehículos Inactivos',  color: '#ef4444', icon: 'ri-close-circle-line'    },
        temporal:  { label: 'Vehículos Temporales', color: '#f97316', icon: 'ri-time-line'             },
        eliminado: { label: 'Vehículos Eliminados', color: '#94a3b8', icon: 'ri-delete-bin-line'       },
        todos:     { label: 'Toda la Flota',         color: '#3b82f6', icon: 'ri-truck-line'            },
    };
    const cfg = CFG[filtro] || CFG.todos;

    // Siempre excluir los eliminados del popup de flota, excepto cuando se pide ver eliminados
    const lista = filtro === 'eliminado'
        ? FLOTA_VEHICULOS.filter(v => _resolverEstadoVehiculo(v) === 'eliminado')
        : filtro === 'todos'
            ? FLOTA_VEHICULOS.filter(v => _resolverEstadoVehiculo(v) !== 'eliminado')
            : FLOTA_VEHICULOS.filter(v => _resolverEstadoVehiculo(v) === filtro);

    if (lista.length === 0) {
        return Swal.fire({
            icon: 'info',
            title: cfg.label,
            text: 'No hay vehículos en este estado.',
            background: '#1e293b', color: '#fff'
        });
    }

    // Ordenar: primero por estado, luego alfabéticamente por placa
    const ordenEstado = { activo: 0, temporal: 1, inactivo: 2 };
    const sorted = [...lista].sort((a, b) => {
        const ea = _resolverEstadoVehiculo(a), eb = _resolverEstadoVehiculo(b);
        if (ea !== eb) return (ordenEstado[ea] ?? 9) - (ordenEstado[eb] ?? 9);
        return a.placa.localeCompare(b.placa);
    });

    const filas = sorted.map(v => {
        const est = _resolverEstadoVehiculo(v);
        const badge = _badgeEstadoVehiculo(est);
        return `
            <tr style="border-bottom:1px solid rgba(255,255,255,0.06);">
                <td style="padding:7px 10px; font-weight:700; color:#f8fafc; letter-spacing:0.5px;">
                    <span style="background:rgba(255,255,255,0.06); padding:2px 8px; border-radius:6px; font-size:0.85rem;">${v.placa}</span>
                </td>
                <td style="padding:7px 10px; color:#cbd5e1; font-size:0.85rem;">${v.conductor || '—'}</td>
                <td style="padding:7px 10px;">${badge}</td>
            </tr>`;
    }).join('');

    await Swal.fire({
        title: `<i class="${cfg.icon}" style="color:${cfg.color};margin-right:8px;"></i>${cfg.label}`,
        html: `
            <div style="max-height:420px; overflow-y:auto; margin-top:8px;">
                <table style="width:100%; border-collapse:collapse; font-size:0.88rem;">
                    <thead>
                        <tr style="border-bottom:1px solid rgba(255,255,255,0.12);">
                            <th style="padding:6px 10px; text-align:left; color:#94a3b8; font-weight:600; font-size:0.78rem; text-transform:uppercase; letter-spacing:0.5px;">Placa</th>
                            <th style="padding:6px 10px; text-align:left; color:#94a3b8; font-weight:600; font-size:0.78rem; text-transform:uppercase; letter-spacing:0.5px;">Conductor</th>
                            <th style="padding:6px 10px; text-align:left; color:#94a3b8; font-weight:600; font-size:0.78rem; text-transform:uppercase; letter-spacing:0.5px;">Estado</th>
                        </tr>
                    </thead>
                    <tbody>${filas}</tbody>
                </table>
            </div>
            <p style="color:#64748b; font-size:0.78rem; margin-top:10px; text-align:right;">${lista.length} vehículo${lista.length !== 1 ? 's' : ''}</p>
        `,
        showConfirmButton: false,
        showCloseButton: true,
        background: '#1e293b',
        color: '#f8fafc',
        width: 520,
    });
}

// ==========================================================
// 🎨 TEMA (Dark/Light)
// ==========================================================
function setupTheme() {
    const toggle = document.getElementById("themeToggle");
    const storedTheme = localStorage.getItem("theme") || "dark";

    // Apply initial
    document.documentElement.setAttribute("data-theme", storedTheme);
    if (toggle) toggle.checked = storedTheme === "light"; // Checkbox true if light

    if (toggle) {
        toggle.addEventListener("change", (e) => {
            const newTheme = e.target.checked ? "light" : "dark";
            document.documentElement.setAttribute("data-theme", newTheme);
            localStorage.setItem("theme", newTheme);
            // Re-generar gráficos para aplicar nuevos colores de tema
            generarGraficos();
        });
    }
}

// ==========================================================
// 📂 EXPORTS
// ==========================================================
async function exportarExcel() {
    // Definir opciones según la empresa
    let opcionesProveedores = '';
    const esTAT = (CURRENT_RAZON_SOCIAL === 'TAT');
    const session = CURRENT_SESSION;
    const role = (session?.profile?.rol || session?.user?.user_metadata?.rol || 'operario').toLowerCase();

    // Helper para el modal
    window.toggleRangoFechasExcel = function () {
        const tipo = document.getElementById('excel-tipo')?.value;
        const finContainer = document.getElementById('excel-fin-container');
        if (finContainer) {
            finContainer.style.display = (tipo === 'rango') ? 'block' : 'none';
        }
    };

    // CAJA ve TODOS los proveedores
    if (role === 'caja') {
        opcionesProveedores = `
            <option value="FAMILIA">TAT: FAMILIA</option>
            <option value="POSTOBON">TAT: POSTOBON</option>
            <option value="ALPINA">TYM: ALPINA</option>
            <option value="ZENU">TYM: ZENU</option>
            <option value="FLEISCHMANN">TYM: FLEISCHMANN</option>
            <option value="ALPINA-FLEISCHMANN">TYM: ALPINA-FLEISCHMANN</option>
        `;
    } else if (esTAT) {
        opcionesProveedores = `
            <option value="FAMILIA">FAMILIA</option>
            <option value="POSTOBON">POSTOBON</option>
        `;
    } else {
        opcionesProveedores = `
            <option value="ALPINA">ALPINA</option>
            <option value="ZENU">ZENU</option>
            <option value="FLEISCHMANN">FLEISCHMANN</option>
            <option value="ALPINA-FLEISCHMANN">ALPINA-FLEISCHMANN</option>
        `;
    }

    const { value: formValues } = await Swal.fire({
        title: '📊 Exportar a Excel',
        html: `
            <div style="max-width: 350px; margin: 0 auto; padding: 20px 0;">
                <div style="margin-bottom: 22px;">
                    <label style="display: block; text-align: center; margin-bottom: 10px; font-weight: 600; font-size: 13px;">
                        Tipo de Periodo:
                    </label>
                    <select id="excel-tipo" class="swal2-input" onchange="toggleRangoFechasExcel()" style="width: 100%; margin: 0;">
                        <option value="dia">Un Día</option>
                        <option value="rango" selected>Rango de Fechas</option>
                    </select>
                </div>

                <div style="margin-bottom: 22px;">
                    <label id="label-inicio" style="display: block; text-align: center; margin-bottom: 10px; font-weight: 600; font-size: 13px;">
                        Fecha Inicio:
                    </label>
                    <input id="excel-inicio" type="date" class="swal2-input" value="${new Date(new Date().getFullYear(), new Date().getMonth(), 1).toISOString().split('T')[0]}" style="width: 100%; margin: 0;">
                </div>
                
                <div id="excel-fin-container" style="margin-bottom: 22px;">
                    <label style="display: block; text-align: center; margin-bottom: 10px; font-weight: 600; font-size: 13px;">
                        Fecha Fin:
                    </label>
                    <input id="excel-fin" type="date" class="swal2-input" value="${new Date().toISOString().split('T')[0]}" style="width: 100%; margin: 0;">
                </div>

                <div style="margin-bottom: 10px;">
                    <label for="excel-proveedor" style="display: block; text-align: center; margin-bottom: 10px; font-weight: 600; font-size: 13px;">
                        Proveedor:
                    </label>
                    <select id="excel-proveedor" class="swal2-input" style="width: 100%; margin: 0;">
                        <option value="">Todos los Proveedores</option>
                        ${opcionesProveedores}
                    </select>
                </div>
            </div>
        `,
        showCancelButton: true,
        confirmButtonText: 'Exportar Excel',
        cancelButtonText: 'Cancelar',
        background: '#1e293b',
        color: '#fff',
        width: '500px',
        didOpen: () => {
            window.toggleRangoFechasExcel();
        },
        preConfirm: () => {
            const tipo = document.getElementById('excel-tipo').value;
            const inicio = document.getElementById('excel-inicio').value;
            const fin = document.getElementById('excel-fin').value;
            const proveedor = document.getElementById('excel-proveedor').value;

            if (!inicio || (tipo === 'rango' && !fin)) {
                Swal.showValidationMessage('Por favor selecciona las fechas');
                return false;
            }
            return { tipo, inicio, fin, proveedor };
        }
    });

    if (!formValues) return;

    const { tipo, inicio, fin, proveedor } = formValues;
    const esRango = (tipo === 'rango');

    Swal.fire({
        title: 'Generando Excel...',
        text: esRango ? `${inicio} hasta ${fin}` : inicio,
        allowOutsideClick: false,
        didOpen: () => Swal.showLoading(),
        background: '#1e293b',
        color: '#fff'
    });

    let query = SupabaseClient.supabase
        .from('fletes')
        .select(`
            *,
            vehiculo:vehiculos(placa, conductor)
        `);

    if (esRango) {
        query = query.gte('fecha', inicio).lte('fecha', fin);
    } else {
        query = query.eq('fecha', inicio);
    }

    if (proveedor) {
        if (proveedor === 'ALPINA-FLEISCHMANN') {
            query = query.in('proveedor', ['ALPINA', 'FLEISCHMANN', 'ALPINA-FLEISCHMANN']);
        } else {
            query = query.eq('proveedor', proveedor);
        }
    } else {
        // Filtro "Todos los Proveedores" respeta el contexto de la empresa
        if (esTAT) {
            query = query.in('proveedor', ['FAMILIA', 'POSTOBON']);
        } else if (role !== 'caja') {
            // Contexto TYM (excluyendo caja que ve todo)
            query = query.in('proveedor', ['ALPINA', 'FLEISCHMANN', 'ZENU', 'ALPINA-FLEISCHMANN']);
        }
    }

    const { data: fletes, error } = await query.order('fecha', { ascending: true });

    if (error || !fletes || fletes.length === 0) {
        return Swal.fire("Info", `No hay datos para exportar en el periodo ${inicio} ${esRango ? 'al ' + fin : ''}`, "info");
    }

    // Cargar vehículos activos y temporales para resolver cédula y contratista real
    const { data: vehs } = await SupabaseClient.supabase
        .from('vehiculos')
        .select('placa, conductor, cedula_conductor, contratista, doc_contratista, estado_vehiculo, activo, razon_social')
        .neq('estado_vehiculo', 'eliminado')
        .limit(5000);

    // Mapa placa → datos del vehículo (prioriza activo sobre temporal, misma empresa)
    const _rsExport = (CURRENT_RAZON_SOCIAL || '').toUpperCase();
    const vehMapExport = {};
    (vehs || []).forEach(v => {
        const key = (v.placa || '').toUpperCase().replace(/[\s-]/g, '');
        if (!key) return;
        const estadoV = (v.estado_vehiculo || '').toLowerCase();
        const esTemporal = estadoV === 'temporal';
        const mismaRs = !_rsExport || _rsExport === 'GLOBAL' || (v.razon_social || '').toUpperCase() === _rsExport;
        const baseScore = esTemporal ? 900 : 1000;
        const doc = (v.doc_contratista || '').trim() || (v.cedula_conductor || '').trim();
        const score = baseScore + (doc ? 10 : 0) + (mismaRs ? 1 : 0);
        const prev = vehMapExport[key];
        if (!prev || score > prev._score) {
            vehMapExport[key] = {
                conductor:        (v.conductor || '').trim(),
                cedula_conductor: (v.cedula_conductor || '').trim(),
                contratista:      (v.contratista || '').trim(),
                doc_contratista:  doc,
                _score:           score
            };
        }
    });

    // Mapear datos incluyendo NOMBRE CONTRATISTA y CÉDULA real
    const datosMapeados = fletes.map(f => {
        // Aplanar datos del vehículo para compatibilidad
        const placa = f.vehiculo?.placa || f.placa || 'N/A';
        const placaKey = placa.toUpperCase().replace(/[\s-]/g, '');
        const infoV = vehMapExport[placaKey] || {};
        const conductor = infoV.conductor || f.vehiculo?.conductor || f.contratista || 'N/A';
        const contratista = infoV.contratista || MAPA_CONTRATISTAS[placa] || f.contratista || 'N/A';
        const cedula = infoV.doc_contratista || infoV.cedula_conductor || 'N/A';

        return {
            "ID": f.id,
            "FECHA": f.fecha,
            "DIA": f.dia,
            "PROVEEDOR": f.proveedor,
            "PLACA": placa,
            "CÉDULA CONTRATISTA": cedula,
            "NOMBRE CONTRATISTA": contratista,
            "CONDUCTOR": conductor,
            "AUXILIARES": f.auxiliares || '',
            "ZONA": f.zona,
            "POBLACION": f.poblacion,
            "PLANILLA": f.no_planilla || '',
            "FACTURAS EXTRA": f.facturas_adicionales || '',
            "ADICIONAL": f.adicionales || 'No',
            "V. NEGOCIADO": f.valor_adicional_negociacion || 0,
            "RAZÓN": f.razon_adicional_negociacion || '',
            "VALOR FLETE": f.precio,
            "PEDIDOS": f.no_pedidos || 0,
            "VALOR RUTA": f.valor_ruta || 0
        };
    });

    const ws = XLSX.utils.json_to_sheet(datosMapeados);
    const wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws, "Fletes");

    const nombreArchivo = esRango ? `Reporte_Fletes_${inicio}_a_${fin}.xlsx` : `Reporte_Fletes_${inicio}.xlsx`;
    XLSX.writeFile(wb, nombreArchivo);

    Swal.fire({
        icon: 'success',
        title: '¡Excel Generado!',
        text: `Se descargó el reporte correctamente`,
        timer: 2000,
        showConfirmButton: false,
        background: '#1e293b',
        color: '#fff'
    });
}

async function generarPDF() {
    // Definir opciones según la empresa
    let opcionesProveedores = '';
    const esTAT = (CURRENT_RAZON_SOCIAL === 'TAT');
    const session = CURRENT_SESSION;
    const role = (session?.profile?.rol || session?.user?.user_metadata?.rol || 'operario').toLowerCase();

    if (role === 'caja') {
        opcionesProveedores = `
            <option value="FAMILIA">TAT: FAMILIA</option>
            <option value="POSTOBON">TAT: POSTOBON</option>
            <option value="ZENU">TYM: ZENU</option>
            <option value="ALPINA-FLEISCHMANN">TYM: ALPINA-FLEISCHMANN</option>
        `;
    } else if (esTAT) {
        opcionesProveedores = `
            <option value="FAMILIA">FAMILIA</option>
            <option value="POSTOBON">POSTOBON</option>
        `;
    } else {
        opcionesProveedores = `
            <option value="ZENU">ZENU</option>
            <option value="ALPINA-FLEISCHMANN">ALPINA-FLEISCHMANN</option>
        `;
    }

    // Helper para el modal de PDF
    window.toggleRangoFechasPDF = function () {
        const tipo = document.getElementById('pdf-periodo-tipo')?.value;
        const finContainer = document.getElementById('pdf-fin-container');
        if (finContainer) {
            finContainer.style.display = (tipo === 'rango') ? 'block' : 'none';
        }
    };

    const { value: formValues } = await Swal.fire({
        title: '📄 Configurar Reporte PDF',
        html: `
            <div style="max-width: 350px; margin: 0 auto; padding: 20px 0;">
                <div style="margin-bottom: 22px;">
                    <label style="display: block; text-align: center; margin-bottom: 10px; font-weight: 600; font-size: 13px;">
                        Tipo de Periodo:
                    </label>
                    <select id="pdf-periodo-tipo" class="swal2-input" onchange="toggleRangoFechasPDF()" style="width: 100%; margin: 0;">
                        <option value="dia">Un Día</option>
                        <option value="rango" selected>Rango de Fechas</option>
                    </select>
                </div>

                <div style="margin-bottom: 22px;">
                    <label id="label-inicio" style="display: block; text-align: center; margin-bottom: 10px; font-weight: 600; font-size: 13px;">
                        Fecha Inicio:
                    </label>
                    <input id="pdf-fecha-inicio" type="date" class="swal2-input" value="${new Date().toISOString().split('T')[0]}" style="width: 100%; margin: 0;">
                </div>
                
                <div id="pdf-fin-container" style="margin-bottom: 22px;">
                    <label style="display: block; text-align: center; margin-bottom: 10px; font-weight: 600; font-size: 13px;">
                        Fecha Fin:
                    </label>
                    <input id="pdf-fecha-fin" type="date" class="swal2-input" value="${new Date().toISOString().split('T')[0]}" style="width: 100%; margin: 0;">
                </div>

                <div style="margin-bottom: 22px;">
                    <label for="pdf-proveedor" style="display: block; text-align: center; margin-bottom: 10px; font-weight: 600; font-size: 13px;">
                        Proveedor:
                    </label>
                    <select id="pdf-proveedor" class="swal2-input" style="width: 100%; margin: 0;">
                        <option value="">Todos los Proveedores</option>
                        ${opcionesProveedores}
                    </select>
                </div>

                ${role === 'caja' ? '' : `
                <div style="margin-bottom: 10px;">
                    <label for="pdf-tipo" style="display: block; text-align: center; margin-bottom: 10px; font-weight: 600; font-size: 13px;">
                        Tipo de Reporte:
                    </label>
                    <select id="pdf-tipo" class="swal2-input" style="width: 100%; margin: 0;">
                        <option value="fletes">Reporte de Fletes (Estándar)</option>
                        <option value="relacion">Relación de Planilla y Facturas</option>
                        <option value="individual">Comprobantes Individuales (2 pág/flete)</option>
                    </select>
                </div>
                ` }
            </div>
        `,
        showCancelButton: true,
        confirmButtonText: 'Generar PDF',
        cancelButtonText: 'Cancelar',
        background: '#1e293b',
        color: '#fff',
        width: '500px',
        didOpen: () => {
            window.toggleRangoFechasPDF();
        },
        preConfirm: () => {
            const periodoTipo = document.getElementById('pdf-periodo-tipo').value;
            const inicio = document.getElementById('pdf-fecha-inicio').value;
            const fin = document.getElementById('pdf-fecha-fin').value;
            const proveedor = document.getElementById('pdf-proveedor').value;
            const tipoSelect = document.getElementById('pdf-tipo');
            const tipo = tipoSelect ? tipoSelect.value : 'relacion';

            if (!inicio || (periodoTipo === 'rango' && !fin)) {
                Swal.showValidationMessage('Por favor selecciona las fechas');
                return false;
            }

            return { periodoTipo, inicio, fin, proveedor, tipo };
        }
    });

    if (!formValues) return;

    const { periodoTipo, inicio, fin, proveedor, tipo } = formValues;
    const esRango = (periodoTipo === 'rango');

    Swal.fire({
        title: 'Generando PDF...',
        text: esRango ? `${inicio} hasta ${fin}` : inicio,
        allowOutsideClick: false,
        didOpen: () => Swal.showLoading(),
        background: '#1e293b',
        color: '#fff'
    });

    // Filtrar datos desde la base de datos directamente
    let query = SupabaseClient.supabase
        .from('fletes')
        .select('*, vehiculo:vehiculos(placa, conductor)');

    if (esRango) {
        query = query.gte('fecha', inicio).lte('fecha', fin);
    } else {
        query = query.eq('fecha', inicio);
    }

    if (proveedor) {
        if (proveedor === 'ALPINA-FLEISCHMANN') {
            query = query.in('proveedor', ['ALPINA', 'FLEISCHMANN', 'ALPINA-FLEISCHMANN']);
        } else {
            query = query.eq('proveedor', proveedor);
        }
    } else {
        if (esTAT) {
            query = query.in('proveedor', ['FAMILIA', 'POSTOBON']);
        } else if (role !== 'caja') {
            query = query.in('proveedor', ['ALPINA', 'FLEISCHMANN', 'ZENU', 'ALPINA-FLEISCHMANN']);
        }
    }

    const { data: fletes, error } = await query.order('fecha', { ascending: true });

    if (error || !fletes || fletes.length === 0) {
        return Swal.fire({
            icon: 'info',
            title: 'Sin Datos',
            text: `No hay fletes registrados para ${fecha}${proveedor ? ' del proveedor ' + proveedor : ''}`,
            background: '#1e293b',
            color: '#fff'
        });
    }

    const { jsPDF } = window.jspdf;
    const doc = new jsPDF({
        orientation: tipo === 'individual' ? 'p' : 'l',
        unit: 'mm',
        format: 'a4'
    });

    // Helper: Cargar imagen a Base64
    const loadImageBase64 = (url) => {
        return new Promise((resolve, reject) => {
            const img = new Image();
            img.crossOrigin = 'Anonymous';
            img.onload = () => {
                const canvas = document.createElement('canvas');
                canvas.width = img.width;
                canvas.height = img.height;
                const ctx = canvas.getContext('2d');
                ctx.drawImage(img, 0, 0);
                resolve(canvas.toDataURL(url.endsWith('png') ? 'image/png' : 'image/jpeg'));
            };
            img.onerror = reject;
            img.src = url;
        });
    };

    // --- Pre-cargar Logos ---
    const logos = {
        TYM: await loadImageBase64('../assets/img/logo_tym.png').catch(() => null),
        TAT: await loadImageBase64('../assets/img/logo_tat.jpg').catch(() => null)
    };

    const fechaImpresion = new Date().toLocaleString('es-CO');

    // ==========================================================
    // MODO INDIVIDUAL: 2 PÁGINAS POR FLETE (ORIGINAL Y COPIA)
    // ==========================================================
    if (tipo === 'individual') {
        fletes.forEach((f, idx) => {
            const numFlete = String(f.id).padStart(6, '0');
            const esTAT = (f.proveedor === 'FAMILIA' || f.proveedor === 'POSTOBON');
            const logoData = esTAT ? logos.TAT : logos.TYM;
            const empresaNombre = esTAT ? "DISTRIBUCIONES DEL EJE CAFETERO SA" : "TIENDAS Y MARCAS EJE CAFETERO";
            const nitEmpresa = esTAT ? "NIT 901568117-1" : "NIT 900973929";

            const dibujarPagina = (etiqueta) => {
                // Margen y recuadro exterior
                doc.setDrawColor(200);
                doc.rect(10, 10, 190, 277);

                // Logo
                if (logoData) {
                    doc.addImage(logoData, esTAT ? 'JPEG' : 'PNG', 15, 15, 25, 25);
                }

                // Header
                doc.setFontSize(14);
                doc.setFont(undefined, 'bold');
                doc.text(empresaNombre, 45, 22);
                doc.setFontSize(10);
                doc.text(nitEmpresa, 45, 28);
                doc.setFontSize(16);
                doc.setTextColor(231, 76, 60); // Rojo suave
                doc.text(`COMPROBANTE DE FLETE #${numFlete}`, 195, 22, { align: 'right' });
                doc.setTextColor(0);
                doc.setFontSize(9);
                doc.text(etiqueta, 195, 28, { align: 'right' });

                // Datos Principales
                doc.setFont(undefined, 'bold');
                doc.setFillColor(245, 245, 245);
                doc.rect(15, 45, 180, 8, 'F');
                doc.setFontSize(10);
                doc.text("INFORMACIÓN GENERAL", 20, 51);

                doc.setFont(undefined, 'normal');
                doc.setFontSize(9);
                let currentY = 60;

                const drawRow = (label1, val1, label2, val2) => {
                    doc.setFont(undefined, 'bold');
                    doc.text(label1, 20, currentY);
                    doc.setFont(undefined, 'normal');
                    doc.text(String(val1), 55, currentY);

                    doc.setFont(undefined, 'bold');
                    doc.text(label2, 110, currentY);
                    doc.setFont(undefined, 'normal');
                    doc.text(String(val2), 145, currentY);
                    currentY += 8;
                };

                drawRow("FECHA:", f.fecha, "DÍA:", f.dia || 'N/A');
                drawRow("PLACA:", f.vehiculo?.placa || f.placa, "PROVEEDOR:", f.proveedor);
                drawRow("CONDUCTOR:", f.vehiculo?.conductor || f.contratista, "POBLACIÓN:", f.poblacion);
                drawRow("PLANILLA:", f.no_planilla || 'N/A', "FACTURAS:", f.no_pedidos || '0');

                currentY += 5;
                doc.setFont(undefined, 'bold');
                doc.rect(15, currentY, 180, 8, 'F');
                doc.text("VALORES DEL FLETE", 20, currentY + 6);
                currentY += 15;

                const moneyFormatterLarge = new Intl.NumberFormat('es-CO', { style: 'currency', currency: 'COP', maximumFractionDigits: 0 });

                drawRow("VALOR RUTA:", moneyFormatterLarge.format(f.valor_ruta || 0), "VALOR FLETE:", moneyFormatterLarge.format(f.precio || 0));

                if ((f.valor_adicional_negociacion || 0) > 0 || (f.razon_adicional_negociacion && f.razon_adicional_negociacion.trim() !== '' && f.razon_adicional_negociacion !== '-')) {
                    drawRow("ADICIONAL:", moneyFormatterLarge.format(f.valor_adicional_negociacion || 0), "MOTIVO:", "");
                    doc.setFontSize(8);
                    doc.text(f.razon_adicional_negociacion || 'Sin motivo especificado', 20, currentY);
                    currentY += 10;
                }

                currentY += 10;
                doc.setFontSize(14);
                doc.setFont(undefined, 'bold');
                doc.text("TOTAL A PAGAR:", 110, currentY);
                doc.text(moneyFormatterLarge.format(f.precio || 0), 195, currentY, { align: 'right' });

                // Firmas
                currentY = 240;
                doc.line(20, currentY, 90, currentY);
                doc.line(120, currentY, 190, currentY);
                doc.setFontSize(8);
                doc.text("ENTREGADO POR (CAJA/ADM)", 55, currentY + 5, { align: 'center' });
                doc.text("RECIBIDO POR (CONDUCTOR)", 155, currentY + 5, { align: 'center' });

                doc.setFontSize(7);
                doc.setTextColor(150);
                doc.text(`Impreso el ${fechaImpresion} - FletesApp Logistics`, 105, 285, { align: 'center' });
                doc.setTextColor(0);
            };

            // Página 1: ORIGINAL
            dibujarPagina("ORIGINAL");

            // Página 2: COPIA
            doc.addPage();
            dibujarPagina("COPIA");

            // Si no es el último flete, añadir página para el siguiente
            if (idx < fletes.length - 1) {
                doc.addPage();
            }
        });

        const nombreArchivo = `Comprobantes_Fletes_${inicio}${esRango ? '_al_' + fin : ''}.pdf`;
        doc.save(nombreArchivo);

        Swal.fire({
            icon: 'success',
            title: 'PDF Generado',
            text: `Se han generado los comprobantes para ${fletes.length} fletes.`,
            background: '#1e293b',
            color: '#fff'
        });
        return;
    }

    // ==========================================================
    // LÓGICA REPORTE TABULAR: AGRUPADO POR DÍA → PROVEEDOR
    // ==========================================================

    // Mapear y agrupar
    const fletesMapeados = fletes.map(f => {
        const flatFlete = {
            ...f,
            placa: f.vehiculo?.placa || f.placa || 'N/A',
            contratista: f.vehiculo?.conductor || f.contratista || 'N/A'
        };
        const prov = flatFlete.proveedor || 'SIN PROVEEDOR';
        if (prov === 'FAMILIA' || prov === 'POSTOBON') {
            return { ...flatFlete, _provAgrupado: 'FAMILIA' };
        }
        if (['ALPINA', 'FLEISCHMANN', 'ALPINA-FLEISCHMANN'].includes(prov)) {
            return { ...flatFlete, _provAgrupado: 'ALPINA-FLEISCHMANN' };
        }
        return { ...flatFlete, _provAgrupado: prov };
    });

    // Obtener días únicos en orden
    const diasUnicos = [...new Set(fletesMapeados.map(f => f.fecha))].sort();
    let esPrimerPagina = true;

    for (const diaActual of diasUnicos) {
        const fletesDia = fletesMapeados.filter(f => f.fecha === diaActual);
        if (fletesDia.length === 0) continue;

        // Obtener proveedores del día
        const proveedoresDia = [...new Set(fletesDia.map(f => f._provAgrupado))].sort();

        // Acumuladores del día para el gran total
        let grandTotalRuta = 0, grandTotalFlete = 0, grandTotalPedidos = 0;
        let grandTotalFacturas = 0, grandTotalValorRuta2 = 0; // para 'relacion'

        // Formatear la fecha para mostrar en el header (yyyy-mm-dd → dd/mm/yyyy)
        const partesFecha = diaActual.split('-');
        const fechaFormateada = partesFecha.length === 3
            ? `${partesFecha[2]}/${partesFecha[1]}/${partesFecha[0]}`
            : diaActual;

        // Obtener el nombre del día si está disponible
        const primerFleteDia = fletesDia[0];
        const diaNombre = primerFleteDia.dia || '';
        const tituloFecha = diaNombre ? `${diaNombre} ${fechaFormateada}` : fechaFormateada;

        // Helper: dibujar encabezado para un proveedor en una fecha dada
        const dibujarHeaderDia = (docInstance, provActual) => {
            const esProvTAT = provActual === 'FAMILIA';
            const logoData = esProvTAT ? logos.TAT : logos.TYM;
            const logoFormat = esProvTAT ? 'JPEG' : 'PNG';
            const headerText = esProvTAT
                ? 'PLANILLA FLETES TAT DISTRIBUCIONES DEL EJE CAFETERO SA'
                : 'PLANILLA FLETES TIENDAS Y MARCAS EJE CAFETERO';
            const nitText = esProvTAT ? 'NIT 901568117-1' : 'NIT 900973929';
            const subtituloText = esProvTAT
                ? 'TAT - DISTRIBUCIONES DEL EJE CAFETERO SA NIT 901568117-1'
                : 'TIENDAS Y MARCAS EJE CAFETERO NIT 900973929';

            if (logoData) {
                try {
                    docInstance.addImage(logoData, logoFormat, 10, esProvTAT ? 2 : 5, esProvTAT ? 25 : 20, esProvTAT ? 25 : 20);
                } catch (e) { }
            }

            docInstance.setFontSize(11);
            docInstance.setFont(undefined, 'bold');

            if (tipo === 'relacion') {
                docInstance.text('RELACION DE PLANILLA Y FACTURAS', 148, 10, { align: 'center' });
                docInstance.setFontSize(9);
                docInstance.text(subtituloText, 148, 16, { align: 'center' });
            } else {
                docInstance.text(headerText, 148, 10, { align: 'center' });
                docInstance.setFontSize(10);
                docInstance.text(nitText, 148, 16, { align: 'center' });
            }

            docInstance.setFont(undefined, 'normal');
            docInstance.setFontSize(8);
            docInstance.text(`Generado: ${fechaImpresion}`, 287, 10, { align: 'right' });
            docInstance.text(`Fecha Reporte: ${tituloFecha}`, 287, 16, { align: 'right' });
            docInstance.text(`Proveedor: ${provActual}`, 14, 28);
        };

        // Iterar proveedores del día
        for (let pi = 0; pi < proveedoresDia.length; pi++) {
            const provActual = proveedoresDia[pi];
            const fletesProv = fletesDia.filter(f => f._provAgrupado === provActual);
            if (fletesProv.length === 0) continue;

            // Nueva página: al inicio o entre tablas
            if (!esPrimerPagina) {
                doc.addPage();
            }
            esPrimerPagina = false;

            dibujarHeaderDia(doc, provActual);

            let bodyData = [];
            let head = [];
            let columnStyles = {};

            if (tipo === 'relacion') {
                head = [['ZONA', 'N. DE PLANILLA', 'FACTURAS ADICIONALES', 'CONDUCTOR', 'AUXILIAR', 'N. FACTURAS', 'VALOR RUTA']];
                let totalFacturas = 0, totalValorRuta = 0;

                bodyData = fletesProv.map(f => {
                    const nFact = f.no_pedidos || 0;
                    const vRuta = f.valor_ruta || 0;
                    totalFacturas += nFact;
                    totalValorRuta += vRuta;
                    return [f.zona || '', f.no_planilla || '', f.facturas_adicionales || '',
                    f.contratista || '', f.auxiliares || '', nFact, moneyFormatter.format(vRuta)];
                });

                grandTotalFacturas += totalFacturas;
                grandTotalValorRuta2 += totalValorRuta;

                bodyData.push([
                    { content: `SUBTOTAL ${provActual}`, colSpan: 5, styles: { fontStyle: 'bold', fillColor: [230, 240, 255], halign: 'right' } },
                    { content: totalFacturas, styles: { fontStyle: 'bold', fillColor: [230, 240, 255], halign: 'center' } },
                    { content: moneyFormatter.format(totalValorRuta), styles: { fontStyle: 'bold', fillColor: [230, 240, 255], halign: 'right' } }
                ]);

                columnStyles = {
                    0: { cellWidth: 25 }, 1: { cellWidth: 35 }, 2: { cellWidth: 50 },
                    3: { cellWidth: 50 }, 4: { cellWidth: 45 },
                    5: { cellWidth: 25, halign: 'center' }, 6: { cellWidth: 47, halign: 'right' }
                };
            } else {
                head = [['RUTA', 'PLACA', 'CONDUCTOR', 'AUXILIAR', 'VR. PEDIDO', 'POBLACIÓN', 'FLETE INICIAL', 'NEGOCIACIÓN', 'TOTAL FLETE FINAL', 'FIRMA']];
                let totalRuta = 0, totalFleteInicial = 0, totalNegociacion = 0, totalFleteFinal = 0;

                bodyData = fletesProv.map(f => {
                    const vRuta = f.valor_ruta || 0;
                    const vFleteFinal = f.precio || 0;
                    const vNegociacion = f.valor_adicional_negociacion || 0;
                    
                    // Calcular flete inicial restando la negociación del total
                    const vFleteInicial = vFleteFinal - vNegociacion;
                    
                    totalRuta += vRuta;
                    totalFleteInicial += vFleteInicial;
                    totalNegociacion += vNegociacion;
                    totalFleteFinal += vFleteFinal;
                    
                    return [
                        f.zona || '', 
                        f.placa, 
                        f.contratista, 
                        f.auxiliares || '',
                        moneyFormatter.format(vRuta), 
                        f.poblacion || '', 
                        moneyFormatter.format(vFleteInicial),
                        moneyFormatter.format(vNegociacion),
                        moneyFormatter.format(vFleteFinal),
                        ''
                    ];
                });

                grandTotalRuta += totalRuta;
                grandTotalFlete += totalFleteFinal;

                bodyData.push([
                    { content: `SUBTOTAL ${provActual}`, colSpan: 4, styles: { fontStyle: 'bold', fillColor: [230, 240, 255], halign: 'right' } },
                    { content: moneyFormatter.format(totalRuta), styles: { fontStyle: 'bold', fillColor: [230, 240, 255], halign: 'right' } },
                    { content: '', styles: { fillColor: [230, 240, 255] } },
                    { content: moneyFormatter.format(totalFleteInicial), styles: { fontStyle: 'bold', fillColor: [230, 240, 255], halign: 'right' } },
                    { content: moneyFormatter.format(totalNegociacion), styles: { fontStyle: 'bold', fillColor: [230, 240, 255], halign: 'right' } },
                    { content: moneyFormatter.format(totalFleteFinal), styles: { fontStyle: 'bold', fillColor: [230, 240, 255], halign: 'right' } },
                    { content: '', styles: { fillColor: [230, 240, 255] } }
                ]);

                columnStyles = {
                    0: { cellWidth: 22 }, 
                    1: { cellWidth: 18 }, 
                    2: { cellWidth: 48 },
                    3: { cellWidth: 35 }, 
                    4: { cellWidth: 28, halign: 'right' }, 
                    5: { cellWidth: 32 },
                    6: { cellWidth: 26, halign: 'right' },
                    7: { cellWidth: 26, halign: 'right' },
                    8: { cellWidth: 26, halign: 'right' },
                    9: { cellWidth: 36 }
                };
            }

            doc.autoTable({
                startY: 33,
                head: head,
                body: bodyData,
                theme: 'grid',
                headStyles: {
                    fillColor: provActual === 'FAMILIA' ? [249, 115, 22] : [41, 128, 185],
                    fontSize: 7,
                    halign: 'center'
                },
                bodyStyles: { fontSize: 6.5, overflow: 'linebreak', cellPadding: 1.5 },
                columnStyles: columnStyles,
                margin: { left: 10, right: 10, top: 33 },
                rowPageBreak: 'avoid',
                didDrawPage: (data) => {
                    if (data.pageNumber > 1) {
                        dibujarHeaderDia(doc, provActual);
                    }
                }
            });
        }

        // --- GRAN TOTAL DEL DÍA ---
        let finalY = doc.lastAutoTable.finalY + 5;
        if (finalY > 248) {
            doc.addPage();
            finalY = 20;
        }

        doc.setFontSize(9);
        doc.setFont(undefined, 'bold');

        if (tipo === 'relacion') {
            doc.text(
                `TOTAL DÍA ${tituloFecha}:  Facturas: ${grandTotalFacturas}   Total: ${moneyFormatter.format(grandTotalValorRuta2)}`,
                14, finalY
            );
        } else {
            doc.text(
                `TOTAL DÍA ${tituloFecha}:  VR. Ruta: ${moneyFormatter.format(grandTotalRuta)}   Total Flete: ${moneyFormatter.format(grandTotalFlete)}`,
                14, finalY
            );
        }

        // --- NOTAS DE NEGOCIACIÓN DEL DÍA: ELIMINADAS ---
    }

    // Nombre del archivo con rango de fechas
    const nombreRango = esRango ? `${inicio}_al_${fin}` : inicio;
    doc.save(`Reporte_Fletes_${nombreRango}.pdf`);

    Swal.fire({
        icon: 'success',
        title: '¡PDF Generado!',
        text: `Reporte del ${esRango ? inicio + ' al ' + fin : inicio} descargado.`,
        timer: 2500,
        showConfirmButton: false,
        background: '#1e293b',
        color: '#fff'
    });
}

// ==========================================================
// 👷 REPORTE HORAS EXTRAS AUXILIAR
// ==========================================================

// Tabla de horas extras por población (fija según definición del negocio)
const HORAS_EXTRAS_POBLACION = {
    "AGUADAS PACORA": 2,
    "ALCALA ULLOA": 2,
    "ANSERMA": 2,
    "ANSERMA NUEVO 2T": 2,
    "APIA": 2,
    "ARABIA ALTAGRACIA": 1,
    "ARANZAZU FILADELFIA": 2,
    "ARGELIA EL CAIRO": 2,
    "ARMENIA": 2,
    "ARMENIA FLEISCHMANN": 2,
    "ARMENIA SUPERMERCADO": 2,
    "BALBOA LA CELIA": 2,
    "BELEN DE UMBRIA": 2,
    "CAICEDONIA": 2,
    "CAIMO BARCELONA": 2,
    "CALARCA": 1,
    "CALARCA SUPERMERCADO": 2,
    "CARTAGO": 1,
    "CARTAGO 2T": 1,
    "CHINCHINA": 1,
    "CHINCHINA SUPERMERCADO": 1,
    "CIRCASIA": 1,
    "CORDOBA PIJAO BVISTA": 2,
    "EL AGUILA": 2,
    "EL AGUILA VILLA NUEVA": 2,
    "FILANDIA": 2,
    "GENOVA": 2,
    "GUATICA": 2,
    "IRRA LA FELISA VER RIOSUCIO": 2,
    "LA VIRGINIA": 2,
    "MANIZALES SUPERMERCADO": 2,
    "MANIZALES VILLAMARIA": 2,
    "MARMATO": 2,
    "MARMATO LA MERCED": 2,
    "MARSELLA": 1,
    "MISTRATO": 2,
    "MONTENEGRO": 1,
    "MONTENEGRO PTAPAO": 2,
    "NEIRA": 2,
    "PACORA SALAMINA": 2,
    "PALESTINA ARAUCA": 2,
    "PEREIRA FLEISCHMANN": 0,
    "PEREIRA-DOSQUEBRADAS": 0,
    "PEREIRA - DOSQUEBRADAS": 0,
    "PUEBLO RICO": 2,
    "QUIMBAYA": 2,
    "QUINCHIA": 2,
    "RDA S JOSE BELALCAZAR": 2,
    "RIOSUCIO": 2,
    "RIOSUCIO-SUPIA SUPERMERCADO": 2,
    "SALENTO": 2,
    "SANTA CECILIA": 2,
    "SANTA ROSA": 0,
    "SANTA ROSA FLEISCHMANN": 0,
    "SANTUARIO": 2,
    "SUPIA": 2,
    "TEBAIDA": 2,
    "VITERBO": 2,
};

async function generarReporteAuxiliar() {
    const hoy = new Date().toISOString().split('T')[0];
    const primerDiaMes = hoy.substring(0, 8) + '01';

    const { value: form } = await Swal.fire({
        title: '👷 Reporte Horas Extras',
        background: '#1e293b',
        color: '#fff',
        width: '480px',
        html: `
            <div style="text-align:left; padding: 10px 0;">
                <div style="margin-bottom:16px;">
                    <label style="display:block; font-size:13px; font-weight:600; margin-bottom:6px;">Fecha inicio:</label>
                    <input id="rep-inicio" type="date" class="swal2-input" value="${primerDiaMes}" style="width:100%; margin:0;">
                </div>
                <div style="margin-bottom:4px;">
                    <label style="display:block; font-size:13px; font-weight:600; margin-bottom:6px;">Fecha fin:</label>
                    <input id="rep-fin" type="date" class="swal2-input" value="${hoy}" style="width:100%; margin:0;">
                </div>
            </div>
        `,
        showCancelButton: true,
        confirmButtonText: 'Generar Reporte',
        cancelButtonText: 'Cancelar',
        preConfirm: () => {
            const inicio = document.getElementById('rep-inicio').value;
            const fin    = document.getElementById('rep-fin').value;
            if (!inicio || !fin) { Swal.showValidationMessage('Selecciona las fechas'); return false; }
            if (inicio > fin)    { Swal.showValidationMessage('La fecha inicio no puede ser mayor a la fin'); return false; }
            return { inicio, fin };
        }
    });

    if (!form) return;
    const { inicio, fin } = form;

    Swal.fire({
        title: 'Generando reporte...',
        allowOutsideClick: false,
        background: '#1e293b',
        color: '#fff',
        didOpen: () => Swal.showLoading()
    });

    // Traer todos los fletes ALPINA/FLEISCHMANN del período
    const { data: fletes, error } = await SupabaseClient.supabase
        .from('fletes')
        .select('fecha, dia, poblacion, auxiliares, proveedor')
        .gte('fecha', inicio)
        .lte('fecha', fin)
        .in('proveedor', ['ALPINA', 'FLEISCHMANN'])
        .order('fecha', { ascending: true })
        .limit(5000);

    if (error) {
        return Swal.fire({ icon: 'error', title: 'Error', text: error.message, background: '#1e293b', color: '#fff' });
    }

    if (!fletes || fletes.length === 0) {
        return Swal.fire({ icon: 'info', title: 'Sin datos', text: `No hay fletes ALPINA en el período.`, background: '#1e293b', color: '#fff' });
    }

    // ── Normalizar campo auxiliares ──────────────────────────────
    const extraerNombres = (raw) => {
        if (!raw) return [];
        let texto = raw.toUpperCase();
        // Remover patrón "N (" al inicio: "1 (", "2 ("
        texto = texto.replace(/^\d+\s*\(/, '').replace(/\)$/, '');
        // Remover paréntesis residuales
        texto = texto.replace(/[()]/g, '');
        // Separar por coma y normalizar espacios internos (múltiples → uno)
        return texto.split(',')
            .map(n => n.trim().replace(/\s+/g, ' '))
            .filter(n => n.length > 0);
    };

    // ── Construir índice: fecha+nombre → flete ───────────────────
    // Esto evita contar el mismo flete dos veces si un auxiliar aparece
    // en dos fletes el mismo día
    const auxiliaresConocidos = LISTA_AUXILIARES_ALPINA
        .filter(a => a !== 'NO APLICA')
        .sort();

    const dataPorAuxiliar = {};

    auxiliaresConocidos.forEach(aux => {
        const auxNorm = aux.trim().toUpperCase().replace(/\s+/g, ' ');
        // Obtener las palabras del apellido (última y penúltima)
        const partes = auxNorm.split(' ');
        // Usamos las últimas 2 palabras (apellidos) para match flexible
        const apellido1 = partes.length >= 2 ? partes[partes.length - 2] : partes[0];
        const apellido2 = partes[partes.length - 1];

        const filas = [];
        const fechasVistas = new Set();

        fletes.forEach(f => {
            const nombres = extraerNombres(f.auxiliares);
            // Verificar si alguno de los nombres extraídos contiene ambos apellidos
            const encontrado = nombres.some(n => {
                // Match: el nombre debe contener los dos apellidos del auxiliar
                return n.includes(apellido1) && n.includes(apellido2);
            });
            if (!encontrado) return;

            const pobNorm = (f.poblacion || '').trim().toUpperCase();
            const horas = HORAS_EXTRAS_POBLACION[pobNorm] ??
                          HORAS_EXTRAS_POBLACION[f.poblacion] ?? 0;

            fechasVistas.add(f.fecha);
            filas.push({
                fecha:     f.fecha,
                dia:       f.dia || '',
                poblacion: f.poblacion || '',
                horas
            });
        });

        if (filas.length > 0) {
            const totalHoras = filas.reduce((s, r) => s + r.horas, 0);
            dataPorAuxiliar[aux] = {
                filas,
                totalHoras,
                diasUnicos: fechasVistas.size
            };
        }
    });

    if (Object.keys(dataPorAuxiliar).length === 0) {
        return Swal.fire({ icon: 'info', title: 'Sin resultados', text: 'Ningún auxiliar aparece en fletes del período.', background: '#1e293b', color: '#fff' });
    }

    // ── Construir Excel ──────────────────────────────────────────
    const wb = XLSX.utils.book_new();

    // Hoja RESUMEN
    const resumenData = [
        [`RESUMEN HORAS EXTRAS AUXILIARES ALPINA — ${inicio} al ${fin}`],
        [],
        ['AUXILIAR', 'DÍAS TRABAJADOS', 'TOTAL HORAS EXTRAS'],
    ];
    Object.entries(dataPorAuxiliar).forEach(([aux, { diasUnicos, totalHoras }]) => {
        resumenData.push([aux, diasUnicos, totalHoras]);
    });
    const wsResumen = XLSX.utils.aoa_to_sheet(resumenData);
    wsResumen['!cols'] = [{ wch: 42 }, { wch: 18 }, { wch: 20 }];
    wsResumen['!merges'] = [{ s: { r: 0, c: 0 }, e: { r: 0, c: 2 } }];
    XLSX.utils.book_append_sheet(wb, wsResumen, 'RESUMEN');

    // Una hoja por auxiliar
    Object.entries(dataPorAuxiliar).forEach(([aux, { filas, totalHoras, diasUnicos }]) => {
        const wsData = [
            [aux],
            [`Período: ${inicio} al ${fin}  |  Días trabajados: ${diasUnicos}`],
            [],
            ['FECHA', 'DÍA', 'POBLACIÓN / RUTA', 'HORAS EXTRAS'],
        ];
        filas.forEach(f => wsData.push([f.fecha, f.dia, f.poblacion, f.horas]));
        wsData.push([]);
        wsData.push(['', '', 'TOTAL HORAS EXTRAS:', totalHoras]);

        const ws = XLSX.utils.aoa_to_sheet(wsData);
        ws['!cols'] = [{ wch: 14 }, { wch: 12 }, { wch: 38 }, { wch: 16 }];
        ws['!merges'] = [
            { s: { r: 0, c: 0 }, e: { r: 0, c: 3 } },
            { s: { r: 1, c: 0 }, e: { r: 1, c: 3 } },
        ];

        // Nombre único de pestaña (máx 31 chars Excel)
        let nombreHoja = aux.split(' ').slice(0, 3).join(' ').substring(0, 31);
        let intento = nombreHoja;
        let cnt = 1;
        while (wb.SheetNames.includes(intento)) {
            intento = nombreHoja.substring(0, 28) + ` ${cnt++}`;
        }
        XLSX.utils.book_append_sheet(wb, ws, intento);
    });

    XLSX.writeFile(wb, `HorasExtras_${inicio}_${fin}.xlsx`);

    Swal.fire({
        icon: 'success',
        title: '¡Reporte generado!',
        html: `<b>${Object.keys(dataPorAuxiliar).length}</b> auxiliares con actividad en el período`,
        timer: 3000,
        showConfirmButton: false,
        background: '#1e293b',
        color: '#fff'
    });
}

// ==========================================================
// 💳 MÓDULO DE PAGOS (contabilidad / caja)
// ==========================================================

// Inicializa las fechas del módulo de pagos con el mes actual
function initFechasPagos() {
    const hoy  = new Date();
    const yyyy = hoy.getFullYear();
    const mm   = String(hoy.getMonth() + 1).padStart(2, '0');
    const dd   = String(hoy.getDate()).padStart(2, '0');
    const desdeEl = document.getElementById('pagos-desde');
    const hastaEl = document.getElementById('pagos-hasta');
    if (desdeEl && !desdeEl.value) desdeEl.value = `${yyyy}-${mm}-01`;
    if (hastaEl && !hastaEl.value) hastaEl.value = `${yyyy}-${mm}-${dd}`;
}

// La función generarOpcionesQuincena ya no es necesaria pero se conserva vacía por compatibilidad
function generarOpcionesQuincena() {}

async function cargarModuloPagos() {
    initFechasPagos();
    const desde   = document.getElementById('pagos-desde')?.value || '';
    const hasta   = document.getElementById('pagos-hasta')?.value || '';
    const tbody   = document.getElementById('tablaPagos');
    const resumen = document.getElementById('pagos-resumen');

    if (!desde || !hasta) return;

    const proveedor = document.getElementById('pagos-proveedor')?.value || '';
    const estado    = document.getElementById('pagos-estado')?.value || '';

    tbody.innerHTML = `<tr><td colspan="10" style="text-align:center"><i class="ri-loader-4-line rotate"></i> Cargando...</td></tr>`;

    let query = SupabaseClient.supabase
        .from('fletes')
        .select('id, fecha, dia, proveedor, contratista, placa, poblacion, precio, estado_pago, fecha_pago, pagado_por, desc_retencion, desc_seguridad, desc_vales')
        .gte('fecha', desde)
        .lte('fecha', hasta)
        .order('placa',  { ascending: true })
        .order('fecha',  { ascending: true })
        .limit(2000);

    // Filtrar por empresa igual que obtenerFletes() para no mezclar fletes de otra razón social
    const rsActual = (CURRENT_RAZON_SOCIAL || '').toUpperCase();
    if (rsActual === 'TAT') {
        query = query.or('razon_social.eq.TAT,proveedor.eq.POLAR');
    } else if (rsActual && rsActual !== 'GLOBAL') {
        query = query.eq('razon_social', rsActual);
    }

    if (proveedor) query = query.eq('proveedor', proveedor);
    if (estado)    query = query.eq('estado_pago', estado);

    const { data: fletes, error } = await query;

    if (error) {
        tbody.innerHTML = `<tr><td colspan="10" style="text-align:center; color:#ef4444;">Error: ${error.message}</td></tr>`;
        return;
    }

    if (!fletes || fletes.length === 0) {
        tbody.innerHTML = `<tr><td colspan="14" style="text-align:center; color: var(--text-muted);">No hay fletes en este período</td></tr>`;
        if (resumen) resumen.style.display = 'none';
        return;
    }

    // ── Calcular descuentos_quincena existentes para el periodo ──────
    // Determinar quincena del rango seleccionado
    const _periodoQ = _calcPeriodoQuincena(desde);

    // Cargar vehículos (de la empresa para caché y todos para resolver cédulas cruzadas como POLAR) y descuentos en paralelo.
    const [resVehiculos, { data: vehiculosTodos }, { data: dqRows }] = await Promise.all([
        SupabaseClient.vehiculos.getAll(),
        SupabaseClient.supabase
            .from('vehiculos')
            .select('placa, conductor, cedula_conductor, contratista, doc_contratista, estado_vehiculo, activo, razon_social')
            .limit(5000),
        SupabaseClient.supabase
            .from('descuentos_quincena')
            .select('placa, seguridad, vales')
            .eq('periodo', _periodoQ)
    ]);

    const vehiculosSource = resVehiculos.success ? resVehiculos.data : [];
    // Aprovechar la carga para actualizar la caché en memoria
    if (vehiculosSource.length > 0) FLOTA_VEHICULOS = vehiculosSource;

    const dqMap = {}; // placa → { seguridad, vales }
    (dqRows || []).forEach(r => { dqMap[r.placa] = { seguridad: r.seguridad || 0, vales: r.vales || 0 }; });

    // Construir mapa priorizando: activo/temporal > eliminado, con cédula > sin cédula, misma empresa > otra empresa
    // Los vehículos activos y temporales siempre tienen prioridad sobre eliminados (score base 1000 vs 0).
    // Si un activo/temporal no tiene doc_contratista, se usa cedula_conductor como fallback.
    const vehiculoMap = {}; // placa normalizada → { contratista, doc_contratista, conductor, cedula_conductor, _score }
    const _allVehs = (vehiculosTodos && vehiculosTodos.length > 0) ? vehiculosTodos : vehiculosSource;
    _allVehs.forEach(v => {
        const key = (v.placa || '').toUpperCase().replace(/[\s-]/g, '');
        if (!key) return;
        const estadoV = (v.estado_vehiculo || '').toLowerCase();
        const esEliminado = estadoV === 'eliminado';
        const esTemporal  = estadoV === 'temporal';
        const esActivo    = estadoV === 'activo' || (!estadoV && v.activo !== false);
        // Fallback: si no hay doc_contratista, usar cedula_conductor
        const doc  = (v.doc_contratista || '').trim() || (v.cedula_conductor || '').trim();
        const cont = (v.contratista || '').trim() || (v.conductor || '').trim();
        const cedConductor = (v.cedula_conductor || '').trim();
        const nomConductor = (v.conductor || '').trim();
        const mismaRs = !rsActual || rsActual === 'GLOBAL' || (v.razon_social || '').toUpperCase() === rsActual;
        // Activos y temporales puntúan alto (1000), eliminados bajo (0)
        const baseScore = esEliminado ? 0 : (esTemporal ? 900 : 1000);
        const score = baseScore + (doc ? 10 : 0) + (mismaRs ? 1 : 0);

        const prev = vehiculoMap[key];
        if (!prev || score > prev._score) {
            vehiculoMap[key] = {
                contratista: cont || prev?.contratista || '',
                doc_contratista: doc || prev?.doc_contratista || '',
                conductor: nomConductor || prev?.conductor || '',
                cedula_conductor: cedConductor || prev?.cedula_conductor || '',
                _score: score
            };
        }
    });

    // ── Calcular resumen ─────────────────────────────────────────────
    const pagados    = fletes.filter(f => f.estado_pago === 'PAGADO');
    const pendientes = fletes.filter(f => f.estado_pago !== 'PAGADO');
    const sumPagado    = pagados.reduce((s, f) => s + (f.precio || 0), 0);
    const sumPendiente = pendientes.reduce((s, f) => s + (f.precio || 0), 0);
    const sumTotal     = fletes.reduce((s, f) => s + (f.precio || 0), 0);

    if (resumen) {
        resumen.style.display = 'block';
        document.getElementById('pagos-count-pagado').textContent    = pagados.length;
        document.getElementById('pagos-total-pagado').textContent     = moneyFormatter.format(sumPagado);
        document.getElementById('pagos-count-pendiente').textContent  = pendientes.length;
        document.getElementById('pagos-total-pendiente').textContent  = moneyFormatter.format(sumPendiente);
        document.getElementById('pagos-count-total').textContent      = fletes.length;
        document.getElementById('pagos-total-total').textContent      = moneyFormatter.format(sumTotal);
    }

    // ── Estilos compartidos ──────────────────────────────────────────
    const inputDescStyle = `width:90px; background:rgba(15,23,42,0.8); border:1px solid rgba(255,255,255,0.12);
        border-radius:6px; padding:4px 8px; color:#e2e8f0; font-size:0.8rem; font-family:inherit; text-align:right;`;

    const TASA_RETENCION = 0.02;

    // ── Agrupar pendientes por placa para saber cuáles placas tienen fila de desc. global ──
    const placasPendientes = [...new Set(pendientes.map(f => f.placa))];

    // ── Renderizar tabla ─────────────────────────────────────────────
    const fragment = document.createDocumentFragment();

    // Procesar flete por flete (ya vienen ordenados por placa, luego fecha)
    let ultimaPlaca = null;

    fletes.forEach(f => {
        const esPagado = f.estado_pago === 'PAGADO';
        const ret = f.desc_retencion || 0;
        const retAuto = esPagado ? ret : Math.round((f.precio || 0) * TASA_RETENCION);

        // Descuentos globales de la quincena para esta placa
        const dqPlaca   = dqMap[f.placa] || { seguridad: 0, vales: 0 };

        // ── Fila separadora de placa cuando cambia (solo pendientes) ──
        if (!esPagado && f.placa !== ultimaPlaca) {
            ultimaPlaca = f.placa;
            const placasPendientesFletes = pendientes.filter(p => p.placa === f.placa);
            const totalPlaca = placasPendientesFletes.reduce((s, p) => s + (p.precio || 0), 0);
            const retTotalPlaca = Math.round(totalPlaca * TASA_RETENCION);

            const trHeader = document.createElement('tr');
            trHeader.style.cssText = 'background:rgba(30,41,59,0.9); border-top:2px solid rgba(59,130,246,0.3);';
            trHeader.dataset.placaHeader = f.placa;
            trHeader.innerHTML = `
                <td colspan="8" style="padding:8px 12px;">
                    <div style="display:flex; align-items:center; gap:10px; flex-wrap:wrap;">
                        <span class="badge-plate" style="font-size:0.8rem;">${f.placa}</span>
                        <span style="font-size:0.75rem; color:var(--text-muted);">
                            ${placasPendientesFletes.length} flete${placasPendientesFletes.length !== 1 ? 's' : ''} ·
                            Bruto: <strong>${moneyFormatter.format(totalPlaca)}</strong> ·
                            Retención auto: <strong style="color:#fbbf24;">${moneyFormatter.format(retTotalPlaca)}</strong>
                        </span>
                    </div>
                </td>
                <td colspan="2" style="padding:8px 6px;">
                    <div style="font-size:0.63rem; color:#a78bfa; margin-bottom:3px; font-weight:600; text-transform:uppercase; letter-spacing:0.5px;">
                        <i class="ri-shield-check-line"></i> Seguridad — toda la quincena
                    </div>
                    <input type="text" inputmode="numeric"
                        class="desc-global desc-seg-global" data-placa="${f.placa}"
                        value="${_fmtDesc(dqPlaca.seguridad)}" data-raw="${dqPlaca.seguridad}"
                        placeholder="0"
                        style="${inputDescStyle} border-color:rgba(139,92,246,0.5); color:#c4b5fd; width:110px;"
                        oninput="_onDescGlobal(this)" onfocus="_descFocus(this)" onblur="_descBlur(this)">
                </td>
                <td colspan="2" style="padding:8px 6px;">
                    <div style="font-size:0.63rem; color:#f9a8d4; margin-bottom:3px; font-weight:600; text-transform:uppercase; letter-spacing:0.5px;">
                        <i class="ri-coupon-line"></i> Vales — toda la quincena
                    </div>
                    <input type="text" inputmode="numeric"
                        class="desc-global desc-val-global" data-placa="${f.placa}"
                        value="${_fmtDesc(dqPlaca.vales)}" data-raw="${dqPlaca.vales}"
                        placeholder="0"
                        style="${inputDescStyle} border-color:rgba(236,72,153,0.5); color:#f9a8d4; width:110px;"
                        oninput="_onDescGlobal(this)" onfocus="_descFocus(this)" onblur="_descBlur(this)">
                </td>
                <td colspan="2"></td>
            `;
            fragment.appendChild(trHeader);
        }

        const neto = esPagado
            ? (f.precio || 0) - ret - (dqPlaca.seguridad || 0) - (dqPlaca.vales || 0)
            : (f.precio || 0) - retAuto;

        const tr = document.createElement('tr');
        tr.style.opacity = esPagado ? '0.65' : '1';
        tr.dataset.id    = f.id;
        tr.dataset.placa = f.placa;

        if (esPagado) {
            tr.innerHTML = `
                <td><input type="checkbox" class="chk-pago" data-id="${f.id}" disabled></td>
                <td><span class="badge" style="background:rgba(34,197,94,0.15); color:#22c55e; font-size:0.7rem; padding:2px 8px;">✓ PAGADO</span></td>
                <td>${f.fecha}</td>
                <td><span class="badge" style="background:var(--accent-blue);font-size:0.7rem;padding:2px 6px;">${f.proveedor}</span></td>
                <td><strong>${f.contratista || '-'}</strong></td>
                <td><span class="badge-plate">${f.placa}</span></td>
                <td>${f.poblacion || '-'}</td>
                <td class="price-cell" style="font-weight:600;">${moneyFormatter.format(f.precio || 0)}</td>
                <td style="text-align:right; color:${ret > 0 ? '#fbbf24' : 'var(--text-muted)'}; font-size:0.85rem;" colspan="1">${ret > 0 ? moneyFormatter.format(ret) : '—'}</td>
                <td style="text-align:right; color:var(--text-muted); font-size:0.8rem; font-style:italic;" colspan="2">Ver fila de placa</td>
                <td style="text-align:right; font-weight:600; color:#86efac; font-size:0.85rem;">${moneyFormatter.format(neto)}</td>
                <td style="color:var(--text-muted); font-size:0.85rem;">${f.fecha_pago || '-'}</td>
                <td style="color:var(--text-muted); font-size:0.85rem;">${f.pagado_por || '-'}</td>
            `;
        } else {
            const netoAuto = (f.precio || 0) - retAuto;
            tr.innerHTML = `
                <td><input type="checkbox" class="chk-pago" data-id="${f.id}" onchange="_recalcNetoFila(this)"></td>
                <td><span class="badge" style="background:rgba(239,68,68,0.15); color:#ef4444; font-size:0.7rem; padding:2px 8px;">⏳ PENDIENTE</span></td>
                <td>${f.fecha}</td>
                <td><span class="badge" style="background:var(--accent-blue);font-size:0.7rem;padding:2px 6px;">${f.proveedor}</span></td>
                <td><strong>${f.contratista || '-'}</strong></td>
                <td><span class="badge-plate">${f.placa}</span></td>
                <td>${f.poblacion || '-'}</td>
                <td class="price-cell" data-precio="${f.precio || 0}" style="font-weight:600;">${moneyFormatter.format(f.precio || 0)}</td>
                <td title="2% automático. Editable.">
                    <input type="text" inputmode="numeric" class="desc-input desc-retencion" data-id="${f.id}"
                        value="${_fmtDesc(retAuto)}" data-raw="${retAuto}"
                        style="${inputDescStyle} border-color:rgba(245,158,11,0.4); color:#fbbf24;"
                        oninput="_onDescInput(this)" onfocus="_descFocus(this)" onblur="_descBlur(this)">
                    <div style="font-size:0.6rem; color:#64748b; text-align:right; margin-top:2px;">2% auto</div>
                </td>
                <td style="text-align:center; color:var(--text-muted); font-size:0.75rem; font-style:italic;" colspan="2">↑ fila placa</td>
                <td class="neto-fila-${f.id}" style="text-align:right; font-weight:700; color:#86efac; font-size:0.85rem;">${moneyFormatter.format(netoAuto)}</td>
                <td style="color:var(--text-muted); font-size:0.85rem;">-</td>
                <td style="color:var(--text-muted); font-size:0.85rem;">-</td>
            `;
        }
        fragment.appendChild(tr);
    });

    tbody.innerHTML = '';
    tbody.appendChild(fragment);

    const hint = document.getElementById('pagos-desc-hint');
    if (hint) hint.style.display = pendientes.length > 0 ? 'flex' : 'none';

    document.getElementById('chk-todos-pagos').checked = false;

    // Construir y renderizar informe consolidado por Placa y Cédula del Contratista
    _construirInformeQuincena(fletes, dqMap, vehiculoMap, desde, hasta, _periodoQ);
}

let ULTIMO_INFORME_QUINCENA = null;

// Clasifica el proveedor de un flete para las columnas DQS ALPINA / FDOS FLEISHMAN / CDOS ZENU
function _clasificarProvInforme(prov) {
    const p = String(prov || '').toUpperCase();
    if (p.includes('FLEISCH') && p.includes('ALPINA')) return 'MIXTO_AF';
    if (p.includes('FLEISCH')) return 'FLEISCHMANN';
    if (p.includes('ALPINA')) return 'ALPINA';
    if (p.includes('ZEN')) return 'ZENU';
    return 'OTRO';
}

function _construirInformeQuincena(fletes, dqMap, vehiculoMap, desde, hasta, periodoQ) {
    const TASA_RETENCION = 0.02;
    const porPlacaMap = {};

    fletes.forEach(f => {
        const placaKey = (f.placa || '').toUpperCase().replace(/[\s-]/g, '');
        const infoVeh = vehiculoMap[placaKey] || {};
        const nombreContratista = (infoVeh.contratista || f.contratista || 'Sin contratista').trim();
        // Usar doc_contratista; si no existe, intentar cedula_conductor como fallback
        const docContratista = (infoVeh.doc_contratista || infoVeh.cedula_conductor || '').trim() || `SIN CÉDULA — ${nombreContratista}`;

        if (!porPlacaMap[placaKey]) {
            const dq = dqMap[f.placa] || dqMap[placaKey] || { seguridad: 0, vales: 0 };
            porPlacaMap[placaKey] = {
                placa: f.placa,
                doc_contratista: docContratista,
                contratista: nombreContratista,
                cantidad: 0,
                alpina: 0,
                fleischmann: 0,
                zenu: 0,
                bruto: 0,
                retencion: 0,
                seguridad: Number(dq.seguridad || 0),
                vales: Number(dq.vales || 0),
                pagados: 0,
                pendientes: 0
            };
        }

        const item = porPlacaMap[placaKey];
        const precio = Number(f.precio || 0);
        const esPagado = f.estado_pago === 'PAGADO';
        const ret = esPagado ? Number(f.desc_retencion || 0) : Math.round(precio * TASA_RETENCION);

        item.cantidad += 1;
        const provCls = _clasificarProvInforme(f.proveedor);
        if (provCls === 'ALPINA') item.alpina += precio;
        else if (provCls === 'FLEISCHMANN') item.fleischmann += precio;
        else if (provCls === 'ZENU') item.zenu += precio;
        else if (provCls === 'MIXTO_AF') { item.alpina += precio / 2; item.fleischmann += precio / 2; }
        item.bruto += precio;
        item.retencion += ret;
        if (esPagado) item.pagados += 1;
        else item.pendientes += 1;
    });

    const porPlaca = Object.values(porPlacaMap).map(p => ({
        ...p,
        neto: p.bruto - p.retencion - p.seguridad - p.vales,
        estado: p.pendientes === 0 ? 'PAGADO' : (p.pagados === 0 ? 'PENDIENTE' : 'MIXTO')
    })).sort((a, b) => a.placa.localeCompare(b.placa));

    // Consolidar por Cédula del Contratista (una cédula puede tener varias placas)
    const porCedulaMap = {};
    porPlaca.forEach(p => {
        const cedKey = p.doc_contratista || 'SIN CÉDULA';
        if (!porCedulaMap[cedKey]) {
            porCedulaMap[cedKey] = {
                doc_contratista: cedKey,
                contratista: p.contratista,
                placas: [],
                cantidad: 0,
                alpina: 0,
                fleischmann: 0,
                zenu: 0,
                bruto: 0,
                retencion: 0,
                seguridad: 0,
                vales: 0,
                neto: 0
            };
        }
        const c = porCedulaMap[cedKey];
        c.placas.push(p.placa);
        c.cantidad += p.cantidad;
        c.alpina += p.alpina;
        c.fleischmann += p.fleischmann;
        c.zenu += p.zenu;
        c.bruto += p.bruto;
        c.retencion += p.retencion;
        c.seguridad += p.seguridad;
        c.vales += p.vales;
        c.neto += p.neto;
    });

    const porCedula = Object.values(porCedulaMap).sort((a, b) => b.neto - a.neto);

    ULTIMO_INFORME_QUINCENA = { porCedula, porPlaca, fletes, vehiculoMap, desde, hasta, periodoQ };

    const lblPeriodo = document.getElementById('informe-quincena-periodo');
    if (lblPeriodo) lblPeriodo.textContent = `Período: ${desde} al ${hasta} (${periodoQ})`;

    const tbodyCed = document.getElementById('tablaInformeCedula');
    if (tbodyCed) {
        if (porCedula.length === 0) {
            tbodyCed.innerHTML = '<tr><td colspan="12" style="text-align:center;color:var(--text-muted);">Sin datos</td></tr>';
        } else {
            let totBruto = 0, totRet = 0, totSeg = 0, totVal = 0, totNeto = 0, totFletes = 0;
            let totAlpina = 0, totFleis = 0, totZenu = 0;
            const rowsHtml = porCedula.map(c => {
                totFletes += c.cantidad;
                totAlpina += c.alpina;
                totFleis += c.fleischmann;
                totZenu += c.zenu;
                totBruto += c.bruto;
                totRet += c.retencion;
                totSeg += c.seguridad;
                totVal += c.vales;
                totNeto += c.neto;
                return `
                    <tr>
                        <td><strong>${c.doc_contratista.startsWith('SIN CÉDULA')
                            ? `<span style="color:#f59e0b;font-size:0.8rem;">⚠ Sin cédula</span>`
                            : c.doc_contratista}</strong></td>
                        <td>${c.contratista}</td>
                        <td><span style="font-size:0.78rem; color:#94a3b8;">${c.placas.join(', ')}</span></td>
                        <td style="text-align:center;">${c.cantidad}</td>
                        <td style="color:#7dd3fc;">${moneyFormatter.format(c.alpina)}</td>
                        <td style="color:#a5b4fc;">${moneyFormatter.format(c.fleischmann)}</td>
                        <td style="color:#fdba74;">${moneyFormatter.format(c.zenu)}</td>
                        <td>${moneyFormatter.format(c.bruto)}</td>
                        <td style="color:#fbbf24;">${moneyFormatter.format(c.retencion)}</td>
                        <td style="color:#c4b5fd;">${moneyFormatter.format(c.seguridad)}</td>
                        <td style="color:#f9a8d4;">${moneyFormatter.format(c.vales)}</td>
                        <td style="font-weight:700; color:${c.neto < 0 ? '#ef4444' : '#86efac'};">${moneyFormatter.format(c.neto)}</td>
                    </tr>
                `;
            }).join('');
            const totalRow = `
                <tr style="background:rgba(56,189,248,0.08); font-weight:700; border-top:2px solid rgba(56,189,248,0.3);">
                    <td colspan="3">TOTAL GENERAL (${porCedula.length} cédula${porCedula.length !== 1 ? 's' : ''})</td>
                    <td style="text-align:center;">${totFletes}</td>
                    <td style="color:#7dd3fc;">${moneyFormatter.format(totAlpina)}</td>
                    <td style="color:#a5b4fc;">${moneyFormatter.format(totFleis)}</td>
                    <td style="color:#fdba74;">${moneyFormatter.format(totZenu)}</td>
                    <td>${moneyFormatter.format(totBruto)}</td>
                    <td style="color:#fbbf24;">${moneyFormatter.format(totRet)}</td>
                    <td style="color:#c4b5fd;">${moneyFormatter.format(totSeg)}</td>
                    <td style="color:#f9a8d4;">${moneyFormatter.format(totVal)}</td>
                    <td style="color:#86efac;">${moneyFormatter.format(totNeto)}</td>
                </tr>
            `;
            tbodyCed.innerHTML = rowsHtml + totalRow;
        }
    }

    const tbodyPlaca = document.getElementById('tablaInformePlacaCedula');
    if (tbodyPlaca) {
        if (porPlaca.length === 0) {
            tbodyPlaca.innerHTML = '<tr><td colspan="13" style="text-align:center;color:var(--text-muted);">Sin datos</td></tr>';
        } else {
            tbodyPlaca.innerHTML = porPlaca.map(p => {
                const badgeColor = p.estado === 'PAGADO'
                    ? 'background:rgba(34,197,94,0.15);color:#22c55e;border:1px solid rgba(34,197,94,0.3);'
                    : (p.estado === 'MIXTO'
                        ? 'background:rgba(245,158,11,0.15);color:#f59e0b;border:1px solid rgba(245,158,11,0.3);'
                        : 'background:rgba(239,68,68,0.15);color:#ef4444;border:1px solid rgba(239,68,68,0.3);');
                return `
                    <tr>
                        <td><span class="badge-plate">${p.placa}</span></td>
                        <td><strong>${p.doc_contratista.startsWith('SIN CÉDULA')
                            ? `<span style="color:#f59e0b;font-size:0.8rem;">⚠ Sin cédula</span>`
                            : p.doc_contratista}</strong></td>
                        <td>${p.contratista}</td>
                        <td style="text-align:center;">${p.cantidad}</td>
                        <td style="color:#7dd3fc;">${moneyFormatter.format(p.alpina)}</td>
                        <td style="color:#a5b4fc;">${moneyFormatter.format(p.fleischmann)}</td>
                        <td style="color:#fdba74;">${moneyFormatter.format(p.zenu)}</td>
                        <td>${moneyFormatter.format(p.bruto)}</td>
                        <td style="color:#fbbf24;">${moneyFormatter.format(p.retencion)}</td>
                        <td style="color:#c4b5fd;">${moneyFormatter.format(p.seguridad)}</td>
                        <td style="color:#f9a8d4;">${moneyFormatter.format(p.vales)}</td>
                        <td style="font-weight:700; color:${p.neto < 0 ? '#ef4444' : '#86efac'};">${moneyFormatter.format(p.neto)}</td>
                        <td><span style="padding:2px 8px;border-radius:12px;font-size:0.72rem;font-weight:700;${badgeColor}">${p.estado}</span></td>
                    </tr>
                `;
            }).join('');
        }
    }
}

function toggleInformeQuincena() {
    const panel = document.getElementById('pagos-informe-quincena');
    if (!panel) return;
    const visible = panel.style.display !== 'none';
    panel.style.display = visible ? 'none' : 'block';
}

function exportarInformeQuincenaExcel() {
    if (!ULTIMO_INFORME_QUINCENA || ULTIMO_INFORME_QUINCENA.porPlaca.length === 0) {
        return Swal.fire({ icon: 'info', title: 'Sin datos', text: 'Primero consulta una quincena con fletes.', background: '#1e293b', color: '#fff' });
    }
    if (typeof XLSX === 'undefined') {
        return Swal.fire({ icon: 'error', title: 'Error', text: 'Librería Excel no disponible.', background: '#1e293b', color: '#fff' });
    }

    const { porCedula, porPlaca, fletes, vehiculoMap = {}, desde, hasta, periodoQ } = ULTIMO_INFORME_QUINCENA;
    const empresa = (typeof CURRENT_RAZON_SOCIAL !== 'undefined' && CURRENT_RAZON_SOCIAL) ? CURRENT_RAZON_SOCIAL : 'FletesApp';
    const generado = new Date().toLocaleString('es-CO');
    const fmtMoneda = '$ #,##0';

    const aplicarFormato = (ws, colWidths, moneyCols, startRowIdx) => {
        ws['!cols'] = colWidths.map(w => ({ wch: w }));
        const range = XLSX.utils.decode_range(ws['!ref']);
        for (let R = startRowIdx; R <= range.e.r; R++) {
            moneyCols.forEach(C => {
                const ref = XLSX.utils.encode_cell({ r: R, c: C });
                if (ws[ref] && typeof ws[ref].v === 'number') {
                    ws[ref].z = fmtMoneda;
                }
            });
        }
    };

    // Bloque de firmas al final de cada hoja (Proyectó / Revisó / Contabilizó)
    const agregarBloqueFirmas = (aoa, posiciones) => {
        const numCols = aoa[3].length;
        const filaVacia = () => new Array(numCols).fill('');
        const filaCon = (textos) => {
            const fila = new Array(numCols).fill('');
            posiciones.forEach((col, i) => { fila[col] = textos[i]; });
            return fila;
        };
        aoa.push(filaVacia());                                     // separación
        aoa.push(filaVacia());                                     // espacio para firmar
        aoa.push(filaCon(['________________________', '________________________', '________________________']));
        aoa.push(filaCon(['PROYECTÓ', 'REVISÓ', 'CONTABILIZÓ']));
        aoa.push(filaCon(['Logística', 'Gestión Humana', 'Contabilidad']));
    };

    // ── HOJA 1: PAGO CONSOLIDADO POR CÉDULA DEL CONTRATISTA ──
    const aoaCedula = [
        [`INFORME DE PAGOS QUINCENAL — CONSOLIDADO POR CÉDULA (${empresa})`],
        [`Período: ${desde} al ${hasta} (${periodoQ || 'Quincena'})   |   Generado: ${generado}`],
        [],
        ['Cédula / NIT', 'Contratista / Dueño', 'Placas Asociadas', 'Cant. Fletes', 'DQS ALPINA', 'FDOS FLEISHMAN', 'CDOS ZENU', 'Total Bruto', 'Retención (2%)', 'Seguridad', 'Vales', 'Total Neto a Pagar']
    ];

    let cFletes = 0, cBruto = 0, cRet = 0, cSeg = 0, cVal = 0, cNeto = 0, cAlpina = 0, cFleis = 0, cZenu = 0;
    porCedula.forEach(c => {
        cFletes += c.cantidad;
        cAlpina += c.alpina;
        cFleis  += c.fleischmann;
        cZenu   += c.zenu;
        cBruto  += c.bruto;
        cRet    += c.retencion;
        cSeg    += c.seguridad;
        cVal    += c.vales;
        cNeto   += c.neto;
        const docCed = c.doc_contratista.startsWith('SIN CÉDULA') ? 'SIN CÉDULA' : c.doc_contratista;
        aoaCedula.push([
            docCed,
            c.contratista,
            c.placas.join(', '),
            c.cantidad,
            c.alpina,
            c.fleischmann,
            c.zenu,
            c.bruto,
            c.retencion,
            c.seguridad,
            c.vales,
            c.neto
        ]);
    });
    aoaCedula.push([
        `TOTAL GENERAL (${porCedula.length} cédulas)`, '', '',
        cFletes, cAlpina, cFleis, cZenu, cBruto, cRet, cSeg, cVal, cNeto
    ]);
    agregarBloqueFirmas(aoaCedula, [1, 5, 9]);

    const ws1 = XLSX.utils.aoa_to_sheet(aoaCedula);
    ws1['!merges'] = [
        { s: { r: 0, c: 0 }, e: { r: 0, c: 11 } },
        { s: { r: 1, c: 0 }, e: { r: 1, c: 11 } }
    ];
    aplicarFormato(ws1, [18, 32, 26, 13, 16, 16, 16, 18, 16, 16, 16, 20], [4, 5, 6, 7, 8, 9, 10, 11], 4);

    // ── HOJA 2: PAGO POR PLACA Y CÉDULA DEL CONTRATISTA ──
    const aoaPlaca = [
        [`INFORME DE PAGOS QUINCENAL — DETALLE POR PLACA Y CÉDULA (${empresa})`],
        [`Período: ${desde} al ${hasta} (${periodoQ || 'Quincena'})   |   Generado: ${generado}`],
        [],
        ['Placa', 'Cédula Contratista', 'Contratista / Dueño', 'Cant. Fletes', 'DQS ALPINA', 'FDOS FLEISHMAN', 'CDOS ZENU', 'Total Bruto', 'Retención (2%)', 'Seguridad', 'Vales', 'Neto a Pagar', 'Estado']
    ];

    let pFletes = 0, pBruto = 0, pRet = 0, pSeg = 0, pVal = 0, pNeto = 0, pAlpina = 0, pFleis = 0, pZenu = 0;
    porPlaca.forEach(p => {
        pFletes += p.cantidad;
        pAlpina += p.alpina;
        pFleis  += p.fleischmann;
        pZenu   += p.zenu;
        pBruto  += p.bruto;
        pRet    += p.retencion;
        pSeg    += p.seguridad;
        pVal    += p.vales;
        pNeto   += p.neto;
        const docPlaca = p.doc_contratista.startsWith('SIN CÉDULA') ? 'SIN CÉDULA' : p.doc_contratista;
        aoaPlaca.push([
            p.placa,
            docPlaca,
            p.contratista,
            p.cantidad,
            p.alpina,
            p.fleischmann,
            p.zenu,
            p.bruto,
            p.retencion,
            p.seguridad,
            p.vales,
            p.neto,
            p.estado
        ]);
    });
    aoaPlaca.push([
        `TOTAL GENERAL (${porPlaca.length} placas)`, '', '',
        pFletes, pAlpina, pFleis, pZenu, pBruto, pRet, pSeg, pVal, pNeto, ''
    ]);
    agregarBloqueFirmas(aoaPlaca, [1, 5, 9]);

    const ws2 = XLSX.utils.aoa_to_sheet(aoaPlaca);
    ws2['!merges'] = [
        { s: { r: 0, c: 0 }, e: { r: 0, c: 12 } },
        { s: { r: 1, c: 0 }, e: { r: 1, c: 12 } }
    ];
    aplicarFormato(ws2, [12, 20, 32, 13, 16, 16, 16, 18, 16, 16, 16, 20, 14], [4, 5, 6, 7, 8, 9, 10, 11], 4);

    // ── HOJA 3: DETALLE FLETE A FLETE ──
    const aoaFletes = [
        [`DETALLE DE FLETES DE LA QUINCENA (${empresa})`],
        [`Período: ${desde} al ${hasta} (${periodoQ || 'Quincena'})   |   Total fletes: ${fletes.length}`],
        [],
        ['Fecha', 'Placa', 'Cédula Contratista', 'Contratista / Dueño', 'Conductor', 'Proveedor', 'Población', 'Valor Flete', 'Retención (2%)', 'Estado Pago', 'Fecha Pago', 'Pagado Por']
    ];

    let fBruto = 0, fRet = 0;
    fletes.forEach(f => {
        const key = (f.placa || '').toUpperCase().replace(/[\s-]/g, '');
        const infoV = vehiculoMap[key] || {};
        const precio = Number(f.precio || 0);
        const esPagado = f.estado_pago === 'PAGADO';
        const ret = esPagado ? Number(f.desc_retencion || 0) : Math.round(precio * 0.02);
        fBruto += precio;
        fRet   += ret;
        // Usar doc_contratista; fallback a cedula_conductor si está vacío
        const cedulaInforme = (infoV.doc_contratista || infoV.cedula_conductor || '').trim() || 'SIN CÉDULA';
        const conductorInforme = (infoV.conductor || f.contratista || '').trim();

        aoaFletes.push([
            f.fecha || '',
            f.placa || '',
            cedulaInforme,
            (infoV.contratista || f.contratista || '').trim(),
            conductorInforme,
            f.proveedor || '',
            f.poblacion || '',
            precio,
            ret,
            f.estado_pago || 'PENDIENTE',
            f.fecha_pago || '',
            f.pagado_por || ''
        ]);
    });
    aoaFletes.push([
        `TOTAL (${fletes.length} fletes)`, '', '', '', '', '', '',
        fBruto, fRet, '', '', ''
    ]);
    agregarBloqueFirmas(aoaFletes, [1, 5, 9]);

    const ws3 = XLSX.utils.aoa_to_sheet(aoaFletes);
    ws3['!merges'] = [
        { s: { r: 0, c: 0 }, e: { r: 0, c: 11 } },
        { s: { r: 1, c: 0 }, e: { r: 1, c: 11 } }
    ];
    aplicarFormato(ws3, [12, 11, 20, 28, 26, 15, 22, 16, 16, 14, 13, 18], [7, 8], 4);

    const wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws1, 'Pago por Cedula');
    XLSX.utils.book_append_sheet(wb, ws2, 'Pago por Placa y Cedula');
    XLSX.utils.book_append_sheet(wb, ws3, 'Detalle Fletes');

    XLSX.writeFile(wb, `Informe_Pagos_Quincena_${periodoQ || desde}_${hasta}.xlsx`);
}

// Calcular periodo quincena a partir de una fecha 'YYYY-MM-DD'
function _calcPeriodoQuincena(fecha) {
    if (!fecha) return '';
    const [yyyy, mm, dd] = fecha.split('-');
    const q = parseInt(dd) <= 15 ? 'Q1' : 'Q2';
    return `${yyyy}-${mm}-${q}`;
}

// Cuando cambia un input global de placa (seguridad/vales)
function _onDescGlobal(input) {
    const raw = String(input.value).replace(/[^0-9]/g, '');
    input.dataset.raw = raw || '0';
    input.value = raw;
    // No recalcula por fila — son globales
}

function toggleTodosCheckboxPagos(masterChk) {
    document.querySelectorAll('.chk-pago:not(:disabled)').forEach(chk => {
        chk.checked = masterChk.checked;
    });
}

function seleccionarTodosPagos() {
    const chks = document.querySelectorAll('.chk-pago:not(:disabled)');
    const todosSeleccionados = [...chks].every(c => c.checked);
    chks.forEach(c => c.checked = !todosSeleccionados);
    const master = document.getElementById('chk-todos-pagos');
    if (master) master.checked = !todosSeleccionados;
}

// Toggle rápido de pago desde el listado de fletes (admin)
async function togglePagoFlete(id, estadoActual) {
    const nuevoEstado = estadoActual === 'PAGADO' ? 'PENDIENTE' : 'PAGADO';
    const session = CURRENT_SESSION;
    const userName = session?.profile?.nombre || session?.user?.user_metadata?.nombre || 'Admin';
    const fechaHoy = new Date().toISOString().split('T')[0];

    const { error } = await SupabaseClient.supabase
        .from('fletes')
        .update({
            estado_pago: nuevoEstado,
            fecha_pago:  nuevoEstado === 'PAGADO' ? fechaHoy : null,
            pagado_por:  nuevoEstado === 'PAGADO' ? userName : null
        })
        .eq('id', id);

    if (error) {
        Swal.fire({ icon: 'error', title: 'Error', text: error.message, background: '#1e293b', color: '#fff' });
        return;
    }
    // Actualizar flete en cache y re-renderizar
    const idx = CACHED_FLETES.findIndex(f => f.id === id);
    if (idx !== -1) {
        CACHED_FLETES[idx].estado_pago = nuevoEstado;
        CACHED_FLETES[idx].fecha_pago  = nuevoEstado === 'PAGADO' ? fechaHoy : null;
        CACHED_FLETES[idx].pagado_por  = nuevoEstado === 'PAGADO' ? userName : null;
        renderTable(CACHED_FLETES);
    }
}

// ── Helpers para inputs de descuento formateados (COP con puntos de miles) ──

// Formatea un número como COP sin símbolo: 8900 → "8.900"
function _fmtDesc(v) {
    const n = parseFloat(v) || 0;
    if (n === 0) return '';
    return new Intl.NumberFormat('es-CO', { minimumFractionDigits: 0, maximumFractionDigits: 0 }).format(n);
}

// Parsea "8.900" o "8900" → 8900
function _parseDesc(v) {
    return parseFloat(String(v).replace(/\./g, '').replace(',', '.')) || 0;
}

// Al escribir: actualiza data-raw y recalcula neto
function _onDescInput(input) {
    // Permitir solo dígitos mientras escribe
    const raw = String(input.value).replace(/[^0-9]/g, '');
    input.dataset.raw = raw || '0';
    // Mostrar número sin formato mientras edita (para no romper la escritura)
    input.value = raw;
    _recalcNetoFila(input);
}

// Al entrar al campo: mostrar número sin puntos para editar fácilmente
function _descFocus(input) {
    const raw = input.dataset.raw || '0';
    input.value = raw === '0' ? '' : raw;
    input.select();
}

// Al salir del campo: formatear con puntos de miles
function _descBlur(input) {
    const raw = parseFloat(input.dataset.raw || '0') || 0;
    input.value = _fmtDesc(raw);
}

// Recalcular el neto de una fila cuando cambia un input de descuento
function _recalcNetoFila(input) {
    const id  = input.dataset.id || input.closest('tr')?.dataset?.id;
    const row = document.querySelector(`tr[data-id="${id}"]`);
    if (!row) return;

    // Leer precio desde data-precio (evita problemas con formato de moneda)
    const precio = parseFloat(row.querySelector('.price-cell')?.dataset?.precio || '0') || 0;
    const ret = parseFloat(row.querySelector('.desc-retencion')?.dataset?.raw || '0') || 0;
    const seg = parseFloat(row.querySelector('.desc-seguridad')?.dataset?.raw || '0') || 0;
    const val = parseFloat(row.querySelector('.desc-vales')?.dataset?.raw     || '0') || 0;
    const neto = precio - ret - seg - val;

    const netoCell = row.querySelector(`.neto-fila-${id}`);
    if (netoCell) {
        netoCell.textContent = moneyFormatter.format(neto);
        netoCell.style.color = neto < 0 ? '#ef4444' : '#86efac';
    }
}

async function marcarFletesPagados() {
    const seleccionados = [...document.querySelectorAll('.chk-pago:checked')].map(c => c.dataset.id);
    if (seleccionados.length === 0) {
        return Swal.fire({ icon: 'warning', title: 'Sin selección', text: 'Selecciona al menos un flete para marcar como pagado.', background: '#1e293b', color: '#fff' });
    }

    // ── Recoger retención por flete ──────────────────────────────────
    const retenciones = {};
    seleccionados.forEach(id => {
        const row = document.querySelector(`tr[data-id="${id}"]`);
        retenciones[id] = {
            desc_retencion: parseFloat(row?.querySelector('.desc-retencion')?.dataset?.raw || '0') || 0,
            placa: row?.dataset?.placa || '',
        };
    });

    // ── Recoger seguridad y vales globales por placa ─────────────────
    const placasAfectadas = [...new Set(Object.values(retenciones).map(r => r.placa).filter(Boolean))];
    const descGlobal = {}; // placa → { seguridad, vales }
    placasAfectadas.forEach(placa => {
        const inputSeg = document.querySelector(`.desc-seg-global[data-placa="${placa}"]`);
        const inputVal = document.querySelector(`.desc-val-global[data-placa="${placa}"]`);
        descGlobal[placa] = {
            seguridad: parseFloat(inputSeg?.dataset?.raw || '0') || 0,
            vales:     parseFloat(inputVal?.dataset?.raw || '0') || 0,
        };
    });

    // ── Resumen para el Swal ─────────────────────────────────────────
    const totalRet = Object.values(retenciones).reduce((s, r) => s + r.desc_retencion, 0);
    const totalSeg = Object.values(descGlobal).reduce((s, d) => s + d.seguridad, 0);
    const totalVal = Object.values(descGlobal).reduce((s, d) => s + d.vales, 0);
    const totalDesc = totalRet + totalSeg + totalVal;

    const resumenHtml = `
        <div style="margin-top:12px; font-size:0.84rem; text-align:left; line-height:2;">
            <div>Fletes a marcar: <strong>${seleccionados.length}</strong></div>
            <div style="color:#fbbf24;">Retención (2%): <strong>${moneyFormatter.format(totalRet)}</strong></div>
            ${totalSeg > 0 ? `<div style="color:#c4b5fd;">Seguridad: <strong>${moneyFormatter.format(totalSeg)}</strong></div>` : ''}
            ${totalVal > 0 ? `<div style="color:#f9a8d4;">Vales: <strong>${moneyFormatter.format(totalVal)}</strong></div>` : ''}
            <div style="color:#fca5a5; border-top:1px solid rgba(255,255,255,0.1); padding-top:4px; margin-top:4px;">
                Total descuentos: <strong>${moneyFormatter.format(totalDesc)}</strong>
            </div>
        </div>`;

    const { isConfirmed } = await Swal.fire({
        title: `¿Marcar ${seleccionados.length} flete(s) como pagados?`,
        html: `Esta acción registrará la fecha y usuario de pago.${resumenHtml}`,
        icon: 'question',
        showCancelButton: true,
        confirmButtonText: 'Sí, marcar pagados',
        cancelButtonText: 'Cancelar',
        confirmButtonColor: '#22c55e',
        background: '#1e293b',
        color: '#fff'
    });

    if (!isConfirmed) return;

    Swal.fire({ title: 'Procesando...', allowOutsideClick: false, background: '#1e293b', color: '#fff', didOpen: () => Swal.showLoading() });

    const session  = CURRENT_SESSION;
    const userName = session?.profile?.nombre || session?.user?.user_metadata?.nombre || 'Contabilidad';
    const fechaHoy = new Date().toISOString().split('T')[0];

    // ── 1. Actualizar cada flete: estado + retención ─────────────────
    const promesasFletes = seleccionados.map(id =>
        SupabaseClient.supabase
            .from('fletes')
            .update({
                estado_pago:    'PAGADO',
                fecha_pago:     fechaHoy,
                pagado_por:     userName,
                desc_retencion: retenciones[id].desc_retencion,
                // Limpiar seg/vales del flete (ahora viven en descuentos_quincena)
                desc_seguridad: 0,
                desc_vales:     0,
            })
            .eq('id', id)
    );

    // ── 2. Guardar seguridad+vales globales por placa (UPSERT) ───────
    const periodoQ = _calcPeriodoQuincena(fechaHoy);
    const promesasDQ = placasAfectadas
        .filter(placa => descGlobal[placa].seguridad > 0 || descGlobal[placa].vales > 0)
        .map(placa =>
            SupabaseClient.supabase
                .from('descuentos_quincena')
                .upsert({
                    placa,
                    periodo:        periodoQ,
                    seguridad:      descGlobal[placa].seguridad,
                    vales:          descGlobal[placa].vales,
                    registrado_por: userName,
                }, { onConflict: 'placa,periodo' })
        );

    const todos = await Promise.all([...promesasFletes, ...promesasDQ]);
    const errores = todos.filter(r => r.error);

    if (errores.length > 0) {
        console.error('Errores al guardar:', errores);
        return Swal.fire({ icon: 'error', title: 'Error parcial', text: `${errores.length} operación(es) fallaron. Revisa la consola.`, background: '#1e293b', color: '#fff' });
    }

    Swal.fire({
        icon: 'success',
        title: `¡${seleccionados.length} flete(s) marcados como pagados!`,
        timer: 2500,
        showConfirmButton: false,
        background: '#1e293b',
        color: '#fff'
    });

    await cargarModuloPagos();
}

// ==========================================================
// 📊 GRÁFICOS (COLORFUL)
// ==========================================================
let myChart = null;
let myChart2 = null;

async function generarGraficos(providedStats = null) {
    const { session } = await SupabaseClient.auth.getSession();
    // Permitir a todos ver gráficos si están en la pestaña

    const ctx = document.getElementById("chartZonas");
    const ctx2 = document.getElementById("chartRegistros");
    if (!ctx) return;

    // OPTIMIZACIÓN: Si ya tenemos los datos (vía KPI RPC), usarlos directamente
    // De lo contrario, cargarlos (fallback)
    const stats = providedStats || await SupabaseClient.fletes.getEstadisticas();

    // Mapear campos si vienen del RPC (que usa 'zonas' para los valores)
    const valoresZonas = providedStats ? stats.zonas : stats.valoresZonas;
    const zonasCount = providedStats ? {} : stats.zonas; // El RPC no trae conteo por ahora, no se usa en el donut
    const ingresosPorDia = stats.ingresosPorDia || {};

    if (Object.keys(valoresZonas || {}).length === 0) {
        if (myChart) myChart.destroy();
        if (myChart2) myChart2.destroy();

        // Limpiar canvas manualmente por si acaso
        [ctx, ctx2].forEach(c => {
            if (!c) return;
            const context = c.getContext('2d');
            context.clearRect(0, 0, c.width, c.height);
        });

        // Si no hay datos, forzar el gráfico de barras a mostrar al menos el día de hoy con valor 0.
        const todayKey = new Date().toISOString().split('T')[0];
        const dayNames = ['Dom', 'Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb'];
        const todayObj = new Date();
        const labelToday = `${todayObj.getDate().toString().padStart(2, '0')}/${(todayObj.getMonth() + 1).toString().padStart(2, '0')}`;

        // Para el gráfico de Dona (Zonas), simplemente mostrar mensaje
        const ctx1 = ctx.getContext('2d');
        ctx1.clearRect(0, 0, ctx.width, ctx.height);
        ctx1.fillStyle = '#94a3b8';
        ctx1.textAlign = 'center';
        ctx1.fillText('No hay datos por zona', ctx.width / 2, ctx.height / 2);

        // Para el gráfico de Barras (Registros), mostrar hoy en 0
        if (ctx2) {
            renderBarChart(ctx2, [labelToday], [0], [{
                date: `${todayObj.getDate()}/${todayObj.getMonth() + 1}/${todayObj.getFullYear()}`,
                dayName: dayNames[todayObj.getDay()],
                key: todayKey
            }]);
        }
        return;
    }

    if (myChart) myChart.destroy();
    if (myChart2) myChart2.destroy();

    // --- Chart 1: Fletes por Zona (PREMIUM DOUGHNUT) ---
    const ctx1 = ctx.getContext("2d");
    if (ctx1) {
        const allZones = valoresZonas || {};
        const sortedZones = Object.entries(allZones).sort(([, a], [, b]) => b - a);

        let finalLabels = [];
        let finalData = [];
        const TOP_LIMIT = 20;

        if (sortedZones.length > TOP_LIMIT) {
            const topZones = sortedZones.slice(0, TOP_LIMIT);
            finalLabels = topZones.map(item => item[0]);
            finalData = topZones.map(item => item[1]);

            const remainingValue = sortedZones.slice(TOP_LIMIT).reduce((sum, item) => sum + item[1], 0);
            finalLabels.push("OTROS");
            finalData.push(remainingValue);
        } else {
            finalLabels = sortedZones.map(item => item[0]);
            finalData = sortedZones.map(item => item[1]);
        }

        const totalValue = finalData.reduce((a, b) => a + b, 0);

        // Paleta Vibrante & Pro Extendida (21 colores)
        const premiumColors = [
            '#3b82f6', '#10b981', '#f59e0b', '#ef4444',
            '#8b5cf6', '#06b6d4', '#ec4899', '#6366f1',
            '#14b8a6', '#f97316', '#84cc16', '#a855f7',
            '#22c55e', '#eab308', '#f43f5e', '#38bdf8',
            '#d946ef', '#4f46e5', '#fbbf24', '#00d2ff',
            'rgba(148, 163, 184, 0.4)' // Color para "OTROS"
        ];

        myChart = new Chart(ctx1, {
            type: 'doughnut',
            data: {
                labels: finalLabels,
                datasets: [{
                    data: finalData,
                    backgroundColor: premiumColors,
                    borderWidth: 0,
                    hoverOffset: 15,
                    borderRadius: 8,
                    spacing: 4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '80%',
                plugins: {
                    legend: { display: false },
                    tooltip: {
                        backgroundColor: 'rgba(15, 23, 42, 0.95)',
                        padding: 12,
                        titleFont: { size: 13, weight: 'bold' },
                        bodyFont: { size: 12 },
                        cornerRadius: 8,
                        callbacks: {
                            label: function (context) {
                                const val = context.raw;
                                const percent = ((val / totalValue) * 100).toFixed(1);
                                return ` ${moneyFormatter.format(val)} (${percent}%)`;
                            }
                        }
                    }
                }
            },
            plugins: [{
                id: 'centerText',
                beforeDraw: function (chart) {
                    const { width, height, ctx } = chart;
                    ctx.restore();

                    // Cantidad de zonas únicas en el gráfico
                    const zonesCount = finalLabels.length;
                    const countStr = zonesCount === 1 ? "1 ZONA" : `${zonesCount} ZONAS`;

                    // Texto Principal (Cantidad)
                    ctx.font = "bold 1.4rem Inter, sans-serif";
                    ctx.textBaseline = "middle";
                    ctx.fillStyle = "#fff";
                    const textX = Math.round((width - ctx.measureText(countStr).width) / 2);
                    ctx.fillText(countStr, textX, height / 2 - 8);

                    // Subtexto (Etiqueta)
                    ctx.font = "600 0.7rem Inter, sans-serif";
                    ctx.fillStyle = "#94a3b8";
                    const subText = "DISTRIBUCIÓN";
                    const subX = Math.round((width - ctx.measureText(subText).width) / 2);
                    ctx.fillText(subText, subX, height / 2 + 15);

                    ctx.save();
                }
            }]
        });
    }

    if (!ctx2) return;

    // --- Chart 2: Registros por Día (Optimized) ---
    // Usamos ingresosPorDia que ya viene pre-calculado del backend

    // Encontrar la fecha más antigua en los datos para empezar el gráfico
    const fechasConDatos = Object.keys(ingresosPorDia).sort();
    let minDate = new Date();

    if (fechasConDatos.length > 0) {
        const primeraFecha = new Date(fechasConDatos[0] + 'T00:00:00');
        if (primeraFecha < minDate) {
            minDate = primeraFecha;
        }
    }

    const labelsAll = [];
    const fullLabelsAll = [];
    const dayNames = ['Dom', 'Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb'];

    const today = new Date();
    today.setHours(0, 0, 0, 0);

    let start = new Date(minDate);
    start.setHours(0, 0, 0, 0);



    let tempDate = new Date(start);
    while (tempDate <= today) {
        const day = tempDate.getDate().toString().padStart(2, '0');
        const month = (tempDate.getMonth() + 1).toString().padStart(2, '0');
        const year = tempDate.getFullYear();
        const isoKey = tempDate.toISOString().split('T')[0];

        labelsAll.push(`${day}/${month}`);
        fullLabelsAll.push({
            date: `${day}/${month}/${year}`,
            dayName: dayNames[tempDate.getDay()],
            key: isoKey
        });

        tempDate.setDate(tempDate.getDate() + 1);
    }

    // Usar el diccionario optimizado ingresosPorDia en lugar de registrosPorDia manual
    const dataVals = fullLabelsAll.map(l => ingresosPorDia[l.key] || 0);

    renderBarChart(ctx2, labelsAll, dataVals, fullLabelsAll);
}

// Stat update removed
function renderBarChart(canvas, labels, data, fullInfo) {
    const theme = document.documentElement.getAttribute("data-theme") || "dark";
    const darkNeonPalette = ['#FF3D71', '#3366FF', '#00D68F', '#FFAA00', '#FF8918', '#8F00FF', '#00E096'];
    const lightHarmonyPalette = ['#3b82f6', '#f59e0b', '#60a5fa', '#fbbf24', '#2563eb', '#f97316', '#34d399'];
    const activePalette = theme === 'light' ? lightHarmonyPalette : darkNeonPalette;
    const textColor = theme === 'light' ? '#64748b' : '#94a3b8';
    const gridColor = theme === 'light' ? 'rgba(0, 0, 0, 0.05)' : 'rgba(148, 163, 184, 0.05)';

    if (myChart2) myChart2.destroy();

    const ctx = canvas.getContext('2d');
    const backgroundColors = labels.map((_, i) => {
        const color = activePalette[i % activePalette.length];
        const g = ctx.createLinearGradient(0, 0, 0, 300);
        g.addColorStop(0, color);
        g.addColorStop(1, color + (theme === 'light' ? '99' : '66'));
        return g;
    });
    const borderColors = labels.map((_, i) => activePalette[i % activePalette.length]);

    myChart2 = new Chart(canvas, {
        type: 'bar',
        data: {
            labels: labels,
            datasets: [{
                label: 'Fletes Registrados',
                data: data,
                backgroundColor: backgroundColors,
                borderColor: borderColors,
                borderWidth: 1,
                borderRadius: 8,
                borderSkipped: false,
                hoverBorderColor: theme === 'light' ? '#334155' : '#fff',
                hoverBorderWidth: 3,
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            layout: { padding: { top: 30 } },
            plugins: {
                legend: { display: false },
                tooltip: {
                    backgroundColor: theme === 'light' ? 'rgba(255, 255, 255, 0.95)' : 'rgba(15, 23, 42, 0.95)',
                    titleColor: theme === 'light' ? '#0f172a' : '#fff',
                    titleFont: { family: 'Inter', size: 14, weight: 'bold' },
                    bodyColor: theme === 'light' ? '#0f172a' : '#fff',
                    bodyFont: { family: 'Inter', size: 13 },
                    padding: 15,
                    borderColor: theme === 'light' ? 'rgba(0,0,0,0.1)' : 'rgba(255, 255, 255, 0.1)',
                    borderWidth: 1,
                    cornerRadius: 12,
                    displayColors: true,
                    boxPadding: 6,
                    callbacks: {
                        title: function (context) {
                            const idx = context[0].dataIndex;
                            const info = fullInfo[idx];
                            return `${info.dayName}, ${info.date}`;
                        },
                        label: function (context) {
                            return ' 📝 Total: ' + moneyFormatter.format(context.raw);
                        }
                    }
                }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    title: { display: false },
                    ticks: {
                        color: textColor,
                        font: { family: 'Inter', size: 11, weight: '600' },
                        callback: function (value) {
                            return value.toLocaleString();
                        }
                    },
                    grid: { color: gridColor, drawBorder: false }
                },
                x: {
                    ticks: {
                        color: textColor,
                        font: { family: 'Inter', size: 10, weight: '600' },
                        maxRotation: labels.length > 7 ? 45 : 0
                    },
                    grid: { display: false }
                }
            }
        }
    });
}

/**
 * Función global para limpiar base de datos (USO DEL ADMIN)
 */
window.limpiarBaseDeDatosProduction = async function () {
    const { isConfirmed } = await Swal.fire({
        title: '¿Limpiar Fletes para Producción?',
        text: 'Esta acción borrará TODOS los fletes registrados hasta ahora. Asegúrese de haber descargado los respaldos necesarios.',
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#ef4444',
        cancelButtonColor: '#64748b',
        confirmButtonText: 'Sí, borrar todo',
        cancelButtonText: 'Cancelar',
        background: '#1e293b',
        color: '#fff'
    });

    if (isConfirmed) {
        Swal.fire({
            title: 'Limpiando...',
            allowOutsideClick: false,
            didOpen: () => Swal.showLoading(),
            background: '#1e293b',
            color: '#fff'
        });

        const result = await SupabaseClient.fletes.deleteAll();

        if (result.success) {
            await listarFletes(true);
            await actualizarKPI();
            await generarGraficos();

            Swal.fire({
                icon: 'success',
                title: 'Base de Datos Limpia',
                text: `Se eliminaron ${result.count} fletes correctamente. El sistema está listo para producción.`,
                background: '#1e293b',
                color: '#fff'
            });
        } else {
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: 'No se pudo limpiar la base de datos: ' + result.error,
                background: '#1e293b',
                color: '#fff'
            });
        }
    }
}



// ==========================================================
// 🚀 INIT - DOM LOADED
// ==========================================================
document.addEventListener("DOMContentLoaded", async () => {
    // Solo ejecutar la lógica del dashboard si estamos en dashboard.html
    // programacion.html y carga-planillas.html tienen su propio init
    const isDashboard = !!document.getElementById('inicio') || !!document.querySelector('.sidebar');
    if (!isDashboard) {
        console.log("🚀 FletesApp cargado en modo standalone (no dashboard)");
        setupTheme();
        return;
    }

    try {
        console.log("🚀 FletesApp Inicializando con Supabase...");

        setupTheme(); // Init Theme
        await checkAuth();  // Init Auth & Role UI (Async)

        // Obtener el rol del usuario actual
        const session = CURRENT_SESSION;
        const role = (session?.profile?.rol || session?.user?.user_metadata?.rol || 'operario').toLowerCase();

        // OPTIMIZACIÓN: Cargar solo datos necesarios según el rol
        if (role === 'admin') {
            // Administradores cargan TODO: vehículos, fletes, KPIs y badge de aprobaciones
            Promise.all([
                listarVehiculos(),
                listarFletes(),
                actualizarKPI()
            ]).then(() => {
                // Cargar badge de aprobaciones pendientes (carga inicial)
                setTimeout(async () => {
                    if (typeof SupabaseClient !== 'undefined' && SupabaseClient.programaciones) {
                        const count = await SupabaseClient.programaciones.countPendientes();
                        const badge = document.getElementById('badge-aprobaciones');
                        if (badge) {
                            badge.textContent   = count > 0 ? count : '';
                            badge.style.display = count > 0 ? 'inline-flex' : 'none';
                        }
                    }
                }, 800);

                // Realtime: actualizar badge sin recargar cuando llega/cambia una programación
                if (typeof SupabaseClient !== 'undefined') {
                    SupabaseClient.supabase
                        .channel('dashboard-badge-aprobaciones')
                        .on('postgres_changes',
                            { event: '*', schema: 'public', table: 'programaciones' },
                            async () => {
                                if (!SupabaseClient.programaciones) return;
                                const count = await SupabaseClient.programaciones.countPendientes();
                                const badge = document.getElementById('badge-aprobaciones');
                                if (badge) {
                                    badge.textContent   = count > 0 ? count : '';
                                    badge.style.display = count > 0 ? 'inline-flex' : 'none';
                                }
                                // También actualizar el KPI dentro del tab de aprobaciones si está visible
                                const kpiEl = document.getElementById('apr-kpi-pendiente');
                                if (kpiEl && typeof cargarAprobaciones === 'function') {
                                    cargarAprobaciones();
                                }
                            }
                        )
                        .subscribe();
                }
            }).catch(err => {
                console.error("❌ Error cargando datos:", err);
                Swal.fire({
                    icon: 'error',
                    title: 'Error de Datos',
                    text: 'No se pudieron cargar algunos datos del dashboard.',
                    background: '#1e293b',
                    color: '#fff'
                });
            });
        } else if (role === 'operario') {
            // Operarios SOLO cargan fletes y KPIs (NO vehículos - más rápido)
            Promise.all([
                listarFletes(),
                actualizarKPI()
            ]).catch(err => {
                console.error("❌ Error cargando datos:", err);
                Swal.fire({
                    icon: 'error',
                    title: 'Error de Datos',
                    text: 'No se pudieron cargar datos del dashboard.',
                    background: '#1e293b',
                    color: '#fff'
                });
            });
            console.log("✅ Usuario 'operario' - Carga optimizada (sin vehículos)");
        } else if (['cargador','cargador_alpina','cargador_fleischmann','cajera_plan'].includes(role)) {
            // cargadores: fueron redirigidos arriba. cajera_plan: carga kanban
            if (role === 'cajera_plan') {
                console.log('✅ Usuario cajera_plan - Cargando cuadre de caja');
                setTimeout(() => {
                    if (typeof inicializarModuloEstado === 'function') inicializarModuloEstado();
                    if (typeof inicializarCuadreCaja   === 'function') inicializarCuadreCaja();
                }, 400);
            }
        } else if (role === 'programador') {
            // Programador carga fletes + KPIs
            Promise.all([listarFletes(), actualizarKPI()]).catch(console.error);        } else {
            console.log("✅ Usuario 'caja' - Interfaz limpia sin datos innecesarios");
        }

        // 1. Navigation
        const tabs = document.querySelectorAll(".nav-item");
        tabs.forEach(t => {
            t.addEventListener("click", async () => {
                const target = t.dataset.tab;

                // Si no tiene data-tab es un link externo (href) — dejar navegar normalmente
                if (!target) return;

                const session = CURRENT_SESSION;
                const role = (session?.profile?.rol || session?.user?.user_metadata?.rol || 'operario').toLowerCase();

                if (role === 'admin' && target === 'estadisticas') return;

                document.querySelectorAll(".tab-content").forEach(c => c.classList.remove("visible"));
                document.querySelectorAll(".nav-item").forEach(n => n.classList.remove("active"));

                const targetEl = document.getElementById(target);
                if (!targetEl) return; // sección no existe en este contexto
                targetEl.classList.add("visible");
                t.classList.add("active");

                // Inicializar módulo de pagos al entrar al tab
                if (target === 'pagos') {
                    generarOpcionesQuincena();
                    cargarModuloPagos();
                }
                // Inicializar módulo de promedios al entrar al tab
                if (target === 'promedios-placa') {
                    inicializarFechasPromedios();
                }
                // Inicializar módulo según el tab de planillas que se active
                if (target === 'estado-planillas') {
                    if (typeof inicializarModuloEstado === 'function') inicializarModuloEstado();
                }
                // Inicializar módulo de aprobaciones al entrar
                if (target === 'aprobaciones') {
                    if (typeof cargarAprobaciones === 'function') cargarAprobaciones();
                }
            });
        });

        // 2. Event Listeners
        document.getElementById("btnGestionarFlete")?.addEventListener("click", async (e) => {
            e.preventDefault();
            await crearFlete();
        });

        document.getElementById("btnRegistrarVehiculo")?.addEventListener("click", registrarVehiculoOperario);
        document.getElementById("btnGuardarModal")?.addEventListener("click", guardarCambiosFlete);
        document.getElementById("btnCancelarModal")?.addEventListener("click", ocultarModalEdicion);
        document.getElementById("btnCloseModal")?.addEventListener("click", ocultarModalEdicion);
        document.getElementById("btnLogout")?.addEventListener("click", logout);

        // 3. Exportaciones
        document.getElementById("btnExportarExcel")?.addEventListener("click", async () => {
            await exportarExcel();
        });

        document.getElementById("btnExportarPDF")?.addEventListener("click", async () => {
            await generarPDF();
        });

        // 4. Filtros
        const throttledSearch = debounce(buscarFletes, 400);
        document.getElementById("buscarFlete")?.addEventListener("input", throttledSearch);
        document.getElementById("filtroZona")?.addEventListener("change", buscarFletes);
        document.getElementById("filtroFecha")?.addEventListener("change", buscarFletes);

        // 5. Configuración Lógica
        buscarConductorPorPlaca("placa", "contratista");
        buscarConductorPorPlaca("modal-placa", "modal-contratista");
        buscarConductorPorPlaca("op_placa", "op_conductor");

        setupCalculators("");
        setupCalculators("modal-");

        // Inicializar listas de auxiliares
        actualizarListaAuxiliares("");
        actualizarListaAuxiliares("modal-");

        // Inicializar fecha actual por defecto
        const defaultFechaInput = document.getElementById("fecha");
        if (defaultFechaInput) {
            const bogotaFormatter = new Intl.DateTimeFormat('en-CA', {
                timeZone: 'America/Bogota',
                year: 'numeric',
                month: '2-digit',
                day: '2-digit'
            });
            defaultFechaInput.value = bogotaFormatter.format(new Date());
        }


        // 7. Menu Mobile
        const menuBtn = document.getElementById("menuToggleBtn");
        const sidebar = document.querySelector(".sidebar");

        menuBtn?.addEventListener("click", (e) => {
            e.stopPropagation();
            sidebar.classList.toggle("open");
        });

        // Cerrar al clickear fuera
        document.addEventListener("click", (e) => {
            if (sidebar.classList.contains("open") && !sidebar.contains(e.target) && e.target !== menuBtn) {
                sidebar.classList.remove("open");
            }
        });

        // Cerrar al clickear opciones internas (evitando el toggle de tema)
        sidebar?.addEventListener("click", (e) => {
            if (e.target.closest(".nav-item") || e.target.closest(".action-btn") || e.target.closest(".logout-btn")) {
                sidebar.classList.remove("open");
            }
        });

    } catch (error) {
        console.error("❌ Error Crítico en inicialización:", error);
    }
});

// ==========================================================
// 📊 MÓDULO: PROMEDIOS DE FLETES POR PLACA
// ==========================================================

/**
 * Al entrar al tab carga automáticamente los últimos 3 meses.
 */
function inicializarFechasPromedios() {
    // Solo disparar la consulta automática la primera vez que se entra al tab
    const tabla = document.getElementById('prom-tabla');
    if (tabla && tabla.style.display === 'table') return; // Ya hay datos
    cargarPromediosPorPlaca();
}

/**
 * Consulta todos los fletes del período, agrupa por placa y mes,
 * y renderiza la tabla de promedios.
 */
async function cargarPromediosPorPlaca() {
    const mesesAtras = parseInt(document.getElementById('prom-periodo')?.value || '3');
    const proveedor  = document.getElementById('prom-proveedor')?.value;

    // Construir array con los N meses anteriores al mes en curso (completos)
    // Ej: septiembre 2026, N=3 → [{key:'2026-06',...}, {key:'2026-07',...}, {key:'2026-08',...}]
    const hoy = new Date();
    const meses = [];
    for (let i = mesesAtras; i >= 1; i--) {
        const d         = new Date(hoy.getFullYear(), hoy.getMonth() - i, 1);
        const y         = d.getFullYear();
        const m         = d.getMonth(); // 0-indexed
        const primerDia = `${y}-${String(m + 1).padStart(2,'0')}-01`;
        const ultimo    = new Date(y, m + 1, 0);
        const ultimoDia = `${y}-${String(m + 1).padStart(2,'0')}-${String(ultimo.getDate()).padStart(2,'0')}`;
        meses.push({ key: primerDia.substring(0, 7), desde: primerDia, hasta: ultimoDia });
    }

    // Estado de carga
    document.getElementById('prom-loading').style.display = 'block';
    document.getElementById('prom-loading').innerHTML = '<i class="ri-loader-4-line" style="font-size:2rem;"></i><p style="margin-top:8px;">Cargando datos...</p>';
    document.getElementById('prom-tabla').style.display = 'none';
    document.getElementById('prom-empty').style.display = 'none';
    document.getElementById('prom-kpis').style.display = 'none';
    document.getElementById('btnExportarPromedios').style.display = 'none';

    try {
        // Una query independiente por mes → evita el límite de 1000 filas de Supabase
        const porPlaca = {};

        for (const mes of meses) {
            let query = SupabaseClient.supabase
                .from('fletes')
                .select('placa, contratista, precio')
                .gte('fecha', mes.desde)
                .lte('fecha', mes.hasta)
                .limit(3000);

            if (CURRENT_RAZON_SOCIAL && CURRENT_RAZON_SOCIAL !== 'GLOBAL') {
                query = query.eq('razon_social', CURRENT_RAZON_SOCIAL === 'TAT' ? 'TAT' : 'TYM');
            }
            if (proveedor) {
                query = query.eq('proveedor', proveedor);
            }

            const { data: fletes, error } = await query;
            if (error) throw error;

            (fletes || []).forEach(f => {
                if (!f.placa || !f.precio) return;
                if (!porPlaca[f.placa]) {
                    porPlaca[f.placa] = { conductor: f.contratista || '-', meses: {} };
                }
                porPlaca[f.placa].meses[mes.key] = (porPlaca[f.placa].meses[mes.key] || 0) + Number(f.precio);
                if (f.contratista) porPlaca[f.placa].conductor = f.contratista;
            });
        }

        if (Object.keys(porPlaca).length === 0) {
            document.getElementById('prom-loading').style.display = 'none';
            document.getElementById('prom-empty').style.display = 'block';
            return;
        }

        // Calcular promedio por placa (solo sobre meses con actividad)
        const placasOrdenadas = Object.keys(porPlaca);
        placasOrdenadas.forEach(placa => {
            const row    = porPlaca[placa];
            const totales = meses.map(m => row.meses[m.key] || 0);
            const activos = totales.filter(v => v > 0).length;
            row.totalGeneral = totales.reduce((s, v) => s + v, 0);
            row.promedio     = activos > 0 ? row.totalGeneral / activos : 0;
        });
        placasOrdenadas.sort((a, b) => porPlaca[b].promedio - porPlaca[a].promedio);

        // KPIs
        const promedioGeneral = placasOrdenadas.reduce((s, p) => s + porPlaca[p].promedio, 0) / placasOrdenadas.length;
        document.getElementById('prom-kpi-placas').textContent   = placasOrdenadas.length;
        document.getElementById('prom-kpi-promedio').textContent = moneyFormatter.format(Math.round(promedioGeneral));
        document.getElementById('prom-kpi-meses').textContent    = meses.length;
        document.getElementById('prom-kpis').style.display       = 'grid';

        // Nombre legible del mes
        const mesNombre = key => {
            const [y, m] = key.split('-');
            return new Date(Number(y), Number(m) - 1, 1)
                .toLocaleDateString('es-CO', { month: 'long', year: 'numeric' })
                .replace(/^\w/, c => c.toUpperCase());
        };

        // Encabezado
        document.getElementById('prom-thead').innerHTML = `
            <tr>
                <th style="min-width:90px;">Placa</th>
                <th style="min-width:160px;">Conductor</th>
                ${meses.map(m => `<th style="min-width:140px; text-align:right;">${mesNombre(m.key)}</th>`).join('')}
                <th style="min-width:140px; text-align:right; color:var(--accent-blue, #60a5fa);">Promedio / Mes</th>
            </tr>`;

        // Filas
        const tbody    = document.getElementById('prom-tbody');
        const fragment = document.createDocumentFragment();
        placasOrdenadas.forEach(placa => {
            const row = porPlaca[placa];
            const tr  = document.createElement('tr');
            const celdas = meses.map(m => {
                const val = row.meses[m.key] || 0;
                return `<td style="text-align:right; ${val === 0 ? 'color:var(--text-muted)' : ''}">${val > 0 ? moneyFormatter.format(val) : '—'}</td>`;
            }).join('');
            tr.innerHTML = `
                <td><strong>${placa}</strong></td>
                <td style="font-size:0.82rem; color:var(--text-muted);">${row.conductor}</td>
                ${celdas}
                <td style="text-align:right; font-weight:700; color:var(--accent-blue, #60a5fa);">${moneyFormatter.format(Math.round(row.promedio))}</td>`;
            fragment.appendChild(tr);
        });
        tbody.innerHTML = '';
        tbody.appendChild(fragment);

        window._PROM_DATA = { meses, porPlaca, placasOrdenadas, mesNombre };

        document.getElementById('prom-loading').style.display = 'none';
        document.getElementById('prom-tabla').style.display   = 'table';
        document.getElementById('btnExportarPromedios').style.display = 'inline-flex';
        document.getElementById('prom-buscador-wrap').style.display  = 'block';
        document.getElementById('prom-buscar-placa').value = ''; // limpiar búsqueda anterior

    } catch (err) {
        console.error('Error cargando promedios:', err);
        document.getElementById('prom-loading').innerHTML = `<p style="color:#ff4d4d;">Error al cargar datos: ${err.message}</p>`;
    }
}

/**
 * Filtra las filas de la tabla de promedios por placa o conductor
 * en tiempo real, sin volver a consultar Supabase.
 */
function filtrarTablaPromedios(texto) {
    const filtro = texto.trim().toUpperCase();
    const filas  = document.querySelectorAll('#prom-tbody tr');
    let visibles = 0;
    filas.forEach(tr => {
        const placa     = tr.cells[0]?.textContent.trim().toUpperCase() || '';
        const conductor = tr.cells[1]?.textContent.trim().toUpperCase() || '';
        const mostrar   = !filtro || placa.includes(filtro) || conductor.includes(filtro);
        tr.style.display = mostrar ? '' : 'none';
        if (mostrar) visibles++;
    });
    // Actualizar contador KPI de placas con el número visible
    document.getElementById('prom-kpi-placas').textContent = filtro ? visibles : (window._PROM_DATA?.placasOrdenadas?.length || 0);
}

/**
 * Exporta la tabla de promedios a Excel con SheetJS.
 */
function exportarPromediosExcel() {
    const d = window._PROM_DATA;
    if (!d) return;

    const { meses, porPlaca, placasOrdenadas, mesNombre } = d;

    // Cabecera — meses es array de {key, desde, hasta}, mesNombre recibe key
    const header = ['Placa', 'Conductor', ...meses.map(m => mesNombre(m.key)), 'Promedio / Mes'];
    const rows   = placasOrdenadas.map(placa => {
        const row = porPlaca[placa];
        return [
            placa,
            row.conductor,
            ...meses.map(m => row.meses[m.key] || 0),
            Math.round(row.promedio)
        ];
    });

    const wsData = [header, ...rows];
    const ws     = XLSX.utils.aoa_to_sheet(wsData);

    // Ancho de columnas
    ws['!cols'] = [{ wch: 12 }, { wch: 28 }, ...meses.map(() => ({ wch: 20 })), { wch: 18 }];

    const wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws, 'Promedios por Placa');

    // Nombre de archivo con el período
    const hoy        = new Date();
    const mesesAtras = parseInt(document.getElementById('prom-periodo')?.value || '3');
    const desdeDate  = new Date(hoy.getFullYear(), hoy.getMonth() - mesesAtras, 1);
    const hastaDate  = new Date(hoy.getFullYear(), hoy.getMonth(), 0);
    const fmt        = d => d.toISOString().split('T')[0];
    XLSX.writeFile(wb, `promedios_placa_${fmt(desdeDate)}_${fmt(hastaDate)}.xlsx`);
}

// ==========================================================
// CUADRE DE CAJA — funciones de UI (toggle vista + refresco)
// Definidas en app.js para estar disponibles globalmente
// antes de que cuadre_caja.js cargue.
// ==========================================================

/**
 * Alterna entre vista "tabla" (Excel) y vista "cards" (tarjetas).
 * @param {'tabla'|'cards'} vista
 */
function ccCambiarVista(vista) {
    var vTabla     = document.getElementById('cc-vista-tabla');
    var vCards     = document.getElementById('cc-vista-cards');
    var btnT       = document.getElementById('cc-btn-vista-tabla');
    var btnC       = document.getElementById('cc-btn-vista-cards');
    var btnGuardar = document.getElementById('cc-btn-guardar');

    if (vista === 'tabla') {
        if (vTabla)  vTabla.style.display  = 'block';
        if (vCards)  vCards.style.display  = 'none';
        if (btnGuardar) { btnGuardar.style.display = 'flex'; }
        if (btnT) { btnT.style.background = 'linear-gradient(135deg,#6366f1,#4f46e5)'; btnT.style.color = '#fff'; }
        if (btnC) { btnC.style.background = 'transparent'; btnC.style.color = '#475569'; }
        // Cargar tabla si no está cargada aún
        if (typeof cargarTablaCuadre === 'function') cargarTablaCuadre();
    } else {
        if (vTabla)  vTabla.style.display  = 'none';
        if (vCards)  vCards.style.display  = 'block';
        if (btnGuardar) { btnGuardar.style.display = 'none'; }
        if (btnC) { btnC.style.background = 'linear-gradient(135deg,#10b981,#059669)'; btnC.style.color = '#fff'; }
        if (btnT) { btnT.style.background = 'transparent'; btnT.style.color = '#475569'; }
        // Cargar tarjetas
        if (typeof _cargarVistaCajera === 'function') _cargarVistaCajera();
    }
}
window.ccCambiarVista = ccCambiarVista;

/**
 * Refresca la vista activa (tabla o cards) con la fecha seleccionada.
 */
function ccRefrescar() {
    var vTabla = document.getElementById('cc-vista-tabla');
    var activa = vTabla && vTabla.style.display !== 'none' ? 'tabla' : 'cards';
    if (activa === 'tabla') {
        if (typeof cargarTablaCuadre === 'function') cargarTablaCuadre();
    } else {
        if (typeof _cargarVistaCajera === 'function') _cargarVistaCajera();
    }
}
window.ccRefrescar = ccRefrescar;
