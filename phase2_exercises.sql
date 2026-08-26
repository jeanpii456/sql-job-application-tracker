-- SQL JOB APPLICATION TRACKER — PHASE 2
-- Resuelve cada ejercicio antes de abrir phase2_solutions.sql.
-- IMPORTANTE: los ejercicios 7 y 8 deben practicarse primero con ROLLBACK.

-- 1. REPORTE PRINCIPAL
-- Muestra solamente las ofertas reales (is_sample = 0) con:
-- job_bank_id, título, empresa, ciudad, salario máximo, estado de postulación
-- y cantidad de habilidades obligatorias.
-- Debe aparecer una fila por oferta, incluso si todavía no existe una postulación.
-- Ordena desde el salario máximo más alto hasta el más bajo.


-- 2. CLASIFICACIÓN SALARIAL CON CASE
-- Muestra título, salario máximo y una columna salary_level:
-- 'High' si salary_max >= 30,
-- 'Medium' si salary_max >= 25,
-- 'Entry' en cualquier otro caso.


-- 3. FECHAS
-- Para las ofertas reales, calcula cuántos días faltan entre la fecha actual
-- y la fecha límite. Usa JULIANDAY y muestra primero la fecha límite más cercana.


-- 4. FILTRAR GRUPOS CON HAVING
-- Muestra las ofertas que requieren al menos cuatro habilidades obligatorias.
-- Incluye título, empresa y cantidad de habilidades obligatorias.


-- 5. PUNTUACIÓN CON CTE
-- Crea una CTE que calcule la puntuación definida en la fase 1:
-- +2 por approved_lmia, +1 por pending_lmia,
-- +1 si experience_months = 0 y +1 si salary_min >= 23.
-- Muestra solamente las ofertas reales y ordénalas por puntuación y salario máximo.


-- 6. FUNCIÓN DE VENTANA
-- Asigna una posición a cada oferta según salary_max, de mayor a menor.
-- Usa RANK() o DENSE_RANK() y muestra posición, título, empresa y salario máximo.


-- 7. ACTUALIZACIÓN SEGURA
-- Dentro de una transacción, cambia una postulación real a 'submitted',
-- registra DATE('now') en applied_date y siete días después en follow_up_date.
-- Comprueba el resultado con SELECT y termina con ROLLBACK mientras practicas.
-- Solo usa COMMIT cuando hayas enviado realmente esa postulación.


-- 8. INSERTAR UNA NUEVA OFERTA REAL
-- Dentro de una transacción:
-- a) Inserta la empresa si todavía no existe.
-- b) Inserta una oferta real relacionada con esa empresa.
-- c) Registra la postulación inicialmente como 'planned'.
-- d) Comprueba las tres filas con SELECT.
-- e) Termina con ROLLBACK durante la primera prueba.
-- Usa datos de una oferta real; no inventes un estado migratorio del empleador.


-- 9. CONTROL DE CALIDAD DE DATOS
-- Encuentra ofertas reales a las que les falte cualquiera de estos datos:
-- job_bank_id, source_url, deadline, salary_min o salary_max.


-- 10. VISTA REUTILIZABLE
-- Crea una vista llamada real_opportunity_dashboard que incluya:
-- job_bank_id, título, empresa, ciudad, salary_min, salary_max,
-- foreign_worker_path, experience_months y stage.
-- Después consulta la vista ordenando por salary_max de mayor a menor.

