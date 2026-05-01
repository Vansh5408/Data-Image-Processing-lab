% Read image, show histogram, negative image and its histogram using subplot

clc;
clear;
close all;


image = imread('DIP2.tif');

image_double = im2double(image);

c = 1;
y = 0.4;  

transImg = c * (image_double .^ y);


subplot(2,2,1);
imshow(image);
title('Original Image');

subplot(2,2,2);
imhist(image);
title('Original Histogram');

subplot(2,2,3);
imshow(transImg);
title('Gamma Transformed Image');

subplot(2,2,4);
imhist(im2uint8(transImg));
title('Gamma Histogram');

