/* ==========================================================
   🚛 ALTA DE VEHÍCULO — JVM223 (ALPINA)
   Fecha: 2026-05-30
   ========================================================== */

/* Verificar si ya existe */
SELECT placa, conductor, razon_social, estado_vehiculo
FROM vehiculos
WHERE placa = 'JVM223';

/* Insertar solo si no existe */
INSERT INTO vehiculos (
    placa,
    razon_social,
    carroceria,
    capacidad,
    servicio,
    contrato,
    contratista,
    doc_contratista,
    conductor,
    cedula_conductor,
    titular_contrato,
    telefono_conductor,
    licencia_transito,
    soat_vencimiento,
    tecnomecanica_vencimiento,
    inspeccion_sanitaria_vencimiento,
    fumigacion_vencimiento,
    carnet_bpm_vencimiento,
    licencia_conduccion_vencimiento,
    examenes_medicos_vencimiento,
    arl_afiliacion,
    documentacion_completa,
    estado_vehiculo,
    activo
)
SELECT
    'JVM223',
    'ALPINA',
    'FURGON',
    '2300',
    'PUBLICO',
    'SI',
    'JOSE ORLANDO VASQUEZ OSORIO',
    '75147325',
    'JOSE WILMAR CARDONA GRISALES',
    '10038206176',
    'JOSE WILMAR CARDONA GRISALES',
    '3226336065',
    'CAMIONETA',
    '2027-10-07',
    '2027-10-05',
    '2027-03-03',
    '2027-03-30',
    '2027-03-04',
    '2028-04-01',
    NULL,       -- examenes_medicos_vencimiento: N/A → NULL
    'PDTE',     -- arl_afiliacion: pendiente
    TRUE,       -- Docs OK
    'activo',
    TRUE
WHERE NOT EXISTS (SELECT 1 FROM vehiculos WHERE placa = 'JVM223');

/* Confirmar el alta */
SELECT
    placa,
    razon_social,
    carroceria,
    conductor,
    estado_vehiculo,
    documentacion_completa
FROM vehiculos
WHERE placa = 'JVM223';
