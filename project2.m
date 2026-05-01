clc;
clear all;
close all;

a = imread('peppers.png');
subplot(2,2,1);
imshow(a);
title('orginal image');
% image size
[r1, c1, channel] = size(a);

% image cropping
b = imcrop(a, [ 100, 100, 200, 200]);
subplot(2,2,2);
imshow(b);
title('croped image');

% image cropping
c = imcrop(a, [ 100, 100, 120, 120]);
subplot(2,2,3);
imshow(c);
title('croped image');

% image cropping
d = imcrop(a, [ 200, 200, 30, 35]);
subplot(2,2,4);
imshow(d);
title('croped image');






