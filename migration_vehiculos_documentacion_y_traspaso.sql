-- ==========================================================
-- 🛠️ MIGRACIÓN: DOCUMENTACIÓN DE VEHÍCULOS, TRASPASO DE DUEÑO
--    Y ROL GESTIÓN HUMANA
-- ==========================================================
-- Ejecutar en Supabase SQL Editor.
-- Diseñado para ser 100% seguro y retrocompatible con los
-- vehículos y fletes existentes.

-- 1. Nuevas columnas de control documental en `vehiculos`
ALTER TABLE vehiculos
    ADD COLUMN IF NOT EXISTS documentacion_completa BOOLEAN NOT NULL DEFAULT FALSE,
    ADD COLUMN IF NOT EXISTS fecha_actualizacion_docs TIMESTAMPTZ,
    ADD COLUMN IF NOT EXISTS docs_actualizado_por TEXT,
    ADD COLUMN IF NOT EXISTS doc_url_soat TEXT,
    ADD COLUMN IF NOT EXISTS doc_url_tecnomecanica TEXT,
    ADD COLUMN IF NOT EXISTS doc_url_licencia_transito TEXT,
    ADD COLUMN IF NOT EXISTS doc_url_contrato TEXT;

COMMENT ON COLUMN vehiculos.documentacion_completa IS 'TRUE si el vehículo tiene su documentación registrada/vigente en la plataforma; FALSE en placas nuevas o tras cambio de dueño hasta que Gestión Humana actualice';
COMMENT ON COLUMN vehiculos.fecha_actualizacion_docs IS 'Última fecha de actualización o verificación de documentación';
COMMENT ON COLUMN vehiculos.docs_actualizado_por IS 'Usuario que verificó/actualizó la documentación';

-- 2. IMPORTANTE: Marcar vehículos YA EXISTENTES como documentacion_completa = TRUE
--    para no interrumpir la operación actual de la flota existente.
--    Las placas NUEVAS (por defecto FALSE) o las que cambien de dueño
--    quedarán bloqueadas hasta completar su documentación.
UPDATE vehiculos
SET documentacion_completa = TRUE
WHERE documentacion_completa = FALSE
  AND created_at < now();

-- 3. Tabla de historial de dueños / traspasos de vehículos
CREATE TABLE IF NOT EXISTS vehiculos_historial_duenos (
    id              UUID        PRIMARY KEY DEFAULT gen_random_uuid(),
    vehiculo_id     UUID        REFERENCES vehiculos(id) ON DELETE CASCADE,
    placa           TEXT        NOT NULL,
    dueno_anterior  TEXT,
    doc_anterior    TEXT,
    dueno_nuevo     TEXT        NOT NULL,
    doc_nuevo       TEXT        NOT NULL,
    conductor_nuevo TEXT,
    observaciones   TEXT,
    registrado_por  TEXT,
    fecha_traspaso  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_vhd_vehiculo_id ON vehiculos_historial_duenos (vehiculo_id);
CREATE INDEX IF NOT EXISTS idx_vhd_placa       ON vehiculos_historial_duenos (placa);

ALTER TABLE vehiculos_historial_duenos ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Lectura autenticada historial duenos" ON vehiculos_historial_duenos;
CREATE POLICY "Lectura autenticada historial duenos"
    ON vehiculos_historial_duenos FOR SELECT
    USING (auth.role() = 'authenticated');

DROP POLICY IF EXISTS "Escritura autenticada historial duenos" ON vehiculos_historial_duenos;
CREATE POLICY "Escritura autenticada historial duenos"
    ON vehiculos_historial_duenos FOR ALL
    USING (auth.role() = 'authenticated');

-- 4. Agregar rol 'gestion_humana' a la tabla `usuarios`
ALTER TABLE usuarios DROP CONSTRAINT IF EXISTS usuarios_rol_check;

ALTER TABLE usuarios
    ADD CONSTRAINT usuarios_rol_check
    CHECK (rol IN (
        'admin',
        'operario',
        'caja',
        'cargador',
        'cargador_alpina',
        'cargador_fleischmann',
        'programador',
        'cajera_plan',
        'aprobador',
        'gestion_humana'
    ));

-- 5. Bucket de Storage para adjuntar soportes documentales (opcional si ya existe)
INSERT INTO storage.buckets (id, name, public)
VALUES ('vehiculos-docs', 'vehiculos-docs', true)
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS "Lectura pública vehiculos-docs" ON storage.objects;
CREATE POLICY "Lectura pública vehiculos-docs"
    ON storage.objects FOR SELECT
    USING (bucket_id = 'vehiculos-docs');

DROP POLICY IF EXISTS "Subida autenticada vehiculos-docs" ON storage.objects;
CREATE POLICY "Subida autenticada vehiculos-docs"
    ON storage.objects FOR INSERT
    WITH CHECK (bucket_id = 'vehiculos-docs' AND auth.role() = 'authenticated');

DROP POLICY IF EXISTS "Actualización autenticada vehiculos-docs" ON storage.objects;
CREATE POLICY "Actualización autenticada vehiculos-docs"
    ON storage.objects FOR UPDATE
    USING (bucket_id = 'vehiculos-docs' AND auth.role() = 'authenticated');
