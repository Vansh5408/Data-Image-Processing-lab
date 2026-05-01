clc;
clear;
close all;

% Histogram Equalization

img = imread('DIP2.tif'); 

% Check if image is RGB, then convert to grayscale
if size(img,3) == 3
    grayImg = rgb2gray(img);
else
    grayImg = img;
end
 
% Histogram Equalization
histeqImg = histeq(grayImg);

% Display Results
figure;

subplot(2,2,1);
imshow(grayImg);
title('Original Gray Image');

subplot(2,2,2);
imshow(histeqImg);
title('Histogram Equalized Image');

subplot(2,2,3);
imhist(grayImg);
title('Histogram Original');

subplot(2,2,4);
imhist(histeqImg);
title('Histogram Equalized');
