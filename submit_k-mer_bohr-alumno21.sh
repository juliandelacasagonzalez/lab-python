#!/bin/bash
#SBATCH -p hpc-bio-bohr
#SBATCH --chdir=/home/alumno21/practica3/lab-python
#SBATCH -J kmers_alumno21
#SBATCH --cpus-per-task=2
#SBATCH --output=salida_kmers_bohr-%j.out

module load anaconda/2025.06

ipython -c "%run kmers-optimizado-alumno21.ipynb SEQ_LEN=1000000 K_LIST=6,10 N_SEQS=1000 LENS_LIST=1000,3000"
