%% EXPERIMENT 5 - DISEASE CLASSIFICATION
clear; close all; clc;
%% INPUT
filename='biomedical_dataset.csv';
labelName='Disease';
%% READ DATA
T=readtable(filename);
fprintf('Rows = %d\n',height(T));
fprintf('Columns = %d\n',width(T));
if ~ismember(labelName,T.Properties.VariableNames)
    error('Change labelName to the class column.');
end
Y=categorical(T.(labelName));
T.(labelName)=[];
%% SELECT NUMERIC PREDICTORS
isNumeric=varfun(@isnumeric,T,'OutputFormat','uniform');
if ~any(isNumeric)
    error('No numeric predictors found.');
end
X=table2array(T(:,isNumeric));
%% MISSING VALUE IMPUTATION
for j=1:size(X,2)
    column=X(:,j);
    column(isnan(column))=median(column,'omitnan');
    X(:,j)=column;
end
%% TRAIN / TEST PARTITION
rng(1);
cv=cvpartition(Y,'HoldOut',0.20);
Xtrain=X(training(cv),:);
Ytrain=Y(training(cv));
Xtest=X(test(cv),:);
Ytest=Y(test(cv));
%% TRAIN DECISION TREE
model=fitctree(Xtrain,Ytrain,...
    'MaxNumSplits',20,...
    'MinLeafSize',5);
%% TEST
Ypred=predict(model,Xtest);
accuracy=mean(Ypred==Ytest);
fprintf('\n===== CLASSIFICATION OBSERVATIONS =====\n');
fprintf('Training samples = %d\n',size(Xtrain,1));
fprintf('Test samples = %d\n',size(Xtest,1));
fprintf('Predictor count = %d\n',size(Xtrain,2));
fprintf('Test accuracy = %.2f %%\n',100*accuracy);

%% CONFUSION MATRIX
figure('Name','Confusion Matrix');
confusionchart(Ytest,Ypred);
title('Disease Classification Confusion Matrix');
%% CLASS-WISE METRICS
classes=categories(Ytest);
precision=zeros(numel(classes),1);
recall=zeros(numel(classes),1);
F1=zeros(numel(classes),1);
for k=1:numel(classes)
    c=categorical(classes(k),classes);
    TP=sum(Ytest==c & Ypred==c);
    FP=sum(Ytest~=c & Ypred==c);
    FN=sum(Ytest==c & Ypred~=c);
    precision(k)=TP/max(TP+FP,1);
    recall(k)=TP/max(TP+FN,1);
    F1(k)=2*precision(k)*recall(k)/...
        max(precision(k)+recall(k),eps);
end
Metrics=table(classes,precision,recall,F1);
disp(Metrics);
%% MODEL VISUALIZATION
figure('Name','Decision Tree');
view(model,'Mode','graph');
