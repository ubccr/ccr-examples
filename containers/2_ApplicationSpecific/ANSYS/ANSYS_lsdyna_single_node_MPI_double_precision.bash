#!/bin/bash -l

##   This file is intended to serve as a template to be downloaded and modified for your use case.
##   For more information, refer to the following resources whenever referenced in the script-
##   README- https://github.com/ubccr/ccr-examples/tree/main/README.md
##   DOCUMENTATION- https://docs.ccr.buffalo.edu/en/latest/hpc/jobs

##   Select a cluster, partition, qos and account that is appropriate for your use case
##   Available options and more details are provided in README
#SBATCH --cluster=[cluster]
#SBATCH --partition=[partition]
#SBATCH --qos=[qos]
#SBATCH --account=[SlurmAccountName]

##   Job runtime limit. Format- dd-hh:mm:ss
#SBATCH --time=00:10:00

##   Refer to DOCUMENTATION for details on the next three directives

##   Number of nodes
#SBATCH --nodes=1

##   Allocate CPUs per task (1 thread per MPI process)
#SBATCH --cpus-per-task=1

##   Number of "tasks" per node (MPI processeses per node)
#SBATCH --ntasks-per-node=20

##   Specify real memory required per node. Default units are megabytes
#SBATCH --mem=24000

# set the path ot your projects directory
export PROJECTS_DIR="/projects/academic/[YourGroupName]"

##   Intel MPI with Shared memory
module load iimpi
export FI_PROVIDER=shm
export I_MPI_FABRICS=shm
export I_MPI_SHM_LMT=shm
export I_MPI_PMI_LIBRARY=/opt/software/slurm/lib64/libpmi2.so

## Note: This ANSYS example is: VM-LSDYNA-IMPACT-002
## Tensile Elastic Wave Analysis in a 3D Split-Hopkinson Pressure Bar
##
## ref:
##   https://ansyshelp.ansys.com/public/account/secured?returnURL=%2Fpublic%2FViews%2FSecured%2Fcorp%2Fv261%2Fen%2Flsdyna_vm%2Fvm-lsdyna-impact-002.html
##
if ! [ -d "VM-LSDYNA-IMPACT-002" ]
then
  unzip "VM-LSDYNA-IMPACT-002.zip"
fi
cd "VM-LSDYNA-IMPACT-002"

##  Replace with your model file name
MODEL="SHPB_main.k"

## LSDYNA in double precision
srun --mpi=pmi2 \
 --nodes=${SLURM_NNODES} \
 --ntasks-per-node=${SLURM_NTASKS_PER_NODE} \
 apptainer run --nv --no-env=XDG_DATA_DIRS --writable-tmpfs \
 --bind "/util":"/util","/scratch":"/scratch" \
 --bind "${PROJECTS_DIR}":"${PROJECTS_DIR}" \
 --bind "/util/software/licenses/ansyslmd.ini":"/opt/ansys_inc/shared_files/licensing/ansyslmd.ini":ro \
 --env "LD_LIBRARY_PATH=/opt/ansys_inc/v261/tp/MPI/Intel/2018.3.222/linx64/lib" \
 "/util/software/containers/x86_64/ANSYS-2026_R1-x86_64.sif" \
 lsdyna_dp_mpp.e ncpu=-${SLURM_CPUS_PER_TASK} i="${MODEL}"

echo 'all done'
