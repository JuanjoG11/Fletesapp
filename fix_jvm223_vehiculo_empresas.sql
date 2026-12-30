/* ==========================================================
   🔧 FIX DEFINITIVO v2: JVM223 invisible en Flota y Documentación
   Causa raíz (confirmada por el error 23514):
   - La fila vieja tiene razon_social='ALPINA', valor que viola el
     CHECK vehiculos_razon_social_check (solo TYM/TAT son válidas).
     El CHECK es NOT VALID, por eso la fila vieja existe, pero
     CUALQUIER UPDATE sobre ella revalida la fila completa y falla.
   - Además la placa quedó guardada "sucia" (minúsculas o con espacio),
     por eso el frontend no la encuentra con eq('placa','JVM223').
   Por eso TODO cambio a la fila ALPINA debe hacerse en un solo UPDATE
   que corrija placa Y razon_social a la vez.
   Estrategia final: una fila JVM223 por empresa (TYM y TAT),
   permitido por UNIQUE (placa, razon_social), con la fila TYM activa
   (es la empresa de los 6.509 fletes proveedor='ALPINA').
   Ejecutar COMPLETO en el SQL Editor de Supabase.
   Si los pasos de INSERT fallan por "vehiculos_placa_key", correr antes
   historico_sql/fix_vehicle_constraint.sql y repetir desde ese paso.
   ========================================================== */

/* 0) Diagnóstico antes de tocar nada */
SELECT id, placa, razon_social, proveedor, conductor, estado_vehiculo, activo,
       documentacion_completa, soat_vencimiento
FROM vehiculos
WHERE upper(replace(replace(placa, ' ', ''), '-', '')) = 'JVM223';

/* 1) CORREGIR LA FILA INVÁLIDA EN UN SOLO UPDATE (placa + razon_social
      + activación). Este es el paso que evita el error 23514: nunca se
      actualiza la fila ALPINA sin cambiarle también la razon_social.
      Caso a: aún no existe fila TYM → esta fila pasa a ser la de TYM. */
UPDATE vehiculos
SET placa = 'JVM223',
    razon_social = 'TYM',
    estado_vehiculo = 'activo',
    activo = TRUE,
    documentacion_completa = COALESCE(documentacion_completa, TRUE),
    proveedor = COALESCE(proveedor, 'ALPINA')
WHERE upper(replace(replace(placa, ' ', ''), '-', '')) = 'JVM223'
  AND razon_social NOT IN ('TYM', 'TAT')
  AND NOT EXISTS (SELECT 1 FROM vehiculos
                  WHERE placa = 'JVM223' AND razon_social = 'TYM');

/* Caso b: ya existe fila TYM → la fila inválida pasa a TAT
      (si tampoco existe fila TAT). */
UPDATE vehiculos
SET placa = 'JVM223',
    razon_social = 'TAT',
    estado_vehiculo = 'activo',
    activo = TRUE,
    proveedor = COALESCE(proveedor, 'ALPINA')
WHERE upper(replace(replace(placa, ' ', ''), '-', '')) = 'JVM223'
  AND razon_social NOT IN ('TYM', 'TAT')
  AND NOT EXISTS (SELECT 1 FROM vehiculos
                  WHERE placa = 'JVM223' AND razon_social = 'TAT');

/* Caso c: ya existen filas TYM y TAT → la fila inválida se elimina. */
UPDATE vehiculos
SET estado_vehiculo = 'eliminado',
    activo = FALSE
WHERE placa = 'JVM223'
  AND razon_social NOT IN ('TYM', 'TAT');

/* 2) Normalizar la placa en las filas ya válidas (TYM/TAT),
      ahora sí se puede: su razon_social pasa el CHECK. */
UPDATE vehiculos
SET placa = 'JVM223'
WHERE upper(replace(replace(placa, ' ', ''), '-', '')) = 'JVM223'
  AND placa <> 'JVM223'
  AND razon_social IN ('TYM', 'TAT');

/* 3) Garantizar fila TYM copiando todos los datos (conductor,
      contratista, documentación, vencimientos, proveedor) de la
      fila JVM223 que ya exista */
INSERT INTO vehiculos (
    placa, razon_social, proveedor, carroceria, capacidad, servicio, contrato,
    contratista, doc_contratista, conductor, cedula_conductor,
    titular_contrato, telefono_conductor, licencia_transito,
    soat_vencimiento, tecnomecanica_vencimiento,
    inspeccion_sanitaria_vencimiento, fumigacion_vencimiento,
    carnet_bpm_vencimiento, licencia_conduccion_vencimiento,
    examenes_medicos_vencimiento, arl_afiliacion,
    documentacion_completa, fecha_actualizacion_docs, docs_actualizado_por,
    estado_vehiculo, activo
)
SELECT
    'JVM223', 'TYM', COALESCE(proveedor, 'ALPINA'), carroceria, capacidad, servicio, contrato,
    contratista, doc_contratista, conductor, cedula_conductor,
    titular_contrato, telefono_conductor, licencia_transito,
    soat_vencimiento, tecnomecanica_vencimiento,
    inspeccion_sanitaria_vencimiento, fumigacion_vencimiento,
    carnet_bpm_vencimiento, licencia_conduccion_vencimiento,
    examenes_medicos_vencimiento, arl_afiliacion,
    documentacion_completa, fecha_actualizacion_docs, docs_actualizado_por,
    'activo', TRUE
FROM vehiculos
WHERE placa = 'JVM223' AND razon_social <> 'TYM'
LIMIT 1
ON CONFLICT (placa, razon_social) DO NOTHING;

/* 4) Garantizar fila TAT con los mismos datos
      (solo tiene el flete FAMILIA del 2026-12-23 bajo TAT) */
INSERT INTO vehiculos (
    placa, razon_social, proveedor, carroceria, capacidad, servicio, contrato,
    contratista, doc_contratista, conductor, cedula_conductor,
    titular_contrato, telefono_conductor, licencia_transito,
    soat_vencimiento, tecnomecanica_vencimiento,
    inspeccion_sanitaria_vencimiento, fumigacion_vencimiento,
    carnet_bpm_vencimiento, licencia_conduccion_vencimiento,
    examenes_medicos_vencimiento, arl_afiliacion,
    documentacion_completa, fecha_actualizacion_docs, docs_actualizado_por,
    estado_vehiculo, activo
)
SELECT
    'JVM223', 'TAT', COALESCE(proveedor, 'ALPINA'), carroceria, capacidad, servicio, contrato,
    contratista, doc_contratista, conductor, cedula_conductor,
    titular_contrato, telefono_conductor, licencia_transito,
    soat_vencimiento, tecnomecanica_vencimiento,
    inspeccion_sanitaria_vencimiento, fumigacion_vencimiento,
    carnet_bpm_vencimiento, licencia_conduccion_vencimiento,
    examenes_medicos_vencimiento, arl_afiliacion,
    documentacion_completa, fecha_actualizacion_docs, docs_actualizado_por,
    'activo', TRUE
FROM vehiculos
WHERE placa = 'JVM223' AND razon_social <> 'TAT'
LIMIT 1
ON CONFLICT (placa, razon_social) DO NOTHING;

/* 5) Activación final de la fila TYM (la de los fletes de Alpina) */
UPDATE vehiculos
SET estado_vehiculo = 'activo',
    activo = TRUE,
    documentacion_completa = COALESCE(documentacion_completa, TRUE)
WHERE placa = 'JVM223' AND razon_social = 'TYM';

UPDATE vehiculos
SET estado_vehiculo = 'activo',
    activo = TRUE
WHERE placa = 'JVM223' AND razon_social = 'TAT';

/* 6) Re-apuntar los fletes de JVM223 al vehiculo_id de su propia
      empresa (los de Alpina, razon_social TYM → fila TYM;
      el FAMILIA TAT → fila TAT) */
UPDATE fletes f
SET vehiculo_id = v.id
FROM vehiculos v
WHERE v.placa = 'JVM223'
  AND v.razon_social = f.razon_social
  AND f.vehiculo_id IN (SELECT id FROM vehiculos WHERE placa = 'JVM223')
  AND f.vehiculo_id <> v.id;

/* 7) Confirmación: deben existir dos filas (TYM y TAT), ambas activas,
      y la fila TYM debe concentrar los fletes de Alpina */
SELECT id, placa, razon_social, proveedor, conductor, estado_vehiculo, activo,
       documentacion_completa
FROM vehiculos
WHERE placa = 'JVM223'
ORDER BY razon_social;

SELECT f.razon_social, f.proveedor, count(*) AS fletes,
       min(f.fecha) AS primero, max(f.fecha) AS ultimo
FROM fletes f
JOIN vehiculos v ON v.id = f.vehiculo_id
WHERE v.placa = 'JVM223'
GROUP BY f.razon_social, f.proveedor
ORDER BY 1, 2;
