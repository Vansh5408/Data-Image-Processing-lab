clc;
clear;
close all;

% Histogram Specification

a = imread('westconcordaerial.png'); 
b = imread('westconcordorthophoto.png');
c = imhistmatch(a, b);

figure;
subplot(3,2,1);
imshow(a);
title('Image A');

subplot(3,2,3);
imshow(b);
title('Image B');

subplot(3,2,5);
imshow(c);
title('Image C');

subplot(3,2,2);
imhist(a);
title('Histogram A');

subplot(3,2,4);
imhist(b);
title('Histogram B');

subplot(3,2,6);
imhist(c);
title('Histogram C');