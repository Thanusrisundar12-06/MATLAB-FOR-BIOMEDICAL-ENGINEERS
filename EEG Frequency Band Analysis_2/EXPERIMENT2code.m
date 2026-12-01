MATLAB PROGRAM
%% EXPERIMENT 2 - EEG FREQUENCY BAND ANALYSIS
clear; close all; clc;
%% INPUT
fs = 256;
filename = 'eeg_sample.mat';
%% LOAD EEG
S = load(filename);
if isfield(S,'eeg')
    eeg = S.eeg;
elseif isfield(S,'EEG')
    eeg = S.EEG;
else
    error('EEG variable not found.');
end
eeg = double(eeg(:));
eeg = detrend(eeg);
t = (0:length(eeg)-1)/fs;
%% TIME DOMAIN
figure('Name','EEG Signal');
plot(t,eeg);
grid on;
xlabel('Time (s)'); ylabel('EEG amplitude');
title('EEG Time-Domain Signal');
%% POWER SPECTRAL DENSITY
segmentLength = min(length(eeg),4*fs);
overlap = round(0.5*segmentLength);
nfft = max(1024,2^nextpow2(segmentLength));
[pxx,f] = pwelch(eeg,...
    hamming(segmentLength),...
    overlap,nfft,fs);
figure('Name','EEG PSD');
plot(f,pxx,'LineWidth',1.2);
grid on;
xlim([0 50]);
xlabel('Frequency (Hz)'); ylabel('Power/Hz');
title('EEG Power Spectral Density');
%% DEFINE EEG BANDS
bandNames = {'Delta','Theta','Alpha','Beta','Gamma'};
bandLimits = [0.5 4;4 8;8 13;13 30;30 45];
bandPower = zeros(5,1);
for k=1:5
    idx = f>=bandLimits(k,1) & f<bandLimits(k,2);
    bandPower(k) = trapz(f(idx),pxx(idx));
end
totalPower = sum(bandPower);
relativePower = 100*bandPower/max(totalPower,eps);
%% ABSOLUTE POWER
figure('Name','Absolute EEG Band Power');
bar(bandPower);
grid on;
set(gca,'XTick',1:5,'XTickLabel',bandNames);
xlabel('Band'); ylabel('Power');
title('EEG Frequency Band Power');
%% RELATIVE POWER
figure('Name','Relative EEG Band Power');
bar(relativePower);
grid on;
set(gca,'XTick',1:5,'XTickLabel',bandNames);
xlabel('Band'); ylabel('Relative Power (%)');
title('Relative EEG Band Power');
%% TABLE AND DOMINANT BAND
Results = table(bandNames',bandPower,relativePower,...
    'VariableNames',{'Band','AbsolutePower','RelativePowerPercent'});
disp(Results);
[maxPower,idxMax] = max(bandPower);
fprintf('\n===== OBSERVATIONS =====\n');
fprintf('Sampling frequency = %.2f Hz\n',fs);
fprintf('Dominant band = %s\n',bandNames{idxMax});
fprintf('Dominant power = %.6f\n',maxPower);
fprintf('Total band power = %.6f\n',totalPower);
fprintf('Dominant relative power = %.2f %%\n',relativePower(idxMax));
