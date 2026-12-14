AIM
To create and simulate a simple closed-loop physiological system using Simulink.

INPUT
No external dataset is required. Inputs are the reference step, controller gain, transfer function, solver 
and simulation time.

THEORY / PRINCIPLE
Simulink represents dynamic systems as connected blocks. The model contains a reference input, error 
summation, proportional controller, physiological plant, sensor feedback and Scope.

PROCEDURE
1. Open or create the Simulink model.
2. Add Step, Sum, Gain, Transfer Function, Scope and feedback blocks.
3. Connect the forward and feedback paths.
4. Set the solver and stop time.
5. Run the simulation.
6. Inspect the Scope waveform.
7. Record response characteristics and attach the block diagram.
