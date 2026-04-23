#!/bin/bash

SAMPLES=("SRR25629154" "SRR25629153")

for ID in "${SAMPLES[@]}"
do
    echo "Przetwarzanie próbki: $ID"

    trimmomatic -Xmx4G PE -threads 4 -phred33 \
        ${ID}_1.fastq.gz ${ID}_2.fastq.gz \
        ${ID}_1_trimmed.fastq.gz ${ID}_1_unpaired.fastq.gz \
        ${ID}_2_trimmed.fastq.gz ${ID}_2_unpaired.fastq.gz \
        LEADING:20 TRAILING:20 SLIDINGWINDOW:5:20 MINLEN:50

    echo "Zakończono analize $ID"
done

echo "Koniec programu"
