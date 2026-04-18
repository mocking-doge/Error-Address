#!/bin/sh
#SBATCH --job-name=qe
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=64
#SBATCH --cpus-per-task=1
#SBATCH --partition=amd9654
source /public/home/wangzefang/env/vasp-qe --force
ulimit -s unlimited

mpirun -np 64 pw.x -pd .true. -nk 8 < scf.fit.in > scf.out
#wait
mpirun -np 64 ph.x -pd .true. -nk 8 < ep.in > ph.out
