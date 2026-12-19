# Single-follicle multi-omics reveals convergent and divergent mechanisms of human hair graying

Single-follicle RNA-seq (sfRNA-seq) and ATAC-seq (sfATAC-seq) of 181 human hair follicles reveals that hair graying is driven by multiple independent mechanisms, with melanin pathways downregulated across all gray follicles and distinct pathways (oxidative stress, p53) altered in specific gray subgroups. GSTP1 is identified as a key regulator of melanogenesis.

## Repository structure

```
hair_multiomics/
├── LICENSE
├── README.md
└── HairGraying _multiomics/
    ├── environment.yml
    ├── 01sfRNA-seq/
    │   ├── 01_sfRNA_fastqc.sh
    │   ├── 02_sfRNA_trimming.sh
    │   ├── 03_sfRNA_alignment.sh
    │   ├── 04_sfRNA_quant.sh
    │   ├── 05_sfRNA-seq.rmd
    │   └── data/
    │       ├── pathway_gene_sets.csv
    │       └── rna_group.csv
    ├── 02sfATAC-seq/
    │   ├── 01_fastqc.sh
    │   ├── 02_trim_atacseq.sh
    │   ├── 03_align_atacseq.sh
    │   ├── 04_process_atacseq.sh
    │   ├── 05_peakcalling_atacseq.sh
    │   ├── 06_merge_peaks.sh
    │   ├── 07_sfATAC-seq.Rmd
    │   ├── 08_motif.sh
    │   ├── data/
    │   │   ├── atac_group.csv
    │   │   └── frip.tsv
    │   └── resources/
    │       ├── hg38-blacklist.v2.bed
    │       └── hg38.chrom.sizes
    ├── 03sfOmics_integration/
    │   └── sf_omics_integration.rmd
    ├── 04scRNA-seq/
    │   ├── 1_cellranger_count.sh
    │   └── 2_scRNA-seq.Rmd
    └── 05GSTP1_validation/
        ├── 01_bulk_fastqc.sh
        ├── 02_bulk_trimming.sh
        ├── 03_bulk_alignment.sh
        ├── 04_bulk_quant.sh
        ├── 05_mouse_gstp1_alignment.sh
        ├── 06_GSTP1_validation.Rmd
        ├── data/
        │   └── mouseGstp1_RPM.csv
        └── resources/
            ├── mouse_Gstp1.fa
            └── pathway_gene_sets.csv
```

## 1. System requirements

- **Operating system:** Linux/Unix environment with bash
- **R and R packages:** R v4.2.3 with the Bioconductor/CRAN packages in `HairGraying _multiomics/environment.yml` (conda env `hair_omics`); key package versions: edgeR v3.38.4, Seurat v4.3.0, Monocle2 v2.26.0, ChIPseeker v1.38.0, rGREAT v1.38.0, mixOmics v6.26.0, clusterProfiler v4.10.0, vegan v2.6-6, pheatmap v1.0.12.
- **Command-line tools (installed separately, not included in `environment.yml`), with versions tested:**
  - Trimmomatic v0.39 (JAR; set `TRIMMOMATIC_JAR`)
  - STAR v2.7.10
  - Subread `featureCounts` v2.0.2
  - Bowtie2 v2.5.4
  - SAMtools v1.20, sambamba v1.0.1, BEDTools v2.31.1
  - MACS2 v2.2.9.1, HOMER v5.1
  - Cell Ranger v5.0.1 (scRNA-seq module)
  - FastQC v0.12.1, MultiQC v1.21 (QC steps only)
- **Reference data (not included):** hg38 STAR index, hg38 GTF, Cell Ranger GRCh38 reference. hg38 blacklist and chromosome sizes are provided in `02sfATAC-seq/resources/`.
- **Non-standard hardware:** none required.

## 2. Installation

```bash
git clone https://github.com/Lycorisradiata777/hair_multiomics.git
cd "hair_multiomics/HairGraying _multiomics"
conda env create -f environment.yml
conda activate hair_omics
```

Before running, replace the `/path/to/...` placeholders at the top of each shell script with local paths to the STAR index, GTF, Trimmomatic JAR and Cell Ranger reference (see the header block of each script).

## 3. Demo

**Demo dataset:** `HairGraying _multiomics/05GSTP1_validation/data/mouseGstp1_RPM.csv` — a real subset of the mouse bulk RNA-seq validation data (9 samples: 3 Ctrl, 3 Gstp1-knockdown, 3 Gstp1-overexpression; columns `Sample, Group, Gstp1_reads, Total_mapped_reads, RPM`). The demo uses only base R and does not require the raw FASTQ files.

**Instructions to run on data:**

```bash
cd hair_multiomics
Rscript demo/run_demo.R
```

**Expected output:**

```
GSTP1 RPM summary (mouse bulk RNA-seq validation data)
 Group n mean_RPM sd_RPM
  Ctrl 3    0.437  0.125
    KD 3    0.237  0.097
    OE 3  354.689 76.894

Fold change vs Ctrl: KD = 0.54, OE = 811.0
```

**Expected run time:** < 5 seconds on a normal desktop computer.

## 4. Instructions for use

1. Download raw FASTQ files from the Genome Sequence Archive (accessions below) and place them under each module's `data/rawdata/`.
2. Edit reference paths at the top of the `.sh` scripts (STAR index, GTF, Trimmomatic JAR, Cell Ranger reference).
3. Run the `.sh` scripts in numerical order within each module; outputs are written to `results/`.
4. Knit the `.Rmd` files in the same order. They read the tables generated under `results/tables/` (e.g. `results/counts/rawcounts.txt`, `results/tables/tpm_rna.csv`, `results/tables/filtered_counts.csv`).

(OPTIONAL) Reproduction instructions: running steps 1-4 reproduces all quantitative results and figures in the manuscript.

## Data availability

- Human single-follicle RNA-seq and ATAC-seq raw data: Genome Sequence Archive (BIG Data Center), accession numbers **HRA015148** and **HRA015056**.
- Mouse single-cell RNA-seq data: Genome Sequence Archive, accession number **CRA034666**.
- Bulk RNA-seq data of GSTP1 knockdown/overexpression/control groups: Genome Sequence Archive, accession number **HRA017261**.

## Citation

[To be added upon publication]

## License

MIT (see `LICENSE`).
