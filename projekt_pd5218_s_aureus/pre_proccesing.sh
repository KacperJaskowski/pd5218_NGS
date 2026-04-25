#!/bin/bash

RAW_FASTQ="DRR236190.fastq.gz"
NO_ADAPTERS_FASTQ="DRR236190_no_adapters.fastq.gz"
CLEAN_FASTQ="DRR236190_clean.fastq.gz"

echo "Wycinanie adapterów"
fastp \
  -i $RAW_FASTQ \
  -o $NO_ADAPTERS_FASTQ \
  -h zadanie2_adaptery_raport.html \
  --disable_quality_filtering \
  --disable_length_filtering

echo "Przycinanie odczytów niskiej jakości"
fastp \
  -i $NO_ADAPTERS_FASTQ \
  -o $CLEAN_FASTQ \
  -h zadanie3_jakosc_raport.html \
  --disable_adapter_trimming \
  --cut_right \
  --cut_window_size 4 \
  --cut_mean_quality 20 \
  --length_required 50

echo "Generowanie finalnego raportu FastQC"
fastqc $CLEAN_FASTQ -o 
