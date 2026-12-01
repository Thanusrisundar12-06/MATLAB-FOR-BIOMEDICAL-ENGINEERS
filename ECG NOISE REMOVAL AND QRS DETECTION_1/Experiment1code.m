MATLAB PROGRAM
%% EXPERIMENT 1 - ECG NOISE REMOVAL AND QRS DETECTION
clear; close all; clc;
%% INPUT PARAMETERS
fs = 360;                         % Sampling frequency (Hz)
filename = 'ecg_sample.mat';
%% LOAD THE ECG
S = load(filename);
if isfield(S,'ecg')
    ecg = S.ecg;
elseif isfield(S,'ECG')
    ecg = S.ECG;
else
    error('ECG variable not found. Check the input file.');
end
ecg = double(ecg(:));
t = (0:length(ecg)-1)/fs;
fprintf('Samples = %d\n',length(ecg));
fprintf('Duration = %.2f seconds\n',t(end));
%% FIGURE 1: RAW ECG
figure('Name','Raw ECG');
plot(t,ecg,'k');
grid on;
xlabel('Time (s)'); ylabel('Amplitude');
title('Raw ECG Signal');
%% PREPROCESSING
ecg0 = ecg - mean(ecg);
%% BAND-PASS FILTER
lowCut = 5;
highCut = 15;
filterOrder = 4;
[b,a] = butter(filterOrder,[lowCut highCut]/(fs/2),'bandpass');
ecgFiltered = filtfilt(b,a,ecg0);
%% FIGURE 2: FILTERED ECG
figure('Name','Filtered ECG');
plot(t,ecgFiltered);
grid on;
xlabel('Time (s)'); ylabel('Filtered amplitude');
title('ECG after Band-Pass Filtering');
%% QRS ENHANCEMENT
dECG = [0;diff(ecgFiltered)];
squared = dECG.^2;
integrationWindow = round(0.150*fs);
integrated = movmean(squared,integrationWindow);
%% FIGURE 3: QRS ENHANCEMENT
figure('Name','QRS Enhancement');
plot(t,integrated);
grid on;
xlabel('Time (s)'); ylabel('Integrated energy');
title('Moving-Window Integrated ECG');
%% PEAK DETECTION
threshold = 0.35*max(integrated);
minimumDistance = round(0.25*fs);
[~,qrsLocs] = findpeaks(integrated,...
    'MinPeakHeight',threshold,...
    'MinPeakDistance',minimumDistance);
%% FIGURE 4: QRS DETECTION
figure('Name','Detected QRS');
plot(t,ecgFiltered,'b'); hold on;
plot(t(qrsLocs),ecgFiltered(qrsLocs),'ro',...
    'MarkerFaceColor','r');
grid on;
xlabel('Time (s)'); ylabel('ECG amplitude');
title('Filtered ECG with Detected QRS Candidates');
legend('Filtered ECG','QRS candidates');
%% HEART RATE
RR = diff(qrsLocs)/fs;
if isempty(RR)
    HR = NaN;
else
    HR = 60/mean(RR);
fprintf('\n===== OBSERVATIONS =====\n');
fprintf('Sampling frequency = %.2f Hz\n',fs);
fprintf('Filter range = %.2f to %.2f Hz\n',lowCut,highCut);
fprintf('Detected QRS complexes = %d\n',length(qrsLocs));
fprintf('Mean RR interval = %.4f s\n',mean(RR,'omitnan'));
fprintf('Estimated heart rate = %.2f bpm\n',HR);
