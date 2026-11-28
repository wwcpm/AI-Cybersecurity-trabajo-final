# Detección inteligente de eventos de ciberseguridad con MLflow
## 1. Introducción
El proyecto integra eventos de seguridad y activos tecnológicos para clasificar eventos potencialmente maliciosos mediante aprendizaje supervisado. Se desarrolla en Google Colab y se documenta en GitHub.
## 2. Marco teórico
Python y Pandas permiten manipular datos; SQLite y SQL permiten almacenar y consultar entidades relacionadas. Matplotlib genera gráficos estáticos, Bokeh gráficos interactivos y PyGWalker exploración visual. Scikit-learn implementa regresión logística, árboles de decisión y Random Forest. MLflow Tracking registra parámetros, métricas, artefactos y modelos por ejecución para facilitar la trazabilidad.
## 3. Descripción del dataset
Se utilizan 1500 eventos sintéticos en eventos.csv y 60 activos sintéticos en SQLite. Las entidades se relacionan mediante activo_id. El dataset integrado contiene 12 columnas, incluida la etiqueta malicioso. No contiene registros reales de una organización.
## 4. Desarrollo
1. Ejecutar crear.sql e insertar.sql mediante crear_base.py; consultar ambas entidades con SQL y Pandas.
2. Leer el CSV y los activos de SQLite, integrar mediante activo_id, validar unicidad, integridad y ausencia de nulos.
3. Derivar fuera_horario y kb_por_conexion; exportar dataset_final.csv.
4. Excluir identificadores y etiqueta de las entradas; separar 80/20 de forma estratificada con semilla 42. Ajustar codificación y escalado únicamente con entrenamiento.
5. Entrenar tres modelos y comparar métricas. El notebook registra una ejecución por modelo en MLflow, incluyendo hiperparámetros, matriz de confusión y modelo serializado.
### 4.1. Visualizaciones
Matplotlib: distribución de clases, proporción maliciosa por tipo de activo, matrices de confusión y comparación de métricas. Bokeh: dispersión interactiva de intentos fallidos y conexiones. PyGWalker: explorar conteo de eventos por tipo de activo y clase.
### 4.2. Resultados
Resultados calculados localmente con scikit-learn; el registro en MLflow y las visualizaciones interactivas deben verificarse en Colab.

| modelo              |   accuracy |   precision |   recall |     f1 |   roc_auc |
|:--------------------|-----------:|------------:|---------:|-------:|----------:|
| Logistic Regression |     0.6400 |      0.6928 |   0.6686 | 0.6805 |    0.7185 |
| Random Forest       |     0.6233 |      0.6725 |   0.6686 | 0.6706 |    0.6721 |
| Decision Tree       |     0.5933 |      0.6786 |   0.5523 | 0.6090 |    0.6226 |

El mayor F1 corresponde a Logistic Regression. La comparación usa el mismo conjunto de prueba para seleccionar el modelo, por lo que es exploratoria y no constituye validación final independiente.
## 5. Conclusiones
La integración de fuentes y el aprendizaje supervisado permiten construir una prueba de concepto reproducible. MLflow facilita la trazabilidad de experimentos. Los datos sintéticos y el rendimiento limitado impiden afirmar eficacia operativa; se requieren datos reales, validación temporal y evaluación independiente.
## 6. Bibliografía
- Python Software Foundation. SQLite3. https://docs.python.org/3/library/sqlite3.html
- Pandas. Documentation. https://pandas.pydata.org/docs/
- Scikit-learn. User guide. https://scikit-learn.org/stable/user_guide.html
- MLflow. Documentation. https://mlflow.org/docs/latest/
- Matplotlib. Documentation. https://matplotlib.org/stable/
- Bokeh. Documentation. https://docs.bokeh.org/
- PyGWalker. Repository. https://github.com/Kanaries/pygwalker
- Google Colab. https://colab.research.google.com/
