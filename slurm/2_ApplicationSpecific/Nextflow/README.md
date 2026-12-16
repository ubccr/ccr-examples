# CCR Configured Nextflow Workflows

This documentation demonstrates how to configure Nextflow to submit workflow processes to Slurm on CCR's clusters.

The examples are elementary and are meant to demonstrate CCR-specific configuration rather than cover complex Nextflow pipelines. For more information on creating and developing Nextflow workflows, refer to the official [Nextflow documentation](https://www.nextflow.io/docs/latest/).

## Files

- `main.nf` - A simple multi-process Nextflow workflow.
- `nextflow.config` - CCR-specific Slurm configuration for running Nextflow processes.
- `container-test.nf` - Initial example of running a Nextflow process with a Docker Hub container through Apptainer.
- `container.config` - Slurm and Apptainer configuration used for the initial container test.
- `nextflow.bash` - A sample Slurm script to run the `main.nf` workflow via a batch job.

> [!Important]
> Nextflow should be launched from within a Slurm allocation via an interactive or batch job rather than directly from a login node. See CCR docs for more info on [running jobs on the clusters](https://docs.ccr.buffalo.edu/en/latest/hpc/jobs/#running-applications-on-the-clusters).

### Nextflow Configuration Files

The provided [`nextflow.config`](nextflow.config) and [`container.config`](container.config) files are basic examples for running Nextflow workflows on CCR compute nodes using the Slurm executor. Nextflow processes are submitted as individual Slurm jobs based on the resource settings defined in these configuration files.

The [`container.config`](container.config) file is a modified version of [`nextflow.config`](nextflow.config) that includes Apptainer-specific requirements necessary for using containers on CCR compute nodes.

Both configurations can be modified according to your use case.

> [!Important]
> Replace the placeholder Slurm cluster, account, partition, and QOS values in the configuration files before using them with values appropriate for your CCR account. Refer to the [placeholder section](https://github.com/ubccr/ccr-examples#placeholders) of this repository for more information.

#### CCR-specifc Slurm Configuration

The `slurm` executor and desired Slurm job parameters can be selected in a Nextflow process using directives inside the configuration file:

```groovy
process {
    executor = 'slurm'

    clusterOptions = '--clusters=[cluster] --partition=[partition] --qos=[qos] --account=[SlurmAccountName]'
}
```

Resource requirements such as CPUs, memory, and runtime can also be defined inside the process:

```groovy
process {
    executor = 'slurm'
    cpus = 1
    memory = '4 GB'
    time = '00:10:00'

    clusterOptions = '--cluster=[cluster] --partition=[partition] --qos=[qos] --account=[SlurmAccountName]'
}
```
#### CCR-specific Container Configuration

For Nextflow workflows that use containers on CCR, Apptainer must be enabled and configured. Add the following Apptainer settings to the configuration file [(`container.config`)](container.config) before defining the Slurm executor and resource requirements:

```
apptainer.enabled = true
apptainer.cacheDir = '/projects/academic/[YourGroupName]/[CCRUsername]/Nextflow/cache'
```
OR
```groovy
apptainer {
    enabled = true
    cacheDir = '/projects/academic/[YourGroupName]/[CCRUsername]/Nextflow/cache'
}
```

> [!NOTE]
> Apptainer is not available on the CCR login nodes. Request an [interactive job](https://docs.ccr.buffalo.edu/en/latest/hpc/jobs/#interactive-job-submission) on a compute node to utilize Apptainer. Refer to our [container documentation](https://docs.ccr.buffalo.edu/en/latest/howto/containerization/) for more information.

## CCR Software Modules

Nextflow is available through CCR's software module system. Use the `module spider` command to see all available versions. Then load the version you'd like to use with the `module load` command. Refer to the [software module documentation](https://docs.ccr.buffalo.edu/en/latest/software/module-commands/) for more information.

```
module spider nextflow
module load nextflow/[version]
```

To load additional CCR software modules within a Nextflow process, edit your Nextflow script (`.nf` file) and include the `module` directive followed by the module name.

For example:

```nextflow
process PROCESS_NAME {
    module 'gcccore/11.2.0'
    module 'python/3.9.6'

    script:
    """
    python --version
    """
}
```

>[!NOTE]
> Some software modules require prerequisite modules to be loaded first. Use the `module spider [software/version]` command to check module dependencies.

## Using the examples

Multiple workflows can be found in the [EXAMPLES.md](EXAMPLES.md) file for running Nextflow processes using interactive and batch jobs as well as launching containers.

These examples focus on CCR-specific setup for running basic Nextflow processes with Slurm and Apptainer. For detailed information about writing Nextflow workflows, configuration files, channels, etc. refer to the official [Nextflow documentation](https://www.nextflow.io/docs/latest/).
