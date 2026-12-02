const XLSX = require('xlsx');
const path = require('path');

// Precios base del CSV (update_prices_alpina_2026.sql)
// Actualizados con update_prices_quindio_alpina_may2026.sql para las poblaciones del Quindío
const poblaciones = [
    { n: 1,  poblacion: "PEREIRA - DOSQUEBRADAS",        precio: 224000 },
    { n: 2,  poblacion: "SANTA ROSA",                    precio: 238000 },
    { n: 3,  poblacion: "LA VIRGINIA",                   precio: 255000 },
    { n: 4,  poblacion: "ALCALA ULLOA",                  precio: 275000 },  // actualizado may2026
    { n: 5,  poblacion: "CHINCHINA",                     precio: 272000 },
    { n: 6,  poblacion: "QUIMBAYA",                      precio: 275000 },  // actualizado may2026
    { n: 7,  poblacion: "ARABIA ALTAGRACIA",             precio: 235000 },
    { n: 8,  poblacion: "VITERBO",                       precio: 295000 },
    { n: 9,  poblacion: "FILANDIA",                      precio: 300000 },  // actualizado may2026
    { n: 10, poblacion: "SALENTO",                       precio: 300000 },  // actualizado may2026
    { n: 11, poblacion: "CIRCASIA",                      precio: 300000 },  // actualizado may2026
    { n: 12, poblacion: "PALESTINA ARAUCA",              precio: 303000 },
    { n: 13, poblacion: "ANSERMA NUEVO 2T",              precio: 302000 },
    { n: 14, poblacion: "MARSELLA",                      precio: 290000 },
    { n: 15, poblacion: "CARTAGO 2T",                    precio: 290000 },
    { n: 16, poblacion: "MONTENEGRO",                    precio: 300000 },  // actualizado may2026
    { n: 17, poblacion: "MONTENEGRO PTAPAO",             precio: 325000 },  // actualizado may2026
    { n: 18, poblacion: "CAIMO BARCELONA",               precio: 360000 },  // actualizado may2026
    { n: 19, poblacion: "MANIZALES VILLAMARIA",          precio: 330000 },
    { n: 20, poblacion: "ARMENIA",                       precio: 330000 },  // actualizado may2026
    { n: 21, poblacion: "SANTUARIO",                     precio: 330000 },
    { n: 22, poblacion: "APIA",                          precio: 330000 },
    { n: 23, poblacion: "TEBAIDA",                       precio: 355000 },  // actualizado may2026
    { n: 24, poblacion: "BALBOA LA CELIA",               precio: 325000 },
    { n: 25, poblacion: "CALARCA",                       precio: 345000 },  // actualizado may2026
    { n: 26, poblacion: "RDA S JOSE BELALCAZAR",         precio: 346000 },
    { n: 27, poblacion: "NEIRA",                         precio: 368000 },
    { n: 28, poblacion: "ANSERMA",                       precio: 360000 },
    { n: 29, poblacion: "BELEN DE UMBRIA",               precio: 360000 },
    { n: 30, poblacion: "ARGELIA EL CAIRO",              precio: 370000 },
    { n: 31, poblacion: "PUEBLO RICO",                   precio: 370000 },
    { n: 32, poblacion: "EL AGUILA",                     precio: 335000 },
    { n: 33, poblacion: "EL AGUILA VILLA NUEVA",         precio: 360000 },
    { n: 34, poblacion: "CORDOBA PIJAO BVISTA",          precio: 379000 },
    { n: 35, poblacion: "CAICEDONIA",                    precio: 398000 },  // actualizado may2026
    { n: 36, poblacion: "GUATICA",                       precio: 398000 },
    { n: 37, poblacion: "MISTRATO",                      precio: 390000 },
    { n: 38, poblacion: "GENOVA",                        precio: 430000 },
    { n: 39, poblacion: "SANTA CECILIA",                 precio: 450000 },
    { n: 40, poblacion: "ARANZAZU FILADELFIA",           precio: 460000 },
    { n: 41, poblacion: "QUINCHIA",                      precio: 470000 },
    { n: 42, poblacion: "IRRA LA FELISA VER RIOSUCIO",   precio: 530000 },
    { n: 43, poblacion: "SUPIA",                         precio: 550000 },
    { n: 44, poblacion: "MARMATO",                       precio: 565000 },
    { n: 45, poblacion: "RIOSUCIO",                      precio: 580000 },
    { n: 46, poblacion: "MARMATO LA MERCED",             precio: 620000 },
    { n: 47, poblacion: "PACORA SALAMINA",               precio: 725000 },
    { n: 48, poblacion: "AGUADAS PACORA",                precio: 800000 },
];

const wb = XLSX.utils.book_new();

// Encabezados
const wsData = [
    ['#', 'POBLACIÓN / CIUDAD', 'VALOR FLETE']
];

poblaciones.forEach(p => {
    wsData.push([p.n, p.poblacion, p.precio]);
});

const ws = XLSX.utils.aoa_to_sheet(wsData);

// Anchos de columna
ws['!cols'] = [
    { wch: 5 },
    { wch: 35 },
    { wch: 20 },
];

// Formato moneda columna C
poblaciones.forEach((_, i) => {
    const cellRef = `C${i + 2}`;
    if (ws[cellRef]) {
        ws[cellRef].z = '$#,##0';
    }
});

XLSX.utils.book_append_sheet(wb, ws, 'Fletes ALPINA');

const outputPath = path.join(__dirname, '..', 'output', 'fletes_alpina_poblaciones.xlsx');
XLSX.writeFile(wb, outputPath);
console.log('Excel generado: ' + outputPath);
