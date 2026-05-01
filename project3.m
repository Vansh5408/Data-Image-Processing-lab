clc;
clear;
close all;

a = imread('peppers.png');
figure;
subplot(2,2,1);
imshow(a);
title('colour image')

% image size
[r1, c1, channel] = size(a);


% image rotation
b = imrotate(a, 90);
subplot(2,2,2)
imshow(b);
title('rotation anticlockwise 90')


c = imrotate(a, -45);
subplot(2,2,3)
imshow(c);
title('rotation clockwise 45')

d = imrotate(a, -90);
subplot(2,2,4)
imshow(d);
title('rotation clockwise 90')