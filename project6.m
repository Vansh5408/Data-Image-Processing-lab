% Read image, show histogram, negative image and its histogram using subplot

clc;
clear;
close all;


image = imread('DIP2.tif');

% 3. Create negative image
negImg = 255 - image;

figure;

subplot(2,2,1);
imshow(image);
title('Original Image');

subplot(2,2,2);
imhist(image);
title('Original Histogram');

subplot(2,2,3);
imshow(negImg);
title('Negative Image');

subplot(2,2,4);
imhist(negImg);
title('Negative Histogram');


image = imread('DIP2.tif');

% 3. Create negative image
c=1;
negImg = c*log(1 + double(image));


figure;

subplot(2,2,1);
imshow(image);
title('Original Image');

subplot(2,2,2);
imhist(image);
title('Original Histogram');

subplot(2,2,3);
imshow(negImg);
title('log transform Image');

subplot(2,2,4);
imhist(negImg);
title('log transform Histogram');