#!/bin/bash


GENOME="genome_index/NC_000913.3.fasta"
SAMPLES=("SRR25629154" "SRR25629153")

for ID in "${SAMPLES[@]}"
do
    echo "--- Przetwarzanie próbki: $ID ---"

    # 1. Mapowanie i bezpośrednia konwersja do BAM 
    bwa mem -t 4 $GENOME ${ID}_1_trimmed.fastq.gz ${ID}_2_trimmed.fastq.gz | samtools view -b - > ${ID}.bam
    # 2. Fixmate - naprawa sparowanych końców
    samtools fixmate -m ${ID}.bam ${ID}_fixmate.bam
    # 3. Sortowanie według koordynatów
    samtools sort ${ID}_fixmate.bam -o ${ID}_fixmate_sorted.bam
    # 4. Indeksowanie posortowanego pliku
    samtools index ${ID}_fixmate_sorted.bam
    # 5. Usuwanie duplikatów 
    samtools markdup -r ${ID}_fixmate_sorted.bam ${ID}_dedup.bam
    # 6. Indeksowanie
    samtools index ${ID}_dedup.bam
    echo "--- Zakończono: ${ID}_dedup.bam ---"
done
