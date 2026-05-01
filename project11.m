clc;
clear;
close all;

%Experiment 9 : perform dilation and erosion without using direct function

img = imread('cameraman.tif'); % binary image
img = im2bw(img);
img = double(img);

[m, n] = size(img);


SE = [1 1 1;
      1 1 1;
      1 1 1];

[k, l] = size(SE);
pad_x = floor(k/2);
pad_y = floor(l/2);

padded = zeros(m + 2*pad_x, n + 2*pad_y);
padded(1+pad_x:m+pad_x, 1+pad_y:n+pad_y) = img;


dilation = zeros(m,n);

for i = 1:m
    for j = 1:n
        
        region = padded(i:i+k-1, j:j+l-1);
        
        if any(region(SE==1))
            dilation(i,j) = 1;
        end
        
    end
end


erosion = zeros(m,n);

for i = 1:m
    for j = 1:n
        
        region = padded(i:i+k-1, j:j+l-1);
        
        if all(region(SE==1))
            erosion(i,j) = 1;
        end
        
    end
end

internal_boundary = img - erosion;

external_boundary = dilation - img;


thinning = img;

for iter = 1:2   % small iterations
    temp = thinning;
    
    % recompute erosion of current image
    padded_t = zeros(m + 2*pad_x, n + 2*pad_y);
    padded_t(1+pad_x:m+pad_x,1+pad_y:n+pad_y) = thinning;
    
    er = zeros(m,n);
    for i = 1:m
        for j = 1:n
            region = padded_t(i:i+k-1, j:j+l-1);
            if all(region(SE==1))
                er(i,j) = 1;
            end
        end
    end
    
    thinning = thinning - (thinning - er);
end



thickening = img;

for iter = 1:2
    
    padded_t = zeros(m + 2*pad_x, n + 2*pad_y);
    padded_t(1+pad_x:m+pad_x,1+pad_y:n+pad_y) = thickening;
    
    dl = zeros(m,n);
    for i = 1:m
        for j = 1:n
            region = padded_t(i:i+k-1, j:j+l-1);
            if any(region(SE==1))
                dl(i,j) = 1;
            end
        end
    end
    
    thickening = thickening | dl;
end


figure;

subplot(2,3,1); imshow(img); title('Original');
subplot(2,3,2); imshow(dilation); title('Dilation');
subplot(2,3,3); imshow(erosion); title('Erosion');

subplot(2,3,4); imshow(internal_boundary); title('Internal Boundary');
subplot(2,3,5); imshow(external_boundary); title('External Boundary');
subplot(2,3,6); imshow(thinning); title('Thinning');