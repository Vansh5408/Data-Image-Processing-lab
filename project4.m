clc;
clear;
close all;
% Read image
img =imread('cameraman.tif');
bw =imbinarize(img);

subplot(2,2,1);
imshow(bw);
title('binary image');

notimg = ~bw;
subplot(2,2,2);
imshow(notimg);
title('not operation');


% Perform arithmetic and logical operations on images


% Read images
white = imread('white.jpeg');
black = imread('black.jpeg');

% Convert to grayscale if RGB
if size(white,3) == 3
    white = rgb2gray(white);
end
if size(black,3) == 3
    black = rgb2gray(black);
end

% Resize black image to match white image
black = imresize(black, [size(white,1) size(white,2)]);

% Convert both images to same class
white = im2uint8(white);
black = im2uint8(black);

% Display original images
figure;

subplot(2,3,1);
imshow(white);
title('White Image');

subplot(2,3,2);
imshow(black);
title('Black Image');

% Image Addition
add_img = imadd(white, black);
subplot(2,3,3);
imshow(add_img);
title('Addition');

% Image Subtraction
sub_img = imsubtract(white, black);
subplot(2,3,4);
imshow(sub_img);
title('Subtraction');

% Image Complement
comp_img = imcomplement(white);
subplot(2,3,5);
imshow(comp_img);
title('Complement');

% Convert to binary for logical operations
bw_white = imbinarize(white);
bw_black = imbinarize(black);

% Logical AND
and_img = bw_white & bw_black;
figure;
subplot(1,3,1);
imshow(and_img);
title('Logical AND');

% Logical OR
or_img = bw_white | bw_black;
subplot(1,3,2);
imshow(or_img);
title('Logical OR');

% Logical NOT
not_img = ~bw_white;
subplot(1,3,3);
imshow(not_img);
title('Logical NOT');