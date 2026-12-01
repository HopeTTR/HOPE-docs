#!/bin/sh
#SBATCH -N 2 ## Number of nodes
#SBATCH --ntasks-per-node=24 ## Number of cores for node
#SBATCH --time=4:00:00 ## Time required to execute the program
#SBATCH --job-name=Damp_Rot_test ## Name of application                  # <------ change this
#SBATCH --error=log.%J.err ## Name of the output file      # <------ change this
#SBATCH --output=log.%J.out ## Name of the error file      # <------ change this
#SBATCH --partition=small
#SBATCH --mem-per-cpu=2gb


source /home/apps/spack/share/spack/setup-env.sh
spack load gcc-runtime@14.2.0 /7q6alwo
spack load intel-oneapi-mpi@2021.14.1 /w5s33c3
spack load hdf5@1.14.5 /uipptrn
spack load zlib@1.3.1 /wcqgvku
spack load python@3.11.9 /c4fojts
cd /scratch/IITB/CompnalAstrphyNRelvity/23n0315/run_51     # <------ change this
export OMP_NUM_THREADS=16
mpiexec.hydra -np $SLURM_NTASKS ./flash4

