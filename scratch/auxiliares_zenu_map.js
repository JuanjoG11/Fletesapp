/**
 * auxiliares_zenu_map.js
 * ─────────────────────────────────────────────────────────────────────────────
 * Mapa de normalización de nombres de auxiliares ZENU.
 * Convierte cualquier abreviación o variación que venga del Excel
 * al nombre oficial completo que debe quedar en la base de datos.
 *
 * Uso:
 *   const { normalizarAuxiliarZenu } = require('./auxiliares_zenu_map');
 *   normalizarAuxiliarZenu('BREINER')           // → "BREINER GRAJALES"
 *   normalizarAuxiliarZenu('JAMMES RAMIREZ')    // → "JAMMES ALBERTO RAMIREZ NIETO"
 *   normalizarAuxiliarZenu('NO APLICA')         // → "NO APLICA"
 * ─────────────────────────────────────────────────────────────────────────────
 */

const LISTA_OFICIAL_ZENU = [
    "BREINER GRAJALES",
    "JAMMES ALBERTO RAMIREZ NIETO",
    "DANIEL FELIPE MURILLO GRANDA",
    "FELIPE MONTES RIVERA",
    "GUSTAVO ADOLFO MORALES TIRADO",
    "GEORGE MICHAEL HIGUITA",
    "OSCAR MAURICIO GUARUMO CLAVIJO",
    "CRISTIAN MENDOZA",
];

/**
 * Mapa de alias: variaciones conocidas del Excel → nombre oficial.
 * Agrega aquí cualquier abreviación nueva que aparezca.
 */
const ALIAS_MAP_ZENU = {
    // BREINER GRAJALES
    "BREINER":                          "BREINER GRAJALES",
    "BREINER GRAJALES":                 "BREINER GRAJALES",

    // JAMMES ALBERTO RAMIREZ NIETO
    "JAMMES RAMIREZ":                   "JAMMES ALBERTO RAMIREZ NIETO",
    "JAMMES ALBERTO RAMIREZ":           "JAMMES ALBERTO RAMIREZ NIETO",
    "JAMMES NIETO":                     "JAMMES ALBERTO RAMIREZ NIETO",

    // DANIEL FELIPE MURILLO GRANDA
    "DANIEL MURILLO":                   "DANIEL FELIPE MURILLO GRANDA",
    "FELIPE MURILLO":                   "DANIEL FELIPE MURILLO GRANDA",
    "DANIEL FELIPE MURILLO":            "DANIEL FELIPE MURILLO GRANDA",

    // FELIPE MONTES RIVERA
    "FELIPE MONTES":                    "FELIPE MONTES RIVERA",
    "MONTES RIVERA":                    "FELIPE MONTES RIVERA",

    // GUSTAVO ADOLFO MORALES TIRADO
    "GUSTAVO MORALES":                  "GUSTAVO ADOLFO MORALES TIRADO",
    "GUSTAVO ADOLFO MORALES":           "GUSTAVO ADOLFO MORALES TIRADO",

    // GEORGE MICHAEL HIGUITA
    "GEORGE HIGUITA":                   "GEORGE MICHAEL HIGUITA",
    "MICHAEL HIGUITA":                  "GEORGE MICHAEL HIGUITA",
    "GEORGE MICHAEL":                   "GEORGE MICHAEL HIGUITA",

    // OSCAR MAURICIO GUARUMO CLAVIJO
    "OSCAR GUARUMO":                    "OSCAR MAURICIO GUARUMO CLAVIJO",
    "OSCAR MAURICIO GUARUMO":           "OSCAR MAURICIO GUARUMO CLAVIJO",

    // CRISTIAN MENDOZA
    "CRISTIAN MENDOZA":                 "CRISTIAN MENDOZA",
    "CRISTIAN":                         "CRISTIAN MENDOZA",
};

/**
 * Normaliza un nombre de auxiliar ZENU al nombre oficial.
 * 1. Si ya está en la lista oficial → lo devuelve tal cual.
 * 2. Si tiene un alias registrado → lo resuelve.
 * 3. Si no → lo devuelve en mayúsculas con advertencia en consola.
 *
 * @param {string} nombre - Nombre tal como viene del Excel.
 * @returns {string} Nombre oficial normalizado.
 */
function normalizarAuxiliarZenu(nombre) {
    if (!nombre) return '';
    const limpio = nombre.trim().toUpperCase();
    if (!limpio || limpio === 'NO APLICA' || limpio === 'EXTRA') {
        return limpio || 'NO APLICA';
    }

    // 1. Ya está en la lista oficial
    if (LISTA_OFICIAL_ZENU.includes(limpio)) return limpio;

    // 2. Tiene alias registrado
    if (ALIAS_MAP_ZENU[limpio]) return ALIAS_MAP_ZENU[limpio];

    // 3. No se encontró → advertencia para que se agregue el alias
    console.warn(`⚠️  AUXILIAR ZENU NO RECONOCIDO: "${limpio}" — agrégalo en ALIAS_MAP_ZENU en auxiliares_zenu_map.js`);
    return limpio;
}

module.exports = { normalizarAuxiliarZenu, LISTA_OFICIAL_ZENU, ALIAS_MAP_ZENU };
