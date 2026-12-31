#!/bin/bash
#SBATCH --job-name=mean_age
#SBATCH --partition=main
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:10:00
#SBATCH --output=mean_age_%j.out

module purge
module use /projects/community/modulefiles
module load R-Project    # check the exact name with: module spider R-Project

Rscript mean_age.R
