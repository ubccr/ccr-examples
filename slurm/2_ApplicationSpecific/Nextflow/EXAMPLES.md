# NextFlow Workflows

This documentation provides example Nextflow workflows that can be executed through an interactive job, submitted as batch jobs, or run with containers. This file extends the [CCR Configured Nextflow Workflows README](./README.md). For more information, please refer to it. 

When a workflow is executed, Nextflow automatically creates a `work/` directory containing a uniquely named subdirectory for each process defined inside your workflow (`.nf` file). These individual task directories contain input, output, log files, generated scripts, cache, etc. produced and used during the task execution. For more information, please refer to the official [Nextflow documentation on the Work directory](https://docs.seqera.io/nextflow/cache-and-resume#work-directory).

## Interactive Job

If you need to monitor or interact with the workflow while it is running, an interactive job is recommended. To launch Nextflow interactively, first request an interactive Slurm job with limited resources from a login node. See CCR docs for more info on [running jobs](https://docs.ccr.buffalo.edu/en/latest/hpc/jobs/#interactive-job-submission).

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

Nextflow itself runs inside the interactive allocation, while individual workflow processes are submitted to Slurm according to the resource settings defined in [`nextflow.config`](./nextflow.config) which spawns additional jobs.  Please refer to [CCR's job monitoring documentation](https://docs.ccr.buffalo.edu/en/latest/hpc/jobs/#monitoring-jobs) for details on proper job monitoring.

> [!Warning]
> Be sure to exit out of your interactive job when your work is done. This cancels the job and frees up the compute node for others.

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

For Nextflow workflows that use containers on CCR, Apptainer must be enabled and configured. Please refer to the [CCR Configured Nextflow Workflows README's](./README.md#ccr-specific-container-configuration) container section to update the configuration file ([`container.config`](./container.config)) accordingly.

> [!IMPORTANT]
> Apptainer for Nextflow workflows is only available on CCR's compute nodes.  Please use with either an interactive job or batch job as demonstrated above.

Here we'll demonstrate launching containers with Nextflow using an interactive job.  Using the debug partition is a quick way to get a compute node for less than 1 hour:  
```
salloc --cluster=ub-hpc --partition=debug --qos=debug --account=[SlurmAccountName] --mem=16GB --time=01:00:00
```

> [!Note]
> We've found using containers with Nextflow requires a larger memory request than other workflows might. In our simple demonstration, we're asking for 16GB of RAM. However, please [monitor your jobs](https://docs.ccr.buffalo.edu/en/latest/hpc/jobs/#monitoring-jobs) to determine the requirements for your workflow.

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
module load nextflow/[version]
nextflow run container-test.nf -c container.config
```

> [!NOTE]
> Container images should be stored in a location accessible from the compute nodes, preferably within your project space. Make sure the container includes the shell and software required by the Nextflow process. Select resource settings in [`container.config`](./container.config) according to the requirements of your container.

For more information, refer to the [CCR Configured Nextflow Workflows README](./README.md).
