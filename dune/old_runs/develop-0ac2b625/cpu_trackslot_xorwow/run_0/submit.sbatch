#!/bin/bash
#SBATCH --job-name=dune_cpu_trackslot_xorwow_0
#SBATCH --chdir=/home/gqe/Codes/celeritas/analysis/celer_analysis/dune/develop-0ac2b625/cpu_trackslot_xorwow/run_0
#SBATCH --output=slurm-%j.out
#SBATCH --error=slurm-%j.err
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --time=4:00:00
#SBATCH --partition=hudson
#SBATCH --account=ornl-users
export CELER_DISABLE_DEVICE=1

srun /scratch/gqe/install/develop-0ac2b625/release-orange-trackslot-xorwow/bin/celer-optical run-cpu.0.json
