// ==========================================================
// 🔌 SUPABASE CLIENT - Singleton para Fletesapp
// ==========================================================
// Cliente de conexión a Supabase con funciones helper reutilizables

// ⚠️ IMPORTANTE: Reemplaza estos valores con tus credenciales reales
// Obtén estos valores en: Supabase Dashboard → Settings → API
const SUPABASE_URL = 'https://culezzzujkwjpdlalfzi.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImN1bGV6enp1amt3anBkbGFsZnppIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjYxNzQ2NTIsImV4cCI6MjA4MTc1MDY1Mn0.qKp2IrOQW0YaPvSmIsmSFxcnFB_vPd2D0A6VzZJAhe8';

// 1. Verificar si la librería de Supabase está cargada
if (!window.supabase || !window.supabase.createClient) {
    Swal.fire({
        icon: 'error',
        title: 'Error de Conexión',
        text: 'No se pudo cargar la librería de Supabase. Revisa tu conexión.',
        background: '#1e293b',
        color: '#fff'
    });
}

// 2. Crear cliente de Supabase
const _supabase = window.supabase ? window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY) : null;

// ==========================================================
// 🔐 FUNCIONES DE AUTENTICACIÓN
// ==========================================================

/**
 * Registrar nuevo usuario
 * @param {string} email - Email del usuario
 * @param {string} password - Contraseña
 * @param {string} nombre - Nombre completo
 * @param {string} rol - 'admin' o 'operario'
 * @returns {Promise<{success: boolean, user?: object, error?: string}>}
 */
async function registrarUsuario(email, password, nombre, rol = 'operario', razon_social = 'TYM') {
    try {
        const { data: authData, error: authError } = await _supabase.auth.signUp({
            email,
            password,
            options: {
                data: {
                    nombre: nombre,
                    rol: rol,
                    razon_social: razon_social
                }
            }
        });

        if (authError) throw authError;

        return { success: true, user: authData.user };
    } catch (error) {
        console.error('Error al registrar usuario:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Iniciar sesión
 * @param {string} email - Email del usuario
 * @param {string} password - Contraseña
 * @returns {Promise<{success: boolean, user?: object, error?: string}>}
 */
async function iniciarSesion(email, password) {
    try {
        if (!_supabase) throw new Error('El cliente de Supabase no está inicializado.');

        const { data, error } = await _supabase.auth.signInWithPassword({
            email,
            password
        });

        if (error) throw error;

        // Obtener datos adicionales del usuario
        const { data: userData, error: userError } = await _supabase
            .from('usuarios')
            .select('*')
            .eq('id', data.user.id)
            .single();

        if (userError) throw userError;

        return { success: true, user: userData };
    } catch (error) {
        console.error('Error al iniciar sesión:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Cerrar sesión
 * @returns {Promise<{success: boolean, error?: string}>}
 */
async function cerrarSesion() {
    try {
        const { error } = await _supabase.auth.signOut();
        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al cerrar sesión:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Obtener sesión actual
 * @returns {Promise<{user?: object, session?: object}>}
 */
async function obtenerSesionActual() {
    try {
        if (!_supabase) return { user: null, session: null };

        const { data: { session } } = await _supabase.auth.getSession();

        if (!session) return { user: null, session: null };

        // Obtener datos del usuario
        const { data: userData } = await _supabase
            .from('usuarios')
            .select('*')
            .eq('id', session.user.id)
            .single();

        return { user: userData, session };
    } catch (error) {
        console.error('Error al obtener sesión:', error);
        return { user: null, session: null };
    }
}

// ==========================================================
// 🚗 FUNCIONES DE VEHÍCULOS
// ==========================================================

// Helper interno para obtener la empresa del usuario actual
async function _getRazonSocialUsuario() {
    try {
        const { data: { session } } = await _supabase.auth.getSession();
        if (!session) return null;

        const { data: user } = await _supabase
            .from('usuarios')
            .select('razon_social')
            .eq('id', session.user.id)
            .single();

        return user?.razon_social;
    } catch (e) {
        console.error('Error obteniendo razon_social:', e);
        return null;
    }
}

/**
 * Obtener todos los vehículos activos (Filtrado por Empresa)
 * @returns {Promise<Array>}
 */
async function obtenerVehiculos() {
    try {
        const razonSocial = await _getRazonSocialUsuario();
        let query = _supabase
            .from('vehiculos')
            .select('*')
            .order('placa', { ascending: true })
            .limit(5000);

        // Aplicar filtro de empresa si existe (AISLAMIENTO ESTRICTO)
        // EXCEPCION: El rol 'caja' no filtra por empresa aquí si quisieras que vean vehículos,
        // pero como Caja NO VE vehículos (nav oculto), no importa.
        if (razonSocial && razonSocial !== 'GLOBAL') {
            query = query.eq('razon_social', razonSocial.toUpperCase());
        }

        const { data, error } = await query;

        if (error) throw error;
        return { success: true, data: data || [] };
    } catch (error) {
        console.error('Error al obtener vehículos:', error);
        return { success: false, data: [], error: error.message };
    }
}

/**
 * Buscar vehículo por placa (Filtrado por Empresa)
 * @param {string} placa - Placa del vehículo
 * @param {string} razon_social - (Opcional) Empresa para filtrar
 * @returns {Promise<object|null>}
 */
async function buscarVehiculoPorPlaca(placa, razon_social = null) {
    try {
        let rs = razon_social;
        if (!rs) {
            rs = await _getRazonSocialUsuario();
        }

        let query = _supabase
            .from('vehiculos')
            .select('*')
            .eq('placa', placa.toUpperCase().replace(/[\s-]/g, ''))
            .neq('estado_vehiculo', 'eliminado'); // No devolver vehículos eliminados

        // Aplicar filtro de empresa si se proporcionó o se obtuvo del usuario
        if (rs && rs !== 'GLOBAL') {
            query = query.eq('razon_social', rs.toUpperCase());
        }

        const { data, error } = await query.single();

        if (error && error.code !== 'PGRST116') throw error;
        return { success: true, data };
    } catch (error) {
        console.error('Error al buscar vehículo:', error);
        return { success: false, data: null, error: error.message };
    }
}

/**
 * Crear nuevo vehículo
 * @param {object} vehiculoData - Datos del vehículo
 * @returns {Promise<{success: boolean, data?: object, error?: string}>}
 */
async function crearVehiculo(vehiculoData) {
    try {
        const { data: session } = await _supabase.auth.getSession();

        // Obtener razon social para asignarla al vehículo
        const razonSocial = await _getRazonSocialUsuario() || 'TYM';

        const { data, error } = await _supabase
            .from('vehiculos')
            .insert([{
                ...vehiculoData,
                placa: vehiculoData.placa.toUpperCase().replace(/[\s-]/g, ''),
                created_by: session?.session?.user?.id,
                razon_social: razonSocial // Asignar empresa automáticamente
            }])
            .select()
            .single();

        if (error) {
            console.error('❌ Error de Supabase al insertar vehículo:', error);
            throw error;
        }
        return { success: true, data };
    } catch (error) {
        console.error('❌ Error en crearVehiculo:', error);
        return { success: false, error: error.message || 'Error desconocido al insertar en DB' };
    }
}

/**
 * Importar múltiples vehículos (Bulk Insert)
 * @param {Array} vehiculos - Lista de vehículos
 * @returns {Promise<{success: boolean, count?: number, error?: string}>}
 */
async function importarVehiculos(vehiculos) {
    try {
        const { data: sessionData } = await _supabase.auth.getSession();
        const userId = sessionData?.session?.user?.id;
        const razonSocial = await _getRazonSocialUsuario() || 'TYM';

        const dataToInsert = vehiculos.map(v => {
            if (!v.placa) return null; // Saltar registros sin placa
            return {
                placa: String(v.placa).toUpperCase().replace(/[\s-]/g, ''),
                conductor: v.conductor || 'Sin Conductor',
                modelo: v.modelo || 'Estándar',
                activo: true,
                created_by: userId,
                razon_social: razonSocial
            };
        }).filter(v => v !== null); // Eliminar nulos

        const { data, error } = await _supabase
            .from('vehiculos')
            .upsert(dataToInsert, { onConflict: 'placa,razon_social' })
            .select();

        if (error) throw error;
        return { success: true, count: data.length };
    } catch (error) {
        console.error('Error al importar vehículos:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Actualizar vehículo
 * @param {string} vehiculoId - ID del vehículo
 * @param {object} vehiculoData - Datos a actualizar
 * @returns {Promise<{success: boolean, error?: string}>}
 */
async function actualizarVehiculo(vehiculoId, vehiculoData) {
    try {
        if (!vehiculoId) throw new Error('ID de vehículo no proporcionado');

        // Sanitizar placa si viene en la data
        const dataToUpdate = { ...vehiculoData };
        if (dataToUpdate.placa) {
            dataToUpdate.placa = dataToUpdate.placa.toUpperCase().replace(/[\s-]/g, '').trim();
        }

        const { error } = await _supabase
            .from('vehiculos')
            .update(dataToUpdate)
            .eq('id', vehiculoId);

        if (error) {
            console.error('❌ Error de Supabase al actualizar:', error);
            return { success: false, error: error.message || 'Error desconocido en base de datos' };
        }
        return { success: true };
    } catch (error) {
        console.error('❌ Error al actualizar vehículo:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Eliminar vehículo (soft-delete: estado_vehiculo = 'eliminado')
 * El vehículo queda en la base de datos para conservar integridad referencial
 * con los fletes históricos, pero desaparece de todas las listas activas.
 * @param {string} vehiculoId - ID del vehículo
 * @returns {Promise<{success: boolean, error?: string}>}
 */
async function eliminarVehiculo(vehiculoId) {
    try {
        if (!vehiculoId) throw new Error('ID de vehículo no proporcionado');

        const { error } = await _supabase
            .from('vehiculos')
            .update({
                estado_vehiculo: 'eliminado',
                activo: false
            })
            .eq('id', vehiculoId);

        if (error) {
            console.error('❌ Error de Supabase al eliminar vehículo:', error);
            return { success: false, error: error.message || 'Error desconocido en base de datos' };
        }
        return { success: true };
    } catch (error) {
        console.error('❌ Error al eliminar vehículo:', error);
        return { success: false, error: error.message };
    }
}

// ==========================================================
// 🚚 FUNCIONES DE FLETES
// ==========================================================

/**
 * Obtener todos los fletes con información de vehículos (Filtrado por Empresa)
 * soporta paginación simple (page, pageSize).
 * @param {object} filtros - Filtros opcionales {zona, fecha, busqueda, page, pageSize}
 * @returns {Promise<Array>}
 */
async function obtenerFletes(filtros = {}) {
    try {
        const razonSocial = await _getRazonSocialUsuario();

        let query = _supabase
            .from('fletes')
            .select(`
                *,
                vehiculo:vehiculos(placa, conductor, modelo)
            `, { count: 'exact' }) // Solicitamos count para saber si hay más páginas
            .order('created_at', { ascending: false });

        // Filtrar por empresa (AISLAMIENTO ESTRICTO)
        if (razonSocial) {
            const rs = razonSocial.toUpperCase();
            if (rs === 'TAT') {
                // TAT ve sus fletes Y los de Polar (que están en TYM)
                query = query.or(`razon_social.eq.TAT,proveedor.eq.POLAR`);
            } else {
                // TYM ve sus fletes (incluyendo Polar)
                query = query.eq('razon_social', 'TYM');
            }
        } else if (razonSocial === 'GLOBAL') {
            // CAJA ve todo, no filtramos por razon_social
        } else {
            // Seguridad: Si no hay empresa, no devolver nada
            query = query.eq('razon_social', 'NINGUNA');
        }

        if (filtros.zona) query = query.eq('zona', filtros.zona);
        if (filtros.fecha) query = query.eq('fecha', filtros.fecha);
        if (filtros.fechaInicio) query = query.gte('fecha', filtros.fechaInicio);
        if (filtros.fechaFin) query = query.lte('fecha', filtros.fechaFin);

        // --- BÚSQUEDA DEL SERVIOER (Optimización) ---
        if (filtros.busqueda) {
            const q = `%${filtros.busqueda}%`;
            // Buscamos en placa, conductor, planilla o proveedor
            // Nota: Usamos or() con ilike para búsqueda insensible a mayúsculas
            // IMPORTANTE: placa y conductor están en la tabla relacionada 'vehiculos' si usamos join,
            // pero también están duplicados en 'fletes' según la estructura vista.
            // Para simplicidad y rendimiento, buscamos en los campos denormalizados de 'fletes'.
            query = query.or(`placa.ilike.${q},contratista.ilike.${q},no_planilla.ilike.${q},proveedor.ilike.${q},poblacion.ilike.${q},auxiliares.ilike.${q}`);
        }

        // --- PAGINACIÓN ---
        // page inicia en 0
        if (typeof filtros.page !== 'undefined' && typeof filtros.pageSize !== 'undefined') {
            const from = filtros.page * filtros.pageSize;
            const to = from + filtros.pageSize - 1;
            query = query.range(from, to);
        }

        const { data, error, count } = await query;
        if (error) throw error;

        // Retornamos data y totalCount para controlar el botón "Cargar más"
        return { success: true, data: data || [], count: count };
    } catch (error) {
        console.error('Error al obtener fletes:', error);
        return { success: false, data: [], error: error.message };
    }
}

/**
 * Crear nuevo flete
 * @param {object} fleteData - Datos del flete
 * @returns {Promise<{success: boolean, data?: object, error?: string}>}
 */
async function crearFlete(fleteData) {
    try {
        const { data: session } = await _supabase.auth.getSession();
        let razonSocial = await _getRazonSocialUsuario() || 'TYM';

        // LÓGICA ESPECIAL: Polar siempre queda en TYM
        if (fleteData.proveedor === 'POLAR') {
            razonSocial = 'TYM';
        }

        const { data, error } = await _supabase
            .from('fletes')
            .insert([{
                ...fleteData,
                user_id: session?.session?.user?.id,
                razon_social: razonSocial // Asignar empresa (TYM para Polar)
            }])
            .select(`
                *,
                vehiculo:vehiculos(placa, conductor)
            `)
            .single();

        if (error) throw error;
        return { success: true, data };
    } catch (error) {
        console.error('Error al crear flete:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Actualizar flete existente
 * @param {string} fleteId - ID del flete
 * @param {object} fleteData - Datos actualizados
 * @returns {Promise<{success: boolean, data?: object, error?: string}>}
 */
async function actualizarFlete(fleteId, fleteData) {
    try {
        const { data, error } = await _supabase
            .from('fletes')
            .update(fleteData)
            .eq('id', fleteId)
            .select()
            .single();

        if (error) throw error;
        return { success: true, data };
    } catch (error) {
        console.error('Error al actualizar flete:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Eliminar flete
 * @param {string} fleteId - ID del flete
 * @returns {Promise<{success: boolean, error?: string}>}
 */
async function eliminarFleteDB(fleteId) {
    try {
        const { error } = await _supabase
            .from('fletes')
            .delete()
            .eq('id', fleteId);

        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al eliminar flete:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Eliminar todos los fletes (LIMPIEZA PRODUCCIÓN)
 */
async function eliminarTodosLosFletesDB() {
    try {
        const razonSocial = await _getRazonSocialUsuario();
        const { error, count } = await _supabase
            .from('fletes')
            .delete()
            .eq('razon_social', razonSocial.toUpperCase())
            .select('*', { count: 'exact' });

        if (error) throw error;
        return { success: true, count: count || 0 };
    } catch (error) {
        console.error('Error al limpiar base de datos:', error);
        return { success: false, error: error.message };
    }
}

// ==========================================================
// 📊 FUNCIONES DE ESTADÍSTICAS
// ==========================================================

/**
 * Obtener KPIs del dashboard (Filtrado por Empresa)
 * @returns {Promise<object>}
 */
async function obtenerKPIs() {
    try {
        const razonSocial = await _getRazonSocialUsuario();

        let queryTotal = _supabase
            .from('fletes')
            .select('*', { count: 'exact', head: true });

        if (razonSocial) {
            const rs = razonSocial.toUpperCase();
            if (rs === 'TAT') {
                // TAT ve sus fletes Y los de Polar (que están en TYM)
                queryTotal = queryTotal.or(`razon_social.eq.TAT,proveedor.eq.POLAR`);
            } else {
                // TYM ve sus fletes (incluyendo Polar)
                queryTotal = queryTotal.eq('razon_social', 'TYM');
            }
        }

        const { count: totalFletes, error: e1 } = await queryTotal;
        if (e1) throw e1;

        const fechaActual = new Date();
        const primerDiaMes = new Date(fechaActual.getFullYear(), fechaActual.getMonth(), 1).toISOString().split('T')[0];

        let queryMes = _supabase
            .from('fletes')
            .select('precio')
            .gte('fecha', primerDiaMes);

        if (razonSocial) {
            const rs = razonSocial.toUpperCase();
            if (rs === 'TAT') {
                queryMes = queryMes.or(`razon_social.eq.TAT,proveedor.eq.POLAR`);
            } else {
                queryMes = queryMes.eq('razon_social', 'TYM');
            }
        }

        const { data: fletesDelMes, error: e2 } = await queryMes;
        if (e2) throw e2;

        const ingresosMes = fletesDelMes?.reduce((sum, f) => sum + parseFloat(f.precio || 0), 0) || 0;

        let queryVehiculos = _supabase
            .from('vehiculos')
            .select('*', { count: 'exact', head: true })
            .eq('activo', true);

        if (razonSocial) queryVehiculos = queryVehiculos.eq('razon_social', razonSocial.toUpperCase());

        const { count: vehiculosActivos, error: e3 } = await queryVehiculos;
        if (e3) throw e3;

        return {
            totalFletes: totalFletes || 0,
            ingresosMes: ingresosMes,
            vehiculosActivos: vehiculosActivos || 0
        };
    } catch (error) {
        console.error('❌ Error al obtener KPIs de Supabase:', error);
        throw error; // Propagar para que el dashboard lo detecte
    }
}

/**
 * Obtener estadísticas para gráficos (Filtrado por Empresa)
 * @returns {Promise<object>}
 */
async function obtenerEstadisticas() {
    try {
        const razonSocial = await _getRazonSocialUsuario();

        let query = _supabase
            .from('fletes')
            .select('zona, precio, fecha, proveedor');

        // Filtrar por empresa (AISLAMIENTO ESTRICTO)
        if (razonSocial) {
            const rs = razonSocial.toUpperCase();
            if (rs === 'TAT') {
                query = query.or(`razon_social.eq.TAT,proveedor.eq.POLAR`);
            } else {
                query = query.eq('razon_social', 'TYM');
            }
        } else {
            query = query.eq('razon_social', 'NINGUNA');
        }

        const { data: fletes } = await query;

        if (!fletes) return { zonas: {}, ingresosPorMes: {} };

        // Agrupar por zona (Conteo y Valor)
        const zonas = {};
        const valoresZonas = {};
        // Agrupar ingresos por mes y por día
        const ingresosPorMes = {};
        const ingresosPorDia = {};

        fletes.forEach(f => {
            // Stats por Zona
            zonas[f.zona] = (zonas[f.zona] || 0) + 1;
            valoresZonas[f.zona] = (valoresZonas[f.zona] || 0) + parseFloat(f.precio || 0);

            // Stats del Mes (YYYY-MM)
            const mes = f.fecha.substring(0, 7);
            ingresosPorMes[mes] = (ingresosPorMes[mes] || 0) + parseFloat(f.precio || 0);

            // Stats por Día (YYYY-MM-DD) para Gráfico de Barras
            const dia = f.fecha; // Ya viene como YYYY-MM-DD
            ingresosPorDia[dia] = (ingresosPorDia[dia] || 0) + parseFloat(f.precio || 0);
        });

        return { zonas, ingresosPorMes, valoresZonas, ingresosPorDia };
    } catch (error) {
        console.error('Error al obtener estadísticas:', error);
        return { zonas: {}, ingresosPorMes: {}, valoresZonas: {}, ingresosPorDia: {} };
    }
}

// ==========================================================
// ⚡ FUNCIONES OPTIMIZADAS (RPC)
// ==========================================================

/**
 * Obtener TODOS los datos del dashboard en una sola petición al servidor
 * @returns {Promise<object>}
 */
async function obtenerDatosDashboard() {
    try {
        const razonSocial = await _getRazonSocialUsuario();

        // Llamar a la función SQL que creamos
        const { data, error } = await _supabase.rpc('obtener_kpis_dashboard', {
            filtros: { razon_social: razonSocial }
        });

        if (error) throw error;

        // Si no hay datos (ej. usuario nuevo), devolver estructura vacía segura
        if (!data) {
            return {
                totalFletes: 0,
                ingresosMes: 0,
                vehiculosActivos: 0,
                zonas: {},
                ingresosPorDia: {}
            };
        }

        return data; // Ya tiene la estructura correcta del JSON SQL
    } catch (error) {
        console.error('Error al obtener datos del dashboard (RPC):', error);
        // Fallback: Si falla el RPC (ej. no creado), intentar método antiguo o devolver ceros
        return { totalFletes: 0, ingresosMes: 0, vehiculosActivos: 0, zonas: {}, ingresosPorDia: {} };
    }
}

// ==========================================================
// 🔄 SUSCRIPCIONES EN TIEMPO REAL
// ==========================================================

/**
 * Suscribirse a cambios en tiempo real
 * @param {string} tabla - Nombre de la tabla ('fletes', 'vehiculos')
 * @param {function} callback - Función a ejecutar cuando hay cambios
 * @returns {object} Subscription object
 */
function suscribirseACambios(tabla, callback) {
    return _supabase
        .channel(`public:${tabla}`)
        .on('postgres_changes',
            { event: '*', schema: 'public', table: tabla },
            callback
        )
        .subscribe();
}

// Exportar funciones de manera estructurada para app.js y otros scripts
const SupabaseClientAPI = {
    supabase: _supabase,
    // Módulo de Autenticación
    auth: {
        registrar: registrarUsuario,
        login: iniciarSesion,
        logout: cerrarSesion,
        getSession: obtenerSesionActual
    },
    // Módulo de Vehículos
    vehiculos: {
        getAll: obtenerVehiculos,
        getByPlaca: buscarVehiculoPorPlaca,
        create: crearVehiculo,
        importar: importarVehiculos,
        update: actualizarVehiculo,
        delete: eliminarVehiculo
    },
    // Módulo de Fletes
    fletes: {
        getAll: obtenerFletes,
        create: crearFlete,
        update: actualizarFlete,
        delete: eliminarFleteDB,
        deleteAll: eliminarTodosLosFletesDB,
        getStats: obtenerKPIs,
        getEstadisticas: obtenerEstadisticas,
        getDashboardData: obtenerDatosDashboard
    },
    // Utilidades
    suscribirse: suscribirseACambios
};

// Hacerlo disponible globalmente con ambos nombres para evitar errores
window.supabaseClient = SupabaseClientAPI;
window.SupabaseClient = SupabaseClientAPI;

// Aliases para compatibilidad con app.js e index.html
window.supabaseClient.iniciarSesion = iniciarSesion;
window.supabaseClient.registrarUsuario = registrarUsuario;
window.supabaseClient.crearVehiculo = crearVehiculo;
window.supabaseClient.importarVehiculos = importarVehiculos;
window.supabaseClient.crearFlete = crearFlete;
window.supabaseClient.buscarVehiculoPorPlaca = buscarVehiculoPorPlaca;
window.supabaseClient.obtenerSesionActual = obtenerSesionActual;
window.supabaseClient.cerrarSesion = cerrarSesion;

// ==========================================================
// 📋 MÓDULO DE PLANILLAS
// ==========================================================

/**
 * Obtener planillas con sus totales de facturas
 * @param {object} filtros - { estado, fecha, proveedor, busqueda }
 */
async function obtenerPlanillas(filtros = {}) {
    try {
        const razonSocial = window.PG_RAZON_SOCIAL_OVERRIDE || await _getRazonSocialUsuario();
        let query = _supabase
            .from('planillas')
            .select(`*, planilla_facturas(id, no_factura, valor_bruto, valor_factura, valor_total, asignada, zona, fecha_entrega)`)
            .order('fecha', { ascending: false })
            .order('created_at', { ascending: false });

        if (razonSocial) query = query.eq('razon_social', razonSocial.toUpperCase());
        if (filtros.estado) query = query.eq('estado', filtros.estado);
        if (filtros.fecha) query = query.eq('fecha', filtros.fecha);
        if (filtros.proveedor) query = query.eq('proveedor', filtros.proveedor);
        if (filtros.busqueda) {
            const q = `%${filtros.busqueda}%`;
            query = query.or(`no_planilla.ilike.${q},placa.ilike.${q},conductor.ilike.${q},zona.ilike.${q}`);
        }

        const { data, error } = await query;
        if (error) throw error;
        return { success: true, data: data || [] };
    } catch (error) {
        console.error('Error al obtener planillas:', error);
        return { success: false, data: [], error: error.message };
    }
}

/**
 * Crear planilla con sus facturas (bulk insert desde Excel)
 * @param {object} planillaData - Datos de la cabecera
 * @param {Array}  facturas     - Array de { no_factura, fecha_entrega, zona, valor_bruto, valor_factura, valor_total }
 */
async function crearPlanillaConFacturas(planillaData, facturas = []) {
    try {
        const { data: sessionData } = await _supabase.auth.getSession();
        const userId = sessionData?.session?.user?.id;
        const razonSocial = window.PG_RAZON_SOCIAL_OVERRIDE || await _getRazonSocialUsuario() || 'TYM';

        // 1. Insertar cabecera
        const { data: planilla, error: errP } = await _supabase
            .from('planillas')
            .insert([{
                ...planillaData,
                razon_social: razonSocial,
                created_by: userId,
                total_facturas: facturas.length,
                valor_bruto_total:   facturas.reduce((s, f) => s + (parseFloat(f.valor_bruto)   || 0), 0),
                valor_factura_total: facturas.reduce((s, f) => s + (parseFloat(f.valor_factura) || 0), 0),
                valor_total:         facturas.reduce((s, f) => s + (parseFloat(f.valor_total)   || 0), 0),
            }])
            .select()
            .single();

        if (errP) throw errP;

        // 2. Insertar facturas si las hay
        if (facturas.length > 0) {
            const rowsFacturas = facturas.map(f => ({
                planilla_id:   planilla.id,
                no_factura:    String(f.no_factura),
                fecha_entrega: f.fecha_entrega || planillaData.fecha,
                zona:          f.zona || planillaData.zona || null,
                valor_bruto:   parseFloat(f.valor_bruto)   || 0,
                valor_factura: parseFloat(f.valor_factura) || 0,
                valor_total:   parseFloat(f.valor_total)   || 0,
                asignada:      true,
                razon_social:  razonSocial,
            }));

            const { error: errF } = await _supabase.from('planilla_facturas').insert(rowsFacturas);
            if (errF) throw errF;
        }

        return { success: true, data: planilla };
    } catch (error) {
        console.error('Error al crear planilla:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Actualizar estado de una planilla
 * @param {string} planillaId
 * @param {string} nuevoEstado - TRANSITORIA | PROGRAMADA | DESPACHADA | CUADRADA
 * @param {object} extraData   - Campos adicionales a actualizar (ej. placa, conductor)
 */
async function actualizarEstadoPlanilla(planillaId, nuevoEstado, extraData = {}) {
    try {
        const { error } = await _supabase
            .from('planillas')
            .update({ estado: nuevoEstado, ...extraData })
            .eq('id', planillaId);
        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al actualizar planilla:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Asignar / desasignar una factura de su planilla
 * @param {string}  facturaId
 * @param {boolean} asignada - true = asignada, false = suelta
 */
async function toggleAsignacionFactura(facturaId, asignada) {
    try {
        const { error } = await _supabase
            .from('planilla_facturas')
            .update({ asignada })
            .eq('id', facturaId);
        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al toggle factura:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Asignar / desasignar múltiples facturas en lote
 * @param {string[]} facturaIds
 * @param {boolean}  asignada
 */
async function toggleFacturasBatch(facturaIds, asignada) {
    try {
        if (!facturaIds || !facturaIds.length) return { success: true };
        const { error } = await _supabase
            .from('planilla_facturas')
            .update({ asignada })
            .in('id', facturaIds);
        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al toggle facturas en lote:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Obtener facturas sueltas (desasignadas) de una empresa
 */
async function obtenerFacturasSueltas(filtros = {}) {
    try {
        const razonSocial = window.PG_RAZON_SOCIAL_OVERRIDE || await _getRazonSocialUsuario();
        let query = _supabase
            .from('planilla_facturas')
            // LEFT JOIN: trae todas las facturas sueltas, incluidas las huérfanas (sin planilla).
            // Cuando se filtra por proveedor, el JOIN filtra en la DB sin descartar las huérfanas.
            .select('*, planilla:planillas(no_planilla, fecha, zona, proveedor)')
            .eq('asignada', false)
            .order('created_at', { ascending: false });

        if (razonSocial)   query = query.eq('razon_social', razonSocial.toUpperCase());
        if (filtros.fecha) query = query.eq('fecha_entrega', filtros.fecha);

        // Filtro de proveedor: se aplica sobre el JOIN en la DB para no traer filas innecesarias.
        // Solo se activa si se pasa el parámetro (no afecta a los llamados sin proveedor).
        if (filtros.proveedor) {
            query = query.eq('planilla.proveedor', filtros.proveedor.toUpperCase());
        }

        const { data, error } = await query;
        if (error) throw error;
        return { success: true, data: data || [] };
    } catch (error) {
        console.error('Error al obtener facturas sueltas:', error);
        return { success: false, data: [], error: error.message };
    }
}

/**
 * Eliminar una planilla y todas sus facturas (CASCADE en DB)
 */
async function eliminarPlanilla(planillaId) {
    try {
        const { error } = await _supabase.from('planillas').delete().eq('id', planillaId);
        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al eliminar planilla:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Obtener conteo de planillas por estado (para KPIs de cajera)
 */
async function obtenerKPIPlanillas() {
    try {
        const razonSocial = await _getRazonSocialUsuario();
        const estados = ['TRANSITORIA', 'PROGRAMADA', 'DESPACHADA', 'CUADRADA'];
        const counts = {};

        for (const estado of estados) {
            let q = _supabase.from('planillas').select('*', { count: 'exact', head: true }).eq('estado', estado);
            if (razonSocial) q = q.eq('razon_social', razonSocial.toUpperCase());
            const { count } = await q;
            counts[estado] = count || 0;
        }
        return { success: true, data: counts };
    } catch (error) {
        console.error('Error KPI planillas:', error);
        return { success: false, data: {} };
    }
}

// Agregar al objeto SupabaseClientAPI
/**
 * Mover facturas sueltas de una planilla a otra nueva
 * Actualiza planilla_id + marca asignada = true en lote
 */
async function moverFacturasAPlanilla(facturaIds, nuevaPlanillaId) {
    try {
        if (!facturaIds || !facturaIds.length) return { success: true };
        const { error } = await _supabase
            .from('planilla_facturas')
            .update({ planilla_id: nuevaPlanillaId, asignada: true })
            .in('id', facturaIds);
        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al mover facturas:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Recalcular y actualizar los totales de una planilla
 * según las facturas que actualmente tiene asignadas
 */
async function actualizarTotalesPlanilla(planillaId, facturas) {
    try {
        const total_facturas      = facturas.length;
        const valor_bruto_total   = facturas.reduce((s, f) => s + (parseFloat(f.valor_bruto)   || 0), 0);
        const valor_factura_total = facturas.reduce((s, f) => s + (parseFloat(f.valor_factura) || 0), 0);
        const valor_total         = facturas.reduce((s, f) => s + (parseFloat(f.valor_total)   || 0), 0);

        const { error } = await _supabase
            .from('planillas')
            .update({ total_facturas, valor_bruto_total, valor_factura_total, valor_total })
            .eq('id', planillaId);
        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al actualizar totales planilla:', error);
        return { success: false, error: error.message };
    }
}

SupabaseClientAPI.planillas = {
    getAll:               obtenerPlanillas,
    create:               crearPlanillaConFacturas,
    updateEstado:         actualizarEstadoPlanilla,
    toggleFactura:        toggleAsignacionFactura,
    toggleFacturasBatch:  toggleFacturasBatch,
    getFacturasSueltas:   obtenerFacturasSueltas,
    delete:               eliminarPlanilla,
    getKPIs:              obtenerKPIPlanillas,
    moverFacturas:        moverFacturasAPlanilla,
    updateTotales:        actualizarTotalesPlanilla,
};

// Actualizar aliases globales
window.supabaseClient  = SupabaseClientAPI;
window.SupabaseClient  = SupabaseClientAPI;

// ==========================================================
// 📋 MÓDULO DE PROGRAMACIONES (pendientes de aprobación admin)
// ==========================================================

/**
 * Crear una programación pendiente (NO crea flete, espera aprobación del admin)
 */
async function crearProgramacion(data) {
    try {
        const { data: sessionData } = await _supabase.auth.getSession();
        const userId      = sessionData?.session?.user?.id;
        const razonSocial = await _getRazonSocialUsuario() || 'TYM';
        const userName    = await _getNombreUsuario()      || 'Programador';

        const { data: prog, error } = await _supabase
            .from('programaciones')
            .insert([{
                ...data,
                estado:              'PENDIENTE',
                razon_social:        razonSocial,
                programado_por:      userName,
                programado_por_id:   userId,
            }])
            .select()
            .single();

        if (error) throw error;
        return { success: true, data: prog };
    } catch (error) {
        console.error('Error al crear programación:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Obtener programaciones filtradas por estado / fecha / empresa
 */
async function obtenerProgramaciones(filtros = {}) {
    try {
        const razonSocial = await _getRazonSocialUsuario();

        let query = _supabase
            .from('programaciones')
            .select('*')
            .order('created_at', { ascending: false });

        if (razonSocial) query = query.eq('razon_social', razonSocial.toUpperCase());
        if (filtros.estado)  query = query.eq('estado',  filtros.estado);
        if (filtros.fecha)   query = query.eq('fecha',   filtros.fecha);
        if (filtros.placa)   query = query.ilike('placa', `%${filtros.placa}%`);
        if (filtros.proveedor) query = query.eq('proveedor', filtros.proveedor);

        const { data, error } = await query;
        if (error) throw error;
        return { success: true, data: data || [] };
    } catch (error) {
        console.error('Error al obtener programaciones:', error);
        return { success: false, data: [], error: error.message };
    }
}

/**
 * Aprobar una programación → crea el flete real en la tabla `fletes`
 * Retorna el flete creado
 */
async function aprobarProgramacion(programacionId) {
    try {
        const { data: sessionData } = await _supabase.auth.getSession();
        const userId   = sessionData?.session?.user?.id;
        const userName = await _getNombreUsuario() || 'Admin';
        const rs       = await _getRazonSocialUsuario() || 'TYM';

        // 1. Obtener la programación
        const { data: prog, error: eGet } = await _supabase
            .from('programaciones')
            .select('*')
            .eq('id', programacionId)
            .single();
        if (eGet) throw eGet;
        if (!prog) throw new Error('Programación no encontrada');
        if (prog.estado !== 'PENDIENTE') throw new Error(`La programación ya está ${prog.estado}`);

        // 1b. Validar que el vehículo exista y tenga documentación completa en la plataforma
        const { data: vehCheck } = await _supabase
            .from('vehiculos')
            .select('id, placa, documentacion_completa, estado_vehiculo, activo')
            .eq('placa', (prog.placa || '').toUpperCase().replace(/[\s-]/g, ''))
            .eq('razon_social', rs)
            .maybeSingle();

        if (!vehCheck) {
            throw new Error(`El vehículo ${prog.placa} no está registrado en ${rs}.`);
        }
        if (vehCheck.documentacion_completa === false) {
            throw new Error(`El vehículo ${prog.placa} es nuevo o cambió de dueño y no tiene la documentación completa en la plataforma. Gestión Humana debe actualizar sus datos y documentación.`);
        }

        // 2. Crear el flete en la tabla fletes
        const fletePayload = {
            placa:                      prog.placa,
            contratista:                prog.contratista,
            proveedor:                  prog.proveedor,
            zona:                       prog.zona,
            dia:                        prog.dia,
            fecha:                      prog.fecha,
            poblacion:                  prog.poblacion,
            auxiliares:                 prog.auxiliares,
            no_auxiliares:              prog.no_auxiliares,
            no_pedidos:                 prog.no_pedidos,
            valor_ruta:                 prog.valor_ruta,
            no_planilla:                prog.no_planilla,
            facturas_adicionales:       prog.facturas_seleccionadas,
            valor_adicional_negociacion: prog.valor_adicional_negociacion,
            razon_adicional_negociacion: prog.razon_adicional_negociacion,
            precio:                     prog.precio,
            adicionales:                prog.adicionales || 'No',
            razon_social:               rs,
            user_id:                    userId,
        };

        const { data: flete, error: eFlete } = await _supabase
            .from('fletes')
            .insert([fletePayload])
            .select()
            .single();
        if (eFlete) throw eFlete;

        // 3. Marcar la programación como APROBADA y guardar referencia al flete
        const { error: eUpd } = await _supabase
            .from('programaciones')
            .update({
                estado:          'APROBADA',
                flete_id:        flete.id,
                revisado_por:    userName,
                revisado_por_id: userId,
                fecha_revision:  new Date().toISOString(),
            })
            .eq('id', programacionId);
        if (eUpd) throw eUpd;

        // 4. Actualizar TODAS las planillas del flete a DESPACHADA
        // Al aprobar la programación el flete queda confirmado y listo para cuadre de caja.
        // Primero construir la lista de IDs: usar planillas_ids (CSV) si existe,
        // y caer de vuelta a planilla_id para compatibilidad con registros viejos.
        const planillasIdsRaw = prog.planillas_ids || (prog.planilla_id ? prog.planilla_id : null);
        const planillasIdsList = planillasIdsRaw
            ? planillasIdsRaw.split(',').map(s => s.trim()).filter(Boolean)
            : [];

        if (planillasIdsList.length > 0) {
            await _supabase
                .from('planillas')
                .update({
                    estado:             'DESPACHADA',
                    placa:              prog.placa,
                    conductor:          prog.contratista,
                    fecha_programacion: prog.fecha,
                    programado_por:     userName,
                })
                .in('id', planillasIdsList);

            // Marcar facturas deseleccionadas como asignada=false
            if (prog.facturas_deseleccionadas) {
                const ids = prog.facturas_deseleccionadas.split(',').map(s => s.trim()).filter(Boolean);
                if (ids.length > 0) {
                    await _supabase
                        .from('planilla_facturas')
                        .update({ asignada: false })
                        .in('id', ids);
                }
            }
        }

        return { success: true, data: flete };
    } catch (error) {
        console.error('Error al aprobar programación:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Rechazar una programación con motivo
 */
async function rechazarProgramacion(programacionId, motivo) {
    try {
        const { data: sessionData } = await _supabase.auth.getSession();
        const userId   = sessionData?.session?.user?.id;
        const userName = await _getNombreUsuario() || 'Admin';

        const { error } = await _supabase
            .from('programaciones')
            .update({
                estado:          'RECHAZADA',
                motivo_rechazo:  motivo || 'Sin motivo',
                revisado_por:    userName,
                revisado_por_id: userId,
                fecha_revision:  new Date().toISOString(),
            })
            .eq('id', programacionId);

        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al rechazar programación:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Contar programaciones PENDIENTES (para badge en el nav)
 */
async function contarProgramacionesPendientes() {
    try {
        const razonSocial = await _getRazonSocialUsuario();
        let q = _supabase
            .from('programaciones')
            .select('*', { count: 'exact', head: true })
            .eq('estado', 'PENDIENTE');
        if (razonSocial) q = q.eq('razon_social', razonSocial.toUpperCase());
        const { count } = await q;
        return count || 0;
    } catch { return 0; }
}

/** Helper: obtener nombre del usuario actual */
async function _getNombreUsuario() {
    try {
        const { data: sessionData } = await _supabase.auth.getSession();
        const userId = sessionData?.session?.user?.id;
        if (!userId) return null;
        const { data } = await _supabase
            .from('usuarios').select('nombre').eq('id', userId).single();
        return data?.nombre || null;
    } catch { return null; }
}

// Exponer en el objeto global
SupabaseClientAPI.programaciones = {
    create:          crearProgramacion,
    getAll:          obtenerProgramaciones,
    aprobar:         aprobarProgramacion,
    rechazar:        rechazarProgramacion,
    countPendientes: contarProgramacionesPendientes,
};

// Actualizar alias globales
window.supabaseClient = SupabaseClientAPI;
window.SupabaseClient = SupabaseClientAPI;

// ==========================================================
// ✏️  EDICIÓN DE PROGRAMACIONES (rol aprobador)
// ==========================================================

/**
 * Actualizar campos de una programación PENDIENTE antes de aprobarla
 */
async function actualizarProgramacion(programacionId, cambios) {
    try {
        const { error } = await _supabase
            .from('programaciones')
            .update({ ...cambios, updated_at: new Date().toISOString() })
            .eq('id', programacionId)
            .in('estado', ['PENDIENTE', 'RECHAZADA']); // permite editar PENDIENTE y RECHAZADA
        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al actualizar programación:', error);
        return { success: false, error: error.message };
    }
}

/**
 * Eliminar una programación PENDIENTE o RECHAZADA y restaurar facturas
 */
async function eliminarProgramacion(programacionId) {
    try {
        const { data: prog, error: eGet } = await _supabase
            .from('programaciones')
            .select('*')
            .eq('id', programacionId)
            .single();

        if (eGet) throw eGet;
        if (!prog) throw new Error('Programación no encontrada');
        if (prog.estado === 'APROBADA') {
            throw new Error('No se puede eliminar una programación que ya ha sido APROBADA.');
        }

        // Restaurar asignada=true en las facturas que se habían liberado
        if (prog.facturas_deseleccionadas) {
            const ids = prog.facturas_deseleccionadas.split(',').map(s => s.trim()).filter(Boolean);
            if (ids.length > 0) {
                await _supabase
                    .from('planilla_facturas')
                    .update({ asignada: true })
                    .in('id', ids);
            }
        }

        const { error } = await _supabase
            .from('programaciones')
            .delete()
            .eq('id', programacionId)
            .in('estado', ['PENDIENTE', 'RECHAZADA']);

        if (error) throw error;
        return { success: true };
    } catch (error) {
        console.error('Error al eliminar programación:', error);
        return { success: false, error: error.message };
    }
}

// Agregar al objeto global
SupabaseClientAPI.programaciones.actualizar = actualizarProgramacion;
SupabaseClientAPI.programaciones.eliminar   = eliminarProgramacion;

// ==========================================================
// 📄 DOCUMENTACIÓN Y TRASPASO DE DUEÑOS DE VEHÍCULOS
// ==========================================================
SupabaseClientAPI.vehiculos.validarDocumentacion = function (vehiculo) {
    if (!vehiculo) {
        return { ok: false, motivo: 'El vehículo no está registrado en la plataforma.' };
    }
    if (vehiculo.documentacion_completa === false) {
        return {
            ok: false,
            motivo: `La placa ${vehiculo.placa} no tiene la documentación completa en la plataforma (placa nueva o cambio de dueño). Gestión Humana debe actualizar los datos y cargar la documentación.`
        };
    }
    return { ok: true, motivo: '' };
};

SupabaseClientAPI.vehiculos.subirDocumento = async function (placa, tipoDoc, file) {
    try {
        const cleanPlaca = (placa || '').toUpperCase().replace(/[\s-]/g, '');
        const ext = (file.name.split('.').pop() || 'pdf').toLowerCase();
        const path = `${cleanPlaca}/${tipoDoc}_${Date.now()}.${ext}`;
        const { error: upErr } = await _supabase.storage
            .from('vehiculos-docs')
            .upload(path, file, { upsert: true });
        if (upErr) throw upErr;

        const { data: pubData } = _supabase.storage
            .from('vehiculos-docs')
            .getPublicUrl(path);
        return { success: true, url: pubData?.publicUrl || path };
    } catch (error) {
        console.error('Error al subir documento de vehículo:', error);
        return { success: false, error: error.message };
    }
};

SupabaseClientAPI.vehiculos.registrarTraspaso = async function (vehiculoId, datosTraspaso) {
    try {
        const { data: sessionData } = await _supabase.auth.getSession();
        const userName = await _getNombreUsuario() || 'Gestión Humana';

        const { data: actual, error: eGet } = await _supabase
            .from('vehiculos')
            .select('*')
            .eq('id', vehiculoId)
            .single();
        if (eGet) throw eGet;

        // 1. Guardar historial del dueño anterior -> nuevo dueño
        const { error: eHist } = await _supabase
            .from('vehiculos_historial_duenos')
            .insert([{
                vehiculo_id:     vehiculoId,
                placa:           actual.placa,
                dueno_anterior:  actual.contratista || actual.titular_contrato || 'Sin registro',
                doc_anterior:    actual.doc_contratista || 'Sin registro',
                dueno_nuevo:     datosTraspaso.contratista,
                doc_nuevo:       datosTraspaso.doc_contratista,
                conductor_nuevo: datosTraspaso.conductor || actual.conductor,
                observaciones:   datosTraspaso.observaciones || 'Venta / Cambio de dueño',
                registrado_por:  userName
            }]);
        if (eHist) throw eHist;

        // 2. Actualizar vehículo con nuevos datos y estado documental
        const updatePayload = {
            contratista:                      datosTraspaso.contratista,
            doc_contratista:                  datosTraspaso.doc_contratista,
            titular_contrato:                 datosTraspaso.titular_contrato || datosTraspaso.contratista,
            conductor:                        datosTraspaso.conductor || actual.conductor,
            cedula_conductor:                 datosTraspaso.cedula_conductor || actual.cedula_conductor,
            telefono_conductor:               datosTraspaso.telefono_conductor || actual.telefono_conductor,
            documentacion_completa:           !!datosTraspaso.documentacion_completa,
            fecha_actualizacion_docs:         datosTraspaso.documentacion_completa ? new Date().toISOString() : null,
            docs_actualizado_por:             datosTraspaso.documentacion_completa ? userName : null
        };

        const { data: updated, error: eUpd } = await _supabase
            .from('vehiculos')
            .update(updatePayload)
            .eq('id', vehiculoId)
            .select()
            .single();
        if (eUpd) throw eUpd;

        return { success: true, data: updated };
    } catch (error) {
        console.error('Error al registrar traspaso de vehículo:', error);
        return { success: false, error: error.message };
    }
};

SupabaseClientAPI.vehiculos.obtenerHistorialDuenos = async function (vehiculoId) {
    try {
        const { data, error } = await _supabase
            .from('vehiculos_historial_duenos')
            .select('*')
            .eq('vehiculo_id', vehiculoId)
            .order('fecha_traspaso', { ascending: false });
        if (error) throw error;
        return { success: true, data: data || [] };
    } catch (error) {
        console.error('Error al obtener historial de dueños:', error);
        return { success: false, data: [], error: error.message };
    }
};

window.supabaseClient = SupabaseClientAPI;
window.SupabaseClient = SupabaseClientAPI;
