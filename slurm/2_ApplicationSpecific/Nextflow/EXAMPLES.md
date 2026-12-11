# NextFlow Workflows

This documentation provides example Nextflow workflows that can be executed through an interactive job, submitted as batch jobs, or run with containers. This file extends the [CCR Configured Nextflow Workflows README](./README.md). For more information, please refer to it. 

## Interactive Job

If you need to monitor or interact with the workflow while it is running, an interactive job is recommended. To launch Nextflow interactively, first request an interactive Slurm job with limited resources from a login node:

```bash
salloc --cluster=[cluster] --partition=[partition] --qos=[qos] --account=[SlurmAccountName] --time=01:00:00
```

> [!NOTE]
> Align your time request with the total hours you're requesting in the [Nextflow configuration file](./nextflow.config).

Sample output:
```
salloc: Pending job allocation [JobID]
salloc: job [JobID] queued and waiting for resources
salloc: job [JobID] has been allocated resources
salloc: Granted job allocation [JobID]
salloc: Nodes [NodeID] are ready for job
CCRusername@[NodeID]:~$
```

Once connected to the compute node, load the Nextflow module version you'd like to use:

```bash
module load nextflow/[version]
```

You can then launch the provided workflow ([`main.nf`](./main.nf)) from the compute node:

```bash
nextflow run main.nf
```

Nextflow itself runs inside the interactive allocation, while individual workflow processes are submitted to Slurm according to the resource settings defined in [`nextflow.config`](./nextflow.config) which spawns additional jobs.

## Batch Job

For workflows that do not require interaction, you can launch Nextflow using a Slurm batch job.

A bash script ([`nextflow.bash`](./nextflow.bash)) is provided which launches the provided Nextflow wokflow ([`main.nf`](./main.nf)) using the job's resources. Individual Nextflow processes are submitted to Slurm according to the executor and resource settings defined in [`nextflow.config`](./nextflow.config) which spawns additional jobs.

Submit the script from a login node with:

```bash
sbatch nextflow.bash
```

## Running Containerized Processes

Nextflow can run processes inside containers on CCR compute nodes. A Nextflow process can specify a local container image using the `container` directive.

For example:

```nextflow
process CONTAINER_TEST {
    container '/path/to/container.sif'

    script:
    """
    echo "Hello from inside the container"
    """
}
```

For Nextflow workflows that use containers on CCR, Apptainer must be enabled and configured. Please refer to the [CCR Configured Nextflow Workflows README's](./README.md#ccr-specific-container-configuration) container section to update your configuration files accordingly.

> [!IMPORTANT]
> Apptainer is not available on the CCR login nodes and the compile nodes may not provide enough resources for you to build a container.  We recommend requesting an interactive job on a compute node to conduct this build process.<br/>
> See CCR docs for more info on [running jobs](https://docs.ccr.buffalo.edu/en/latest/hpc/jobs/#interactive-job-submission). Before running the example, replace the placeholder Slurm cluster, account, partition, and QOS placeholders with values appropriate for your CCR account.  Refer to the [placeholder section](https://github.com/ubccr/ccr-examples#placeholders) of this repository for more information.

Using the debug partition is a quick way to get a compute node for less than 1 hour:  
```
salloc --cluster=ub-hpc --partition=debug --qos=debug --account=[SlurmAccountName] --mem=16GB --time=01:00:00
```

Sample output:
```
salloc: Pending job allocation [JobID]
salloc: job [JobID] queued and waiting for resources
salloc: job [JobID] has been allocated resources
salloc: Granted job allocation [JobID]
salloc: Nodes [NodeID] are ready for job
CCRusername@[NodeID]:~$
```

Once allocated and configured, launch the provided container workflow ([`container-test.nf`](./container-test.nf)) with the container configuration file ([`container.config`](./container.config)):

```
nextflow run container-test.nf -c container.config
```

> [!NOTE]
> Container images should be stored in a location accessible from the compute nodes, preferably within your project space. Make sure the container includes the shell and software required by the Nextflow process. Select resource settings in [`container.config`](./container.config) according to the requirements of your container.

For more information, refer to the [CCR Configured Nextflow Workflows README](./README.md).
