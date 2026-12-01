AIM
To analyse EEG frequency content and calculate the power in standard EEG bands.

INPUT
One EEG channel and its sampling frequency. Example: eeg_sample.mat containing eeg and fs = 256 
Hz.

THEORY / PRINCIPLE
EEG can be analysed in the frequency domain using power spectral density. The spectrum is divided 
into delta, theta, alpha, beta and gamma teaching bands, and numerical integration of PSD estimates the 
power in each band.

PROCEDURE
1. Load the EEG channel.
2. Remove trend from the signal.
3. Estimate PSD using Welch's method.
4. Define the five frequency bands.
5. Integrate PSD inside each band.
6. Plot absolute and relative band power.
7. Identify the dominant band.
