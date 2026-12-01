MATLAB PROGRAM:
%% EXPERIMENT 3 - TUMOR SEGMENTATION
clear; close all; clc;
%% INPUT
filename = 'tumor_sample.png';
%% READ IMAGE
I = imread(filename);
if size(I,3)==3
    Igray = rgb2gray(I);
else
    Igray = I;
end
Igray = mat2gray(Igray);
Ismooth = imgaussfilt(Igray,1);
%% ORIGINAL IMAGE
figure('Name','Original');
imshow(Igray,[]);
title('Original Medical Image');
%% THRESHOLD SEGMENTATION
T = graythresh(Ismooth);
BW = imbinarize(Ismooth,T);
%% MORPHOLOGICAL CLEANING
BW = bwareaopen(BW,50);
se = strel('disk',2);
BW = imopen(BW,se);
BW = imclose(BW,se);
figure('Name','Threshold Mask');
imshow(BW);
title(sprintf('Threshold Mask: T = %.4f',T));
%% REGION-GROWING SEED
seedRow = round(size(Ismooth,1)/2);
seedCol = round(size(Ismooth,2)/2);
seedValue = Ismooth(seedRow,seedCol);
tolerance = 0.08;
region = false(size(Ismooth));
region(seedRow,seedCol)=true;
queue=[seedRow seedCol];
%% FOUR-CONNECTED REGION GROWING
while ~isempty(queue)
    p=queue(1,:);
    queue(1,:)=[];
    r=p(1);
    c=p(2);
    neighbors=[r-1 c;r+1 c;r c-1;r c+1];
     for n=1:size(neighbors,1)
        rr=neighbors(n,1);
        cc=neighbors(n,2);
        if rr>=1 && rr<=size(Ismooth,1) && ...
           cc>=1 && cc<=size(Ismooth,2)
            if ~region(rr,cc)
                difference=abs(Ismooth(rr,cc)-seedValue);
                if difference<=tolerance
                    region(rr,cc)=true;
                    queue(end+1,:)=[rr cc]; %#ok<SAGROW>
                end
            end
        end
    end
end
%% REGION GROWING RESULT
figure('Name','Region Growing');
imshow(region);
hold on;
plot(seedCol,seedRow,'r+','MarkerSize',12,'LineWidth',2);
title('Region-Growing Result');
%% OVERLAY
figure('Name','Segmentation Overlay');
imshow(Ismooth,[]);
hold on;
visboundaries(region,'Color','r','LineWidth',1);
plot(seedCol,seedRow,'g+','MarkerSize',12,'LineWidth',2);
title('Segmented Boundary Overlay');
%% QUANTITATIVE OBSERVATIONS
thresholdArea=nnz(BW);
regionArea=nnz(region);
fprintf('\n===== OBSERVATIONS =====\n');
fprintf('Image size = %d x %d pixels\n',size(Igray,1),size(Igray,2));
fprintf('Global threshold = %.4f\n',T);
fprintf('Threshold mask area = %d pixels\n',thresholdArea);
fprintf('Region-growing area = %d pixels\n',regionArea);
fprintf('Seed = (%d,%d), tolerance = %.3f\n',...
    seedRow,seedCol,tolerance);
