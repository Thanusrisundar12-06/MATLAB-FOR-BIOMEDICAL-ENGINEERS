AIM :
To remove noise from an ECG signal and detect QRS complexes using MATLAB.

INPUT:
One ECG waveform and sampling frequency. Example: ecg_sample.mat containing ecg and fs = 360 
Hz.

THEORY / PRINCIPLE:
ECG contains characteristic P, QRS and T waves and may be contaminated by baseline wander, power
line interference and high-frequency noise. A band-pass filter is used to emphasize QRS energy. 
Differentiation, squaring and moving-window integration further enhance the QRS complexes before 
peak detection.


PROCEDURE:
1. Load the ECG and inspect its duration and amplitude.
2. Remove the DC component.
3. Design and apply a 5–15 Hz Butterworth band-pass filter.
4. Differentiate and square the filtered ECG.
5. Apply a 150 ms moving-window integration.
6. Detect QRS candidates using minimum height and minimum distance.
7. Calculate RR intervals and estimated heart rate
