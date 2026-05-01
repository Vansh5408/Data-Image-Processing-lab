clc;
clear;
close all;


%image resize 

img =imread('peppers.png');
subplot(2,2,1);
imshow(img);
title('original image');
img_resize=imresize(img,0.1);
subplot(2,2,2);
imshow(img_resize);
title('resize image(90%)');



% image type conversion

img_gray=rgb2gray(img);
subplot(2,2,3);
disp(img_gray(1,1:5));
imshow(img_gray);
impixelinfo;
title('gray image');

img_double=im2double(img_gray);
disp('first five values in double gray scale image');
disp(img_double(1,1:5));
subplot(2,2,4);
imshow(img_gray);
impixelinfo;
title('double image');



% Extarction of color band

figure;
R=img(:,:,1);
subplot(1,3,1);
imshow(R);
G =img(:,:,2);
subplot(1,3,2);
imshow(R);
B =img(:,:,3);
subplot(1,3,3);
imshow(R);


% create a synthetic image 
% a red square in the center of a black image 
figure;
S_image = zeros (256,256,3,'uint8');
S_image(100:156,100:156,1)=255;
imshow(S_image);


% create a pseducode color image 
figure;
imagesc(img_gray);
colormap("jet");
colorbar;
title("pseduceclor image (jet)");
