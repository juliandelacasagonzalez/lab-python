#!/bin/bash
#SBATCH --mem=8G
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno21/practica3/lab-python
#SBATCH -J reduc_numba_alumno21
#SBATCH --cpus-per-task=1
#SBATCH --output=salida_python_numba-%j.out

module load anaconda/2025.06

echo "=== Ejecucion con ipython para 10**7 (10000000) ==="
VALUE=10000000 ipython -c "%run reduc-operation-alumno21.ipynb"

echo ""
echo "=== Ejecucion con ipython para 10**8 (100000000) ==="
VALUE=100000000 ipython -c "%run reduc-operation-alumno21.ipynb"
