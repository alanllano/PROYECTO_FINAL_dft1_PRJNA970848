# Reporte técnico del BioProject PRJNA970848: células DFT1 1426 de *Sarcophilus harrisii* tratadas con catelicidinas

Proyecto elaborado con R y Quarto para realizar el análisis exploratorio y de control de calidad de cuatro corridas de RNA-Seq paired-end (`SRR24718793`, `SRR24718773`, `SRR24718785` y `SRR24718776`) en células de la enfermedad del tumor facial del demonio de Tasmania (línea DFT1 1426 de *Sarcophilus harrisii*, BioProject `PRJNA970848`). El repositorio reúne el código fuente en Quarto, el reporte renderizado, la metadata y sumas de verificación, los scripts de procesamiento y análisis, las tablas generadas, las figuras del reporte y las bitácoras de ejecución.

Programa: Licenciatura en Ciencias Genómicas.

## Integrantes

- Alan Llano
- Denisse García
- Azul Robles

Programa: Licenciatura en Ciencias Genómicas.

## Curso

- Materia: Bioinformática I
- Semestre: 3
- Fecha de entrega: 3/12/2026

## Abstract

Evaluamos si las catelicidinas de *Sarcophilus harrisii* son citotóxicas en células DFT1 usando cuatro corridas de RNA-Seq paired-end (PRJNA970848): un control (`SRR24718793`), una citotóxica (`SRR24718785`) y dos no citotóxicas (`SRR24718773` y `SRR24718776`, según la clasificación del artículo original). Medimos la calidad técnica de las lecturas con SeqKit y FastQC, las limpiamos con Trimmomatic y comparamos las métricas en R. Tras la limpieza, todas las corridas conservaron entre `94.43%` y `95.28%` de los pares iniciales (`42,413,894` pares limpios en `SRR24718776`, `37,405,147` en `SRR24718793`, `28,236,699` en `SRR24718773` y `27,010,488` en `SRR24718785`), con calidad `Q30` entre `94.68%` y `96.48%`, mayor contenido de `GC` en `SRR24718785` (`52.03%–52.72%`), los sesgos habituales de RNA-Seq en FastQC (*Per base sequence content*, *Sequence Duplication Levels*, *Kmer Content* y advertencia en *Sequence Length Distribution*) y una discrepancia de longitud entre secuencia y cadena de calidad registrada en `SRR24718773_2.fastq`. Sin cuantificación de expresión (como Salmon) ni réplicas biológicas suficientes por condición, en un entorno de clúster sin conexión a internet ni permisos de instalación, los resultados describen la calidad de los datos y no responden aún la pregunta biológica.

## Cómo abrir el reporte

- **Localmente:** abre el archivo `docs/index.html` directamente en cualquier navegador web o renderiza `reporte.qmd` desde RStudio o terminal.

## Reporte

Reporte renderizado: PONER EL LINK A GITHUB

## Archivos

| Archivo | Descripción |
|----|----|
| `README.md` | Documentación general del repositorio, reproducción, versiones y referencias. |
| `reporte.qmd` | Fuente del reporte técnico en Quarto. |
| `docs/index.html` | Reporte renderizado en HTML, publicado con GitHub Pages. |
| `datos/README.md` | Procedencia de los datos: accesiones, fecha de descarga, comandos y `md5sum`. |
| `datos/SraRunTable.csv` | Metadata de las 24 corridas, descargada del SRA Run Selector. |
| `datos/datos_md5_*.txt` | `md5sum` de los archivos `.sra`, FASTQ y del genoma. |
| `scripts/01_descarga.slurm` | Descarga las corridas con `prefetch` y el genoma con `datasets`. |
| `scripts/02_fastq.slurm` | Convierte a FASTQ con `fasterq-dump` las corridas seleccionadas. |
| `scripts/03_metadata.R` | Importa y valida la metadata y métricas, genera tablas y guarda figuras. |
| `tablas/metadata_limpia.csv` | Metadata limpia y descriptiva por corrida. |
| `tablas/resumen_por_grupo.csv` | Resumen de lecturas, retención, calidad y GC por condición experimental. |
| `figuras/` | Figuras finales del reporte (distribución, comparación y diagnóstico) y diagrama de flujo. |
| `logs/` | Salidas estándar y de error de los jobs de SLURM. |

## Cómo reproducir el reporte

1.  Clonar el repositorio y ubicarse en su carpeta principal (o abrir el proyecto en RStudio).
2.  En el clúster (entorno sin conexión a internet ni permisos de instalación), cargar los módulos y lanzar las descargas y conversiones (ver las versiones abajo), teniendo en cuenta que el análisis exploratorio se centra en las cuatro corridas `SRR24718793`, `SRR24718773`, `SRR24718785` y `SRR24718776` y no incluye cuantificación de expresión:

\`\`\`bash sbatch scripts/01_descarga.slurm sbatch scripts/02_fastq.slurm \## Cómo reproducir el reporte

1.  Clonar el repositorio y ubicarse en su carpeta principal (o abrir el proyecto en RStudio).

2.  En el clúster (entorno sin conexión a internet ni permisos de instalación), cargar los módulos y lanzar las descargas y conversiones (ver las versiones abajo), teniendo en cuenta que el análisis exploratorio se centra en las cuatro corridas `SRR24718793`, `SRR24718773`, `SRR24718785` y `SRR24718776` y no incluye cuantificación de expresión:

    \`\`\`bash sbatch scripts/01_descarga.slurm sbatch scripts/02_fastq.slurm

- Evaluar los FASTQ con FastQC (y revisar las métricas con SeqKit y la limpieza con Trimmomatic según corresponda).

- Instalar en R los paquetes `readr`, `dplyr`, `stringr` y `ggplot2` (además de `tidyverse` y `knitr` si se utilizan en las visualizaciones), y correr desde la raíz del proyecto:

  `Rscript scripts/03_metadata.R`

Renderizar el reporte con Quarto, guardando la salida como `docs/index.html`:

`quarto render reporte.qmd`

## Versiones

**SRA Toolkit:** `sra/3.1.1`

**FastQC:** `fastqc/0.11.3`

**NCBI Datasets:** `[confirmar versión exacta en el clúster, p. ej. ncbi-datasets/18.16]`

**SeqKit:** `2.10.1` (`seqkit/2.10.1`)

**Trimmomatic:** `0.33` (`trimmomatic/0.33`, ejecutado con `/cm/shared/apps/trimmomatic/0.33/bin/trimmomatic.jar`)

**R:R version 4.6.1 (2026-06-24)**

**Quarto:** `quarto --version 1.9.38`

**Paquetes de R:** tidyselect_1.2.1 , htmltools_0.5.9 y ggplot2 4.0.4

- Bases de datos consultadas el **2026-12-03**: NCBI BioProject, SRA y Genome (ensamblado `mSarHar1.11`, `GCF_902635505.1`).

  ## 

## Referencias

- Petrohilos, A., et al. (2023). *Scientific Reports*. DOI: `10.1038/s41598-023-39901-0`

- McCallum, H., et al. (2009). *Ecology*. DOI: `10.1890/08-1763.1`

- Caldwell, A., et al. (2018). *eLife*. DOI: `10.7554/eLife.35314`

- Loh, R., et al. (2006). *Veterinary Pathology*. DOI: `10.1354/vp.43-6-890`
