-- ============================================================
-- INSTRUCCIONES PARA CORREGIR EL ERROR DE DENUNCIAS
-- ============================================================
-- 
-- PROBLEMA: "new row violates row-level security policy for table denuncias"
-- CAUSA: La tabla "denuncias" tiene RLS activado pero no tiene políticas 
--        que permitan inserciones desde el rol "anon" (público).
--
-- PASOS:
-- 1. Ve a tu Dashboard de Supabase: https://supabase.com/dashboard
-- 2. Selecciona tu proyecto: ptxlzykwothhhwotjhkc
-- 3. Ve a "SQL Editor" en el menú lateral
-- 4. Copia y pega TODO este código y ejecútalo
-- ============================================================

-- Permitir que usuarios anónimos puedan INSERTAR denuncias
CREATE POLICY "Permitir inserción anónima de denuncias"
ON public.denuncias
FOR INSERT
TO anon
WITH CHECK (true);

-- Permitir que usuarios anónimos puedan LEER denuncias
CREATE POLICY "Permitir lectura anónima de denuncias"
ON public.denuncias
FOR SELECT
TO anon
USING (true);

-- Permitir que usuarios anónimos puedan ACTUALIZAR denuncias (para el panel de gestión)
CREATE POLICY "Permitir actualización anónima de denuncias"
ON public.denuncias
FOR UPDATE
TO anon
USING (true)
WITH CHECK (true);

-- Permitir que usuarios anónimos puedan ELIMINAR denuncias (para el panel de gestión)
CREATE POLICY "Permitir eliminación anónima de denuncias"
ON public.denuncias
FOR DELETE
TO anon
USING (true);

-- ============================================================
-- NOTA: Si ya existen políticas con estos nombres, primero elimínalas:
-- DROP POLICY IF EXISTS "Permitir inserción anónima de denuncias" ON public.denuncias;
-- DROP POLICY IF EXISTS "Permitir lectura anónima de denuncias" ON public.denuncias;
-- DROP POLICY IF EXISTS "Permitir actualización anónima de denuncias" ON public.denuncias;
-- DROP POLICY IF EXISTS "Permitir eliminación anónima de denuncias" ON public.denuncias;
-- ============================================================
