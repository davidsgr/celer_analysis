#!/bin/bash
#SBATCH --job-name=dune_gpu_trackslot_ranlux_2
#SBATCH --chdir=/home/gqe/Codes/celeritas/analysis/celer_analysis/dune/v0.7.1-add_rng_advance_kernel/gpu_trackslot_ranlux/run_2
#SBATCH --output=slurm-%j.out
#SBATCH --error=slurm-%j.err
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --time=00:30:00
#SBATCH --partition=hudson
#SBATCH --account=ornl-users
#SBATCH --gres=gpu:1

srun /scratch/gqe/install/v0.7.1-add_rng_advance_kernel/release-orange-trackslot-ranlux/bin/celer-optical run-gpu.2.json
