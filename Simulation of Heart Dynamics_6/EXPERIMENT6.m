AIM
To simulate simplified cardiac activation and pressure dynamics in MATLAB.

INPUT
No external dataset is required. Inputs are heart rate, time step, time constant, baseline pressure and peak 
pressure.

THEORY / PRINCIPLE
A dynamic physiological system describes how a variable changes over time. A periodic cardiac 
activation signal is used to drive a first-order pressure response. This is a simplified educational model, 
not a clinical patient model.

PROCEDURE
1. Set heart-rate and model parameters.
2. Generate a periodic cardiac activation signal.
3. Initialize pressure.
4. Use a first-order difference equation to simulate pressure.
5. Plot activation and pressure.
6. Compare activation at different heart rates.
7. Record numerical model outputs.
