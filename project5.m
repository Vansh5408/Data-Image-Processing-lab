%% perform various arithmetic operations (image addiation , substraction)
% image complement 
% logical operation (NOT, OR and XOR)

clc;
clear all;
close all;

% step -1: Image arithmetic (add , sub)
a= imread('onion.png');
s= imadd(a,75);
subplot(3,2,1);
imshow(a);
title("original image")
subplot(3,2,3);
imshow(s);
title("addition image");
subplot(3,2,2);
imhist(a);
subplot(3,2,4);
imhist(s);

sub=imsubtract(a,50);
subplot(3,2,5);
imshow(sub);
title("subtract image");
subplot(3,2,6);
imhist(sub);


% we are add two image 
figure;
img1 = imread('cameraman.tif');
img2 = imread('rice.png');
img2_resize=imresize(img2,size(img1));
img_add=imadd(img1,img2_resize);
subplot(3,2,1);
imshow(img1);
subplot(3,2,3);
imshow(img2);
subplot(3,2,5);
imshow(img_add);
subplot(3,2,2);
imhist(img1);
subplot(3,2,4);
imhist(img2);
subplot(3,2,6);
imhist(img_add);

% we are sub two image 
figure;
img1 = imread('cameraman.tif');
img2 = imread('rice.png');
img2_resize=imresize(img2,size(img1));
img_sub=imsubtract(img1,img2_resize);
subplot(3,2,1);
imshow(img1);
subplot(3,2,3);
imshow(img2);
subplot(3,2,5);
imshow(img_sub);
subplot(3,2,2);
imhist(img1);
subplot(3,2,4);
imhist(img2);
subplot(3,2,6);
imhist(img_sub);

% step -2 : image complement 
figure;
subplot(1,2,1);
imshow(img1);
img_comp=imcomplement(img1);
subplot(1,2,2);
imshow(img_comp); 





