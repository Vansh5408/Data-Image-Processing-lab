clc;
clear;
close all;

% Step 1: Read image
a = imread('eight.tif');

% Step 2: Add noise
b = imnoise(a,"salt & pepper");   
c = imnoise(a,"gaussian");        
d = imnoise(a,"speckle");         

% Designing Filters

% Average filters
H1 = (1/9) * ones(3,3);   
H2 = (1/25) * ones(5,5);  

% Weighted Average Filter (Gaussian-like)
H_weighted = [1 2 1; 2 4 2; 1 2 1];
H_weighted = H_weighted / sum(H_weighted(:));

% Apply Linear Filters

avg_3 = imfilter(b, H1);         
avg_5 = imfilter(b, H2);         
weighted = imfilter(b, H_weighted); 

% Order Statistic Filters

% MIN filter (removes salt noise - white pixels)
b_min = ordfilt2(b, 1, ones(3,3));  
% MAX filter (removes pepper noise - black pixels)
b_max = ordfilt2(b, 9, ones(3,3));  
% MEDIAN filter (best for salt & pepper noise)
b_median = medfilt2(b, [3 3]);

% Display Results
figure;

subplot(2,3,1), imshow(a), title('Original Image');
subplot(2,3,2), imshow(b), title('Salt & Pepper Noise');
subplot(2,3,3), imshow(avg_3), title('Average 3x3');
subplot(2,3,4), imshow(b_min), title('Min Filter');
subplot(2,3,5), imshow(b_max), title('Max Filter');
subplot(2,3,6), imshow(b_median), title('Median Filter');
