R054_RIG_BX50_L7_D02
====================

Simulation Overview
-------------------

.. list-table::
   :widths: 30 70
   :header-rows: 1

   * - Property
     - Description
   * - Run ID
     - run_51
   * - Commit date
     - `19 Nov 2026`
   * - Simulation type
     - Rigid-body rotation with rotation damping strategy(HYDRO)
   * - Computing system
     - Param Rudra
   * - Status
     - Completed


Software and Source Code
------------------------

.. list-table::
   :widths: 30 70
   :header-rows: 1

   * - Property
     - Value
   * - FLASH version
     - 4.7.1
   * - MESA version
     - 24.08.1
   * - Git repository
     - https://gitlab.com/srmhd/flash4.7.1/-/tree/wdmhd_rudra?ref_type=heads
   * - Git branch
     - wdmhd_rudra
   * - Git commit
     - `a9b63f4bae726d823bd9f49b2d39be70e7dac79e`, `c5cff7dece2be147f5380cc357ede16df5cf25`


Initial Stellar Model
---------------------

.. list-table::
   :widths: 30 70
   :header-rows: 1

   * - Property
     - Value
   * - MESA profile
     - profile34.data
   * - Stellar mass
     - 0.6 solar masses
   * - Stellar radius
     - 1.04e4 km
   * - Central density
     - `1.0e6` g/cm^3
   * - Composition
     - Carbon-Oxygen (C/O),--
   * - Rotation
     - Rigid-body rotation with angular velocity :math:`0.053219\,\mathrm{s}^{-1} = 0.2\,\Omega_k`
   * - Model archive location
     - Insert NAS path ??
   * - SHA-256 checksum
     - Not recorded ??


FLASH Compilation
-----------------

Setup Command
~~~~~~~~~~~~~

.. code-block:: bash

    magnetoHD/magwd -3d +cube32 -maxblocks=20 -auto +usm +newMpole --with-unit=Particles -site=ParamRudra.IITB


Rudra submission script
~~~~~~~~

.. literalinclude:: C:\Users\ADMIN\HOPE-docs\Simulation_runs\run_51\submit.sh
   :language: bash
   :linenos:


Runtime Parameters
------------------

The following parameter file defines the physical
and numerical configuration of the simulation.

.. literalinclude:: C:\Users\ADMIN\HOPE-docs\Simulation_runs\run_51\flash.par
   :language: text
   :linenos:

:download:`Download flash.par <../../../run_artifacts/run_19/flash.par>`


Rudra Computational Environment
-------------------------------

.. literalinclude:: ../../../run_artifacts/run_19/environment.txt
   :language: text


Rudra Submission Script
-----------------------

The following SLURM script was used for the
simulation.

.. literalinclude:: C:\Users\ADMIN\HOPE-docs\Simulation_runs\run_51\job.sh
   :linenos:

:download:`Download submission script <../../../run_artifacts/run_19/submit.slurm>`


Execution Details
-----------------

.. list-table::
   :widths: 30 70
   :header-rows: 1

   * - Property
     - Value
   * - SLURM Job ID
     - Not recorded
   * - Partition
     - Not recorded
   * - Number of nodes
     - Not recorded
   * - MPI processes
     - Not recorded
   * - Wall time
     - Not recorded
   * - Physical simulation time
     - Not recorded
   * - Restart checkpoint
     - Not recorded


Results and Diagnostics
-----------------------

Central Density Evolution
~~~~~~~~~~~~~~~~~~~~~~~~~

.. image:: run_51/rel_dens_zoom_dyn_time.webp
   :alt: Rotation profiles for Run 51
   :width: 700px

Kinetic Energy Evolution
~~~~~~~~~~~~~~~~~~~~~~~~

.. image:: run_51/radial_ke_vs_time.png
   :alt: Rotation profiles for Run 51
   :width: 700px

Radial Velocity Evolution
~~~~~~~~~~~~~~~~~~~~~~~~~

.. image:: run_51/radial_velocity_profiles.png
   :alt: Rotation profiles for Run 51
   :width: 700px


Virial Check
~~~~~~~~~~~~~~~~~~~~~~~

.. image:: run_51/virial_check.webp
   :alt: Rotation profiles for Run 51
   :width: 700px


Scientific Conclusion
---------------------

Summarize the important observations,
limitations and conclusions.


Data Storage
------------

.. list-table::
   :widths: 30 70
   :header-rows: 1

   * - Storage system
     - Location
   * - Rudra
     - Insert original scratch path
   * - NAS
     - Insert permanent archive path
   * - GitLab
     - Insert source repository URL
   * - Analysis scripts
     - Insert repository location
   * - Backup status
     - Not verified


Reproduction Procedure
----------------------

#. Retrieve the archived source code version.
#. Restore any archived source modifications.
#. Retrieve the original MESA input model.
#. Load the recorded computational environment.
#. Execute the archived FLASH setup command.
#. Compile using the archived Makefile.h.
#. Copy the original runtime parameter file.
#. Restore any required restart checkpoint.
#. Submit the archived SLURM script.
#. Compare the results with the archived diagnostics.


Reproducibility Status
----------------------

.. note::

   Independent reproduction of this simulation
   has not yet been verified.



