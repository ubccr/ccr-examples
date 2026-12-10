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

##  One task for OpenMP
#SBATCH --ntasks-per-node=1

##   Allocate CPUs per task (OpenMP threads)
#SBATCH --cpus-per-task=16

##   Specify real memory required per node. Default units are megabytes
#SBATCH --mem=24000

# set the path ot your projects directory
export PROJECTS_DIR="/projects/academic/[YourGroupName]"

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
apptainer run --nv --no-env=XDG_DATA_DIRS --writable-tmpfs \
 --bind "/util":"/util","/scratch":"/scratch" \
 --bind "${PROJECTS_DIR}":"${PROJECTS_DIR}" \
 --bind "/util/software/licenses/ansyslmd.ini":"/opt/ansys_inc/shared_files/licensing/ansyslmd.ini":ro \
 /util/software/containers/x86_64/ANSYS-2026_R1-x86_64.sif \
 lsdyna -dp ncpu=-${SLURM_JOB_CPUS_PER_NODE} i="${MODEL}"

echo 'all done'
