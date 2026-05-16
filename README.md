# PDC Lab Final: Genomics Variant Calling Pipeline

## 1. Project Overview
**Goal:** To perform Distributed Variant Calling and Population-Level Genomic Analysis on massive DNA sequence data.
**Dataset:** 1000 Genomes Project (Chromosome 20 subset) - 17.1 GB VCF File.
**Tech Stack:** Hadoop (HDFS), Apache Spark, ADAM Framework, Apache Hive / Spark-SQL, Apache Zeppelin.

---

## 2. Pipeline Architecture & Steps Performed

### Step 1: Distributed Storage (Hadoop HDFS)
- **What we did:** We set up a single-node Hadoop cluster on WSL (Ubuntu) and configured password-less SSH.
- **Action:** Uploaded the massive 17.1 GB raw VCF (Variant Call Format) file into the Hadoop Distributed File System (HDFS).
- **Why?** Normal file systems cannot handle parallel read/write of massive data. HDFS breaks the file into blocks and distributes them, which is the foundation of Big Data.

### Step 2: Distributed Variant Processing (Spark & ADAM)
- **What we did:** We utilized the **ADAM** genomics framework running on top of **Apache Spark**.
- **Action:** Executed the `adam-submit transformGenotypes` job. Spark utilized all 12 logical cores of the CPU to divide the 17.1 GB dataset into 138 parallel tasks.
- **Why?** We converted the raw, row-based `.vcf` text file into a highly optimized, columnar **Parquet (.adam)** format. Parquet format includes built-in schema and compression, making future analytical queries run in seconds instead of hours.

### Step 3: Data Warehousing (Hive / Spark SQL)
- **What we did:** We set up a data warehousing solution to perform population-level analysis using standard SQL.
- **Action:** Created an external table `genotypes_data` directly on top of the generated Parquet files using Spark SQL (acting as the Hive engine to bypass Hive's schema inference limitations).
- **Why?** This allowed us to query billions of DNA variant records using simple `SELECT` queries without writing complex Java/Scala MapReduce code.

### Step 4: Visualization & Analysis (Apache Zeppelin)
- **What we did:** Connected a web-based data science notebook to our Spark SQL engine.
- **Action:** Wrote analytical queries (e.g., finding the frequency of specific DNA mutations) using the `%spark.sql` interpreter.
- **Why?** Zeppelin automatically translated the aggregated Big Data results into interactive graphs (Pie Charts, Bar Charts), fulfilling the requirement for visual "Population-level genomic analysis".

---

## 3. Key Viva Points (To Impress the Examiner)
1. **Parallelism:** The conversion from VCF to Parquet was not done sequentially. It was done in parallel using 12 threads concurrently through Spark's resilient distributed datasets (RDDs).
2. **Columnar Storage:** We used Parquet format because genomic analytics usually only require specific columns (like `referenceAllele` and `alternateAllele`). Parquet allows Spark to skip reading unnecessary columns, making queries incredibly fast.
3. **Industry Standard:** This entire flow (HDFS -> Spark Engine -> Parquet -> Web Visualization) is exactly how modern tech giants (like Uber, Netflix, and Genomic Research Labs) build their data pipelines.
