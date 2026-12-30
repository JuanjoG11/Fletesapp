#!/usr/bin/env node
/**
 * generate_fletes_sql.js
 * =============================================================
 * Generador de SQL para insertar fletes a partir de un .xlsx/.xls
 * exportado del reporte semanal de Alpina / Fleischmann.
 *
 * USO:
 *   node scripts/generate_fletes_sql.js <archivo.xlsx> <fecha> [razon_social]
 *
 * Ejemplos:
 *   node scripts/generate_fletes_sql.js reporte_lunes.xlsx 2026-07-07
 *   node scripts/generate_fletes_sql.js reporte.xlsx 2026-07-07 TAT
 *
 * El script:
 *  1. Lee el Excel y extrae las filas.
 *  2. Consulta Supabase para resolver los datos REALES de cada vehículo
 *     (contratista, doc_contratista, cedula_conductor, conductor)
 *     — solo vehículos activos y temporales, priorizando misma empresa.
 *  3. Genera un .sql listo para ejecutar en Supabase con:
 *     - DELETE del día para evitar duplicados
 *     - INSERT con todos los datos reales
 *     - SELECT de verificación
 *
 * Columnas esperadas en el Excel (en este orden, separadas por tab o en cols):
 *   PLACA | CONDUCTOR | ZONAS | POBLACION | AUXILIAR1 | AUXILIAR2 |
 *   PEDIDOS_AP | VALOR_RUTA_AP | PLANILLA_AP | PEDIDOS_FEP | VALOR_RUTA_FEP |
 *   PLANILLA_FEP | FAC_ADICIONALES | T_PEDIDOS | T_VALOR | OBSERVACIONES
 * =============================================================
 */

'use strict';

const path  = require('path');
const fs    = require('fs');
const XLSX  = require('xlsx');
const { createClient } = require('@supabase/supabase-js');

// ── Supabase ─────────────────────────────────────────────────────────────────
const SUPABASE_URL = 'https://culezzzujkwjpdlalfzi.supabase.co';
const SUPABASE_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImN1bGV6enp1amt3anBkbGFsZnppIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjYxNzQ2NTIsImV4cCI6MjA4MTc1MDY1Mn0.qKp2IrOQW0YaPvSmIsmSFxcnFB_vPd2D0A6VzZJAhe8';
const db = createClient(SUPABASE_URL, SUPABASE_KEY);

// ── Helpers ───────────────────────────────────────────────────────────────────
function esc(str) {
    return (str || '').replace(/'/g, "''");
}

function cleanNum(str) {
    if (!str && str !== 0) return 0;
    return parseInt(String(str).replace(/[^\d]/g, '')) || 0;
}

function parseFecha(str) {
    // Acepta 2026-07-07 o 07/07/2026 o 7-jul-2026
    if (!str) throw new Error('Debes pasar la fecha como segundo argumento: YYYY-MM-DD');
    const iso = str.match(/^\d{4}-\d{2}-\d{2}$/);
    if (iso) return str;
    const slash = str.match(/^(\d{1,2})\/(\d{1,2})\/(\d{4})$/);
    if (slash) return `${slash[3]}-${slash[2].padStart(2,'0')}-${slash[1].padStart(2,'0')}`;
    throw new Error(`Formato de fecha no reconocido: "${str}". Usa YYYY-MM-DD`);
}

const DIAS_ES = ['Domingo','Lunes','Martes','Miercoles','Jueves','Viernes','Sabado'];
function diaDeLetra(fechaIso) {
    const [y, m, d] = fechaIso.split('-').map(Number);
    return DIAS_ES[new Date(y, m - 1, d).getDay()];
}

function extraerAdicional(obs) {
    if (!obs) return 0;
    const patterns = [
        /EXTRA\s*\$\s*([\d.]+)/i,
        /ADICIONAL(?:\s+AL\s+FLETE)?\s*\$\s*([\d.]+)/i,
    ];
    for (const re of patterns) {
        const m = obs.match(re);
        if (m) return parseInt(m[1].replace(/\./g, '')) || 0;
    }
    return 0;
}

// ── Cargar vehículos desde Supabase ──────────────────────────────────────────
async function cargarVehiculos(razonSocial) {
    const rs = (razonSocial || 'TYM').toUpperCase();
    console.log(`\n📡 Consultando vehículos activos/temporales en Supabase (${rs})...`);

    const { data, error } = await db
        .from('vehiculos')
        .select('placa, conductor, cedula_conductor, contratista, doc_contratista, estado_vehiculo, activo, razon_social')
        .neq('estado_vehiculo', 'eliminado')
        .limit(5000);

    if (error) throw new Error(`Error al consultar vehiculos: ${error.message}`);

    // Construir mapa placa → mejor registro
    // Prioridad: activo > temporal, misma empresa > otra, con cédula > sin cédula
    const map = {};
    (data || []).forEach(v => {
        const key = (v.placa || '').toUpperCase().replace(/[\s-]/g, '');
        if (!key) return;

        const estadoV = (v.estado_vehiculo || '').toLowerCase();
        const esTemporal = estadoV === 'temporal';
        const mismaRs = rs === 'GLOBAL' || (v.razon_social || '').toUpperCase() === rs;
        const doc = (v.doc_contratista || '').trim() || (v.cedula_conductor || '').trim();
        const baseScore = esTemporal ? 900 : 1000;
        const score = baseScore + (doc ? 10 : 0) + (mismaRs ? 1 : 0);

        const prev = map[key];
        if (!prev || score > prev._score) {
            map[key] = {
                placa:            key,
                conductor:        (v.conductor || '').trim(),
                cedula_conductor: (v.cedula_conductor || '').trim(),
                contratista:      (v.contratista || '').trim(),
                doc_contratista:  doc,
                estado:           estadoV || (v.activo !== false ? 'activo' : 'inactivo'),
                razon_social:     (v.razon_social || '').toUpperCase(),
                _score:           score,
            };
        }
    });

    const total = Object.keys(map).length;
    console.log(`✅ ${total} vehículos cargados en mapa.\n`);
    return map;
}

// ── Leer Excel ────────────────────────────────────────────────────────────────
function leerExcel(archivo) {
    const wb = XLSX.readFile(archivo);
    const ws = wb.Sheets[wb.SheetNames[0]];
    // Convertir a array de arrays para manejar igual que TSV
    const rows = XLSX.utils.sheet_to_json(ws, { header: 1, defval: '' });
    if (rows.length < 2) throw new Error('El Excel está vacío o no tiene datos.');

    console.log(`📄 Hoja: "${wb.SheetNames[0]}" — ${rows.length - 1} filas de datos.`);
    return rows;
}

// ── Procesar filas ────────────────────────────────────────────────────────────
function procesarFila(cols, fecha, dia, vehiculoMap, razonSocial) {
    // Normalizar: rellenar si faltan columnas
    while (cols.length < 16) cols.push('');

    const placa     = String(cols[0] || '').trim().toUpperCase().replace(/[\s-]/g, '');
    if (!placa || placa.toLowerCase() === 'placa') return null; // header o vacío

    const conductorExcel = String(cols[1] || '').trim().toUpperCase();
    const zona      = String(cols[2] || '').trim();
    const poblacion = String(cols[3] || '').trim();
    const aux1      = String(cols[4] || '').trim().toUpperCase();
    const aux2      = String(cols[5] || '').trim().toUpperCase();

    const planillaAp  = String(cols[8]  || '').trim();
    const planillaFep = String(cols[11] || '').trim();
    const facAdicCol  = String(cols[12] || '').trim();
    const tPedidos    = String(cols[13] || '').trim();
    const tValor      = String(cols[14] || '').trim();
    const obs         = String(cols[15] || '').trim();

    // Proveedor según zona
    const proveedor = zona.toUpperCase() === 'FLEISCHMANN' ? 'FLEISCHMANN' : 'ALPINA';

    // Auxiliares
    const auxList = [aux1, aux2].filter(a => a && a !== 'NO APLICA');
    const strAuxiliares = auxList.length > 0 ? auxList.join(', ') : 'NO APLICA';
    const noAuxiliares  = auxList.length;

    // Planillas
    const planillas = [planillaAp, planillaFep].filter(Boolean);
    const noPlanilla = planillas.join(' ');

    // Valor adicional desde observaciones
    const valorAdicional = extraerAdicional(obs);
    const razonAdicional = obs || '-';

    // Valor total ruta
    const valorRuta    = cleanNum(tValor);
    const noPedidos    = cleanNum(tPedidos) || cleanNum(cols[6]);
    const facAdicional = facAdicCol || null;

    // ── Datos reales del vehículo desde Supabase ──
    const vehInfo = vehiculoMap[placa] || {};
    const contratista    = vehInfo.contratista    || conductorExcel;
    const docContratista = vehInfo.doc_contratista || '';  // cédula del contratista/dueño
    const conductor      = vehInfo.conductor       || conductorExcel;
    const cedulaCond     = vehInfo.cedula_conductor || '';
    const estadoVeh      = vehInfo.estado          || 'desconocido';
    const rsVeh          = vehInfo.razon_social    || razonSocial;

    const sinDatos = !vehInfo.placa;

    return {
        placa, conductor, conductorExcel,
        contratista, docContratista, cedulaCond,
        estadoVeh, rsVeh, sinDatos,
        zona, poblacion, proveedor,
        strAuxiliares, noAuxiliares,
        noPlanilla, planillaAp, planillaFep,
        facAdicional, noPedidos, valorRuta,
        valorAdicional, razonAdicional, obs
    };
}

// ── Generar SQL de un flete ───────────────────────────────────────────────────
function generarValor(f, fecha, dia, razonSocial, idx) {
    const rs = razonSocial || f.rsVeh || 'TYM';
    const poblacionEsc = esc(f.poblacion);
    const facSql = f.facAdicional ? `'${esc(f.facAdicional)}'` : 'NULL';

    // Precio: subquery a precios_fletes + adicional
    const precioSql = `(SELECT precio FROM precios_fletes WHERE lista_id='${f.proveedor}' AND UPPER(poblacion)=UPPER('${poblacionEsc}') LIMIT 1) + ${f.valorAdicional}`;

    const adicionalTag = f.valorAdicional > 0
        ? `ADICIONAL $${f.valorAdicional.toLocaleString('de-DE')}`
        : 'sin adicional';

    // Advertencia si el vehículo no está en BD
    const warn = f.sinDatos ? ' ⚠ VEHÍCULO NO ENCONTRADO EN BD' : '';

    let valStr = `  /* ${String(idx).padStart(2,'0')} – ${f.placa} – ${f.contratista} – ${adicionalTag}${warn} */\n`;
    valStr += `  ('${fecha}','${dia}','${f.proveedor}',`;
    valStr += `'${esc(f.contratista)}','${f.placa}','${esc(f.noPlanilla)}',`;
    valStr += `'${esc(f.zona)}','${poblacionEsc}','${esc(f.strAuxiliares)}',${f.noAuxiliares},\n`;
    valStr += `   ${f.noAuxiliares},${f.valorAdicional},'${esc(f.razonAdicional)}',\n`;
    valStr += `   ${f.valorRuta},\n`;
    valStr += `   ${precioSql},\n`;
    valStr += `   ${f.noPedidos},${facSql},'${rs}')`;

    return valStr;
}

// ── Main ──────────────────────────────────────────────────────────────────────
async function main() {
    const args = process.argv.slice(2);
    if (args.length < 2) {
        console.error('Uso: node scripts/generate_fletes_sql.js <archivo.xlsx> <fecha YYYY-MM-DD> [razon_social]');
        process.exit(1);
    }

    const archivoInput = path.resolve(args[0]);
    const fecha        = parseFecha(args[1]);
    const razonSocial  = (args[2] || 'TYM').toUpperCase();
    const dia          = diaDeLetra(fecha);

    if (!fs.existsSync(archivoInput)) {
        console.error(`❌ Archivo no encontrado: ${archivoInput}`);
        process.exit(1);
    }

    console.log(`\n🚛 Generando SQL para: ${dia} ${fecha} | Empresa: ${razonSocial}`);
    console.log(`📂 Archivo: ${path.basename(archivoInput)}\n`);

    // 1. Cargar vehículos reales desde Supabase
    const vehiculoMap = await cargarVehiculos(razonSocial);

    // 2. Leer Excel
    const rows = leerExcel(archivoInput);

    // 3. Procesar cada fila
    const fletes = [];
    const advertencias = [];

    rows.slice(1).forEach((cols, i) => {
        const f = procesarFila(cols, fecha, dia, vehiculoMap, razonSocial);
        if (!f) return;

        fletes.push(f);

        if (f.sinDatos) {
            advertencias.push(`  ⚠  Fila ${i + 2}: ${f.placa} — NO está en vehiculos. Se usa conductor del Excel: "${f.conductorExcel}"`);
        } else {
            const cedInfo = f.docContratista
                ? `cédula contratista: ${f.docContratista}`
                : (f.cedulaCond ? `cédula conductor: ${f.cedulaCond}` : '⚠ sin cédula en BD');
            console.log(`  ✓ ${f.placa.padEnd(7)} → ${f.contratista.padEnd(35)} [${cedInfo}]`);
        }
    });

    if (advertencias.length > 0) {
        console.log('\n⚠  ADVERTENCIAS — vehículos no encontrados en BD:');
        advertencias.forEach(a => console.log(a));
    }

    if (fletes.length === 0) {
        console.error('\n❌ No se encontraron filas válidas en el Excel.');
        process.exit(1);
    }

    // 4. Detectar proveedores presentes
    const proveedores = [...new Set(fletes.map(f => f.proveedor))];
    const provStr     = proveedores.map(p => `'${p}'`).join(',');

    // 5. Construir SQL
    const fechaTag  = fecha.replace(/-/g, '');
    const header = `/* ==========================================================
   🚛 SCRIPT DE FLETES: ${dia.toUpperCase()} ${fecha}  |  ${razonSocial}
   Generado: ${new Date().toLocaleString('es-CO')}
   Vehículos procesados: ${fletes.length}
   ========================================================== */

/* -------------------------------------------------
   1️⃣  Eliminar los fletes del día (evita duplicados)
   ------------------------------------------------- */
DELETE FROM fletes
WHERE fecha = '${fecha}'
  AND razon_social = '${razonSocial}'
  AND proveedor IN (${provStr});

/* -------------------------------------------------
   2️⃣  Insertar los fletes del ${fecha}
   ------------------------------------------------- */
INSERT INTO fletes (
    fecha, dia, proveedor, contratista, placa, no_planilla,
    zona, poblacion, auxiliares, no_auxiliares,
    adicionales, valor_adicional_negociacion, razon_adicional_negociacion,
    valor_ruta, precio, no_pedidos, facturas_adicionales, razon_social
)
VALUES
`;

    const valores = fletes.map((f, i) => generarValor(f, fecha, dia, razonSocial, i + 1));
    const footer = `;\n
/* -------------------------------------------------
   3️⃣  Verificación rápida
   ------------------------------------------------- */
SELECT
    fecha,
    placa,
    contratista,
    auxiliares,
    precio                      AS precio_flete,
    valor_adicional_negociacion AS extra,
    razon_adicional_negociacion AS motivo,
    proveedor
FROM fletes
WHERE fecha = '${fecha}'
  AND razon_social = '${razonSocial}'
  AND proveedor IN (${provStr})
ORDER BY proveedor, placa;
`;

    const sqlFinal = header + valores.join(',\n\n') + footer;

    // 6. Guardar archivo
    const outputName = `insert_fletes_${fechaTag}_${razonSocial.toLowerCase()}.sql`;
    const outputPath = path.resolve(__dirname, '..', outputName);
    fs.writeFileSync(outputPath, sqlFinal, 'utf8');

    console.log(`\n✅ SQL generado: ${outputName}`);
    console.log(`📄 Fletes insertados: ${fletes.length}`);
    if (advertencias.length > 0) {
        console.log(`⚠  Vehículos no encontrados en BD: ${advertencias.length}`);
    }
    console.log(`\nRuta: ${outputPath}\n`);
}

main().catch(err => {
    console.error('\n❌ Error:', err.message);
    process.exit(1);
});
