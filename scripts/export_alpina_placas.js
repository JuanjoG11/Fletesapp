/**
 * export_alpina_placas.js
 * Consulta Supabase y genera un Excel con las placas activas de ALPINA
 * junto con el nombre del conductor registrado en la tabla `vehiculos`.
 *
 * Uso: node scripts/export_alpina_placas.js
 */

const XLSX = require('xlsx');
const path = require('path');

// ── Credenciales Supabase (tomadas de js/supabase-client.js) ──────────────────
const SUPABASE_URL  = 'https://culezzzujkwjpdlalfzi.supabase.co';
const SUPABASE_KEY  = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImN1bGV6enp1amt3anBkbGFsZnppIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjYxNzQ2NTIsImV4cCI6MjA4MTc1MDY1Mn0.qKp2IrOQW0YaPvSmIsmSFxcnFB_vPd2D0A6VzZJAhe8';

// ── Función de consulta REST ──────────────────────────────────────────────────
async function fetchSupabase(table, params = {}) {
    const url = new URL(`${SUPABASE_URL}/rest/v1/${table}`);
    for (const [k, v] of Object.entries(params)) url.searchParams.set(k, v);

    const res = await fetch(url.toString(), {
        headers: {
            'apikey': SUPABASE_KEY,
            'Authorization': `Bearer ${SUPABASE_KEY}`,
            'Content-Type': 'application/json',
            'Prefer': 'return=representation'
        }
    });

    if (!res.ok) {
        const txt = await res.text();
        throw new Error(`Supabase error ${res.status}: ${txt}`);
    }
    return res.json();
}

// ── Main ──────────────────────────────────────────────────────────────────────
(async () => {
    console.log('⏳ Consultando placas activas de ALPINA en Supabase…');

    // 1. Obtener fletes de ALPINA: placas únicas
    //    La tabla `fletes` tiene columnas: placa, contratista, proveedor, etc.
    //    Filtramos proveedor=ALPINA y agrupamos por placa.
    //    Como la REST API no soporta GROUP BY directamente, traemos todo y agrupamos en JS.
    const fletes = await fetchSupabase('fletes', {
        select: 'placa,contratista',
        proveedor: 'eq.ALPINA'
    });

    if (!fletes || fletes.length === 0) {
        console.log('⚠️  No se encontraron fletes con proveedor ALPINA.');
        process.exit(0);
    }

    // 2. Obtener la información de vehículos activos para cruzar conductor
    const vehiculos = await fetchSupabase('vehiculos', {
        select: 'placa,conductor,activo,estado_vehiculo',
        activo: 'eq.true',
        estado_vehiculo: 'neq.eliminado'
    });

    // Mapa placa → conductor desde vehiculos
    const mapVehiculos = {};
    for (const v of vehiculos) {
        mapVehiculos[v.placa] = v.conductor || '';
    }

    // 3. Obtener placas únicas de ALPINA con estado activo
    const placasAlpina = new Map(); // placa → { conductor, contratista }

    for (const f of fletes) {
        if (!f.placa) continue;
        const placa = f.placa.toUpperCase().trim();
        if (!placasAlpina.has(placa)) {
            const conductorVehiculo = mapVehiculos[placa] || '';
            const conductorFlete   = f.contratista || '';
            placasAlpina.set(placa, {
                conductor:   conductorVehiculo || conductorFlete || 'Sin Conductor',
                en_vehiculos: !!mapVehiculos[placa]
            });
        }
    }

    // Ordenar por placa
    const filas = [...placasAlpina.entries()]
        .sort(([a], [b]) => a.localeCompare(b));

    console.log(`✅ Placas encontradas: ${filas.length}`);

    // 4. Construir hoja Excel
    const wsData = [
        ['#', 'PLACA', 'CONDUCTOR', 'REGISTRADO EN VEHÍCULOS']
    ];

    filas.forEach(([placa, info], idx) => {
        wsData.push([
            idx + 1,
            placa,
            info.conductor,
            info.en_vehiculos ? 'SÍ' : 'NO'
        ]);
    });

    const ws = XLSX.utils.aoa_to_sheet(wsData);

    // Anchos de columna
    ws['!cols'] = [
        { wch: 5  },
        { wch: 12 },
        { wch: 40 },
        { wch: 24 }
    ];

    // Estilo de encabezado (negrita simulada con nombre de celda)
    ['A1','B1','C1','D1'].forEach(ref => {
        if (ws[ref]) ws[ref].s = { font: { bold: true } };
    });

    const wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws, 'Placas ALPINA');

    // 5. Guardar archivo
    const outputPath = path.join(__dirname, '..', 'output', 'placas_activas_alpina.xlsx');
    XLSX.writeFile(wb, outputPath);
    console.log(`📄 Excel generado: ${outputPath}`);
})().catch(err => {
    console.error('❌ Error:', err.message);
    process.exit(1);
});
