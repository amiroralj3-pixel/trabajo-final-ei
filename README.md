# Análisis de Cancelación de Clientes (Telco Customer Churn)

Proyecto final del curso **Fundamentos de Ciencia de Datos** (ISIL, 2026-20), desarrollado por Ramiro Alejandro Laura Hinostroza.

## Pregunta principal
¿Qué factores de contrato, antigüedad y cargos mensuales explican con mayor fuerza la cancelación (*churn*) de clientes en telecomunicaciones?

## Datos y limpieza
- **Fuente:** IBM Telco Customer Churn (Kaggle).
- **Limpieza en R (`tidyverse`):** de **7,043** registros iniciales a **7,032** registros limpios tras convertir `TotalCharges` a numérico, eliminar duplicados y descartar 11 valores faltantes (`NA`).
- **Hallazgo clave:** correlación de Pearson entre antigüedad (`tenure`) y cargos totales (`TotalCharges`) de **r = 0.8259**.

## Estructura del repositorio
- `index.html`: página web pública con resultados generados por código.
- `outputs/`: visualizaciones generadas con `ggplot2` (`grafico1_churn_contrato.png`, `grafico2_cargos_churn.png`, `grafico3_tenure_total.png`).
- `scripts/` y `data/` (si aplica): código de procesamiento y dataset de referencia.

## Página publicada
https://amiroralj3-pixel.github.io/trabajo-final-ei/
```[cite: 1, 2, 3, 12, 14]
