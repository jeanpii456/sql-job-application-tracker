# SQL Job Application Tracker — Phase 2

Esta fase convierte los ejercicios básicos en un pequeño proyecto de análisis de datos para portafolio.

## Objetivos

- Combinar varias tablas en un reporte útil.
- Trabajar con `CASE`, `HAVING`, fechas, CTE y funciones de ventana.
- Practicar cambios de datos dentro de transacciones seguras.
- Consultar SQLite desde Python.
- Exportar un reporte profesional a CSV.

## Antes de comenzar

1. Copia estos archivos dentro de tu carpeta original `sql-job-application-tracker`.
2. Conserva tu archivo actual `job_tracker.db`; no lo reemplaces.
3. En DB Browser, abre tu `job_tracker.db`.
4. Resuelve `phase2_exercises.sql` sin consultar primero las soluciones.

## Orden recomendado

1. Realiza el ejercicio 1 y verifica que aparezcan las dos ofertas reales.
2. Continúa con los ejercicios 2 al 6, uno por uno.
3. En los ejercicios 7 y 8 usa primero `ROLLBACK`, tal como se indica.
4. Resuelve los ejercicios 9 y 10.
5. Compara tus consultas con `phase2_solutions.sql`.
6. Ejecuta el reporte de Python.

## Ejecutar el reporte de Python

Abre PowerShell dentro de la carpeta del proyecto y ejecuta:

```powershell
python phase2_report.py
```

Para crear un archivo CSV:

```powershell
python phase2_report.py --export
```

El archivo se guardará como `reports/real_opportunities.csv`.

## Qué demuestra esta fase en el portafolio

- Diseño y consulta de una base de datos relacional SQLite.
- Consultas con múltiples `JOIN` y agregaciones.
- Análisis de salarios, fechas, habilidades y estados de postulación.
- Integración de SQL con Python.
- Exportación de resultados para análisis posterior.

