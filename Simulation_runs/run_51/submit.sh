#!/bin/sh
#SBATCH -N 2 ## Number of nodes
#SBATCH --ntasks-per-node=24 ## Number of cores for node
#SBATCH --time=06:50:20 ## Time required to execute the program
#SBATCH --job-name=flash ## Name of application
#SBATCH --error=job.%J.err_2_node_48 ## Name of the output file
#SBATCH --output=job.%J.out_2_node_48 ## Name of the error file
#SBATCH --partition=gpu
module load openmpi/4.1.4
source /home/IITB/CompnalAstrphyNRelvity/rahulkashyap/sw/spack/git_spack/share/spack/setup-env.sh
spack env activate /home/IITB/CompnalAstrphyNRelvity/rahulkashyap/sw/spack/envs/flash4.7.1/ ### To activate env
### change to script submission directory
cd /home/IITB/CompnalAstrphyNRelvity/rahulkashyap/scratch/flash_runs/run_01
export OMP_NUM_THREADS=4
mpirun -np 48 flash4
