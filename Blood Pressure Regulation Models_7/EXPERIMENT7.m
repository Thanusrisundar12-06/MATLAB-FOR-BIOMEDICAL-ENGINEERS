AIM
To simulate simplified negative-feedback regulation of blood pressure and study disturbance rejection.

INPUT
No external dataset is required. Inputs are reference BP, initial BP, controller gain, time constant and 
disturbance.

THEORY / PRINCIPLE
A feedback controller compares measured pressure with a desired reference. The controller produces a 
compensatory signal. A temporary disturbance demonstrates how the closed loop responds and returns 
toward the reference.

PROCEDURE
1. Set reference and initial pressure.
2. Create a temporary disturbance.
3. Calculate pressure error.
4. Generate a proportional control signal.
5. Simulate the physiological plant.
6. Plot reference and controlled pressure.
7. Compare several controller gains.
