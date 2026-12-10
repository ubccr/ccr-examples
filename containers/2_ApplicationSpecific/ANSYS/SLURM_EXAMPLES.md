# ANSYS Container LSDYNA Slurm Exmaples

CCR provides four Slurm example scripts to run LSDYNA from our ANSYS container build.

[ANSYS_lsdyna_single_node_OpenMP_single_precision.bash]curl -LO https://raw.githubusercontent.com/ubccr/ccr-examples/refs/heads/main/containers/2_ApplicationSpecific/ANSYS/[ANSYS_lsdyna_single_node_OpenMP_single_precision.bash)  
[ANSYS_lsdyna_single_node_OpenMP_double_precision.bash]curl -LO https://raw.githubusercontent.com/ubccr/ccr-examples/refs/heads/main/containers/2_ApplicationSpecific/ANSYS/ANSYS_lsdyna_single_node_OpenMP_double_precision.bash)  
[ANSYS_lsdyna_single_node_MPI_single_precision.bash]curl -LO https://raw.githubusercontent.com/ubccr/ccr-examples/refs/heads/main/containers/2_ApplicationSpecific/ANSYS/ANSYS_lsdyna_single_node_MPI_single_precision.bash)  
[ANSYS_lsdyna_single_node_MPI_double_precision.bash](curl -LO https://raw.githubusercontent.com/ubccr/ccr-examples/refs/heads/main/containers/2_ApplicationSpecific/ANSYS/[ANSYS_lsdyna_single_node_MPI_double_precision.bash)  

All of these examples use the ANSYS example 'VM-LSDYNA-IMPACT-002'  
"Tensile Elastic Wave Analysis in a 3D Split-Hopkinson Pressure Bar"  
This example is documented on the [ANSYS website](https://ansyshelp.ansys.com/public/account/secured?returnURL=%2Fpublic%2FViews%2FSecured%2Fcorp%2Fv261%2Fen%2Flsdyna_vm%2Fvm-lsdyna-impact-002.html)

To run any of these examples, download the example zip file:

```bash
curl -LO https://raw.githubusercontent.com/ubccr/ccr-examples/refs/heads/main/containers/2_ApplicationSpecific/ANSYS/VM-LSDYNA-IMPACT-002.zip
```

All the example Slurm scripts have a similar format.  
You will need to change the SLURM cluster, partition, qos and account; then
change the "[YourGroupName]" in the "export PROJECTS_DIR=[...]" line in the
Slurm script you wish to run.


For example:

```
cat ANSYS_lsdyna_single_node_OpenMP_single_precision.bash
```

Abridged sample output:

> ```
> [...]
> ##   Select a cluster, partition, qos and account that is appropriate for your use case
> ##   Available options and more details are provided in README
> #SBATCH --cluster="ub-hpc"
> #SBATCH --partition="general-compute"
> #SBATCH --qos="general-compute"
> #SBATCH --account="ccradmintest"
> 
> [...]
> 
> # set the path ot your projects directory
> export PROJECTS_DIR="/projects/academic/ccradmintest"
> [...]
> ```


Submit the test job using the script name of the example you have chosen, for
example:

```
sbatch ./ANSYS_lsdyna_single_node_OpenMP_single_precision.bash
```

Sample output:

> ```
> Submitted batch job 27065153 on cluster ub-hpc
> ```

Once the job has completed, the Slurm output for the LSDYNA run can be seen in
the slurm-[JobID].out file, for example:


```bash
cat slurm-27065153.out
```

Abridged sample output:

> ```
> Archive:  VM-LSDYNA-IMPACT-002.zip
>    creating: VM-LSDYNA-IMPACT-002/
>   inflating: VM-LSDYNA-IMPACT-002/README  
>   inflating: VM-LSDYNA-IMPACT-002/SHPB_main.k  
>  extracting: VM-LSDYNA-IMPACT-002/SHPB_main.k.mor  
>  Executing /opt/ansys_inc/v261/ansys/bin/linx64/lsdyna_sp.e
> [...]
>       ___________________________________________________ 
>      |                                                   |
>      |  LS-DYNA, A Program for Nonlinear Dynamic         |
>      |  Analysis of Structures in Three Dimensions       |
> [...]
>      |  Compiler   : Intel Fortran Compiler 19.0 SSE2    |
>      |  Hostname   : cpn-d01-17.core.ccr.buffalo.edu     |
>      |  Precision  : Single precision (I4R4)             |
> [...]
>      |___________________________________________________|
> 
>  >ncpu=-16 i=SHPB_main.k
> [license/info] Successfully checked out 1 of "dyna".
> [license/info] --> Checkout ID: cpn-d01-17_core_ccr_buffalo_edu-tkewtest-190615-000002 (days left: 236)
> [license/info] --> Customer ID: 247513
> [license/info] Successfully checked out 15 of "FEAT_DYSMP".
> [license/info] --> Checkout ID: cpn-d01-17_core_ccr_buffalo_edu-tkewtest-190615-000004 (days left: 236)
> [license/info] --> Customer ID: 247513
> [license/info] Successfully started "ANSYS LSDYNA".
> 
>  Executing with ANSYS license
> 
>  Command line options: ncpu=-16 
>                        i=SHPB_main.k
> 
>  Input file: SHPB_main.k          
> [...]
>  estimated clock time to complete  =       200 sec (       0 hrs  3 mins)
>  termination time                  = 6.000E-01
>       17 t 1.9333E-03 dt 1.21E-04 write d3plot file            12/07/26 14:23:14
>       25 t 2.8999E-03 dt 1.21E-04 write d3plot file            12/07/26 14:23:14
>       34 t 3.9874E-03 dt 1.21E-04 write d3plot file            12/07/26 14:23:14
> [...]
>     4968 t 6.0006E-01 dt 1.21E-04 write d3dump01 file          12/07/26 14:23:53
>     4968 t 6.0006E-01 dt 1.21E-04 write d3plot file            12/07/26 14:23:53
> 
>  N o r m a l    t e r m i n a t i o n                          12/07/26 14:23:53
> [...]
>  Number of CPU's   16
>  NLQ used/max     112/  112
>  Start time   12/07/2026 14:23:11  
>  End time     12/07/2026 14:23:53  
>  Elapsed time      42 seconds for    4968 cycles using 16 SMP threads
>              (      0 hour   0 minute  42 seconds)
> 
>  N o r m a l    t e r m i n a t i o n                          12/07/26 14:23:53
> INFO:    Terminating fuse-overlayfs after timeout
> INFO:    Timeouts can be caused by a running background process
> all done
> ```

The LSDYNA files for the run will be in the "./VM-LSDYNA-IMPACT-002/"
subdirectory

e.g.

```bash
ls ./VM-LSDYNA-IMPACT-002/
```

Sample output:

> ```
> d3dump01   d3plot11  d3plot27  d3plot43  d3plot59  d3plot75  d3plot91
> d3hsp      d3plot12  d3plot28  d3plot44  d3plot60  d3plot76  d3plot92
> d3plot     d3plot13  d3plot29  d3plot45  d3plot61  d3plot77  d3plot93
> d3plot01   d3plot14  d3plot30  d3plot46  d3plot62  d3plot78  d3plot94
> d3plot02   d3plot15  d3plot31  d3plot47  d3plot63  d3plot79  d3plot95
> d3plot03   d3plot16  d3plot32  d3plot48  d3plot64  d3plot80  d3plot96
> d3plot04   d3plot17  d3plot33  d3plot49  d3plot65  d3plot81  d3plot97
> d3plot05   d3plot18  d3plot34  d3plot50  d3plot66  d3plot82  d3plot98
> d3plot06   d3plot19  d3plot35  d3plot51  d3plot67  d3plot83  d3plot99
> d3plot07   d3plot20  d3plot36  d3plot52  d3plot68  d3plot84  group_file
> d3plot08   d3plot21  d3plot37  d3plot53  d3plot69  d3plot85  messag
> d3plot09   d3plot22  d3plot38  d3plot54  d3plot70  d3plot86  README
> d3plot10   d3plot23  d3plot39  d3plot55  d3plot71  d3plot87  SHPB_main.k
> d3plot100  d3plot24  d3plot40  d3plot56  d3plot72  d3plot88  SHPB_main.k.mor
> d3plot101  d3plot25  d3plot41  d3plot57  d3plot73  d3plot89  status.out
> d3plot102  d3plot26  d3plot42  d3plot58  d3plot74  d3plot90
> ```

