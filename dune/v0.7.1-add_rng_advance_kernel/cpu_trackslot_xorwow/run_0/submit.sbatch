#!/bin/bash
#SBATCH --job-name=dune_cpu_trackslot_xorwow_0
#SBATCH --chdir=/home/gqe/Codes/celeritas/analysis/celer_analysis/dune/v0.7.1-add_rng_advance_kernel/cpu_trackslot_xorwow/run_0
#SBATCH --output=slurm-%j.out
#SBATCH --error=slurm-%j.err
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --time=4:00:00
#SBATCH --partition=hudson
#SBATCH --account=ornl-users
export CELER_DISABLE_DEVICE=1

srun /scratch/gqe/install/v0.7.1-add_rng_advance_kernel/release-orange-trackslot-xorwow/bin/celer-optical run-cpu.0.json
