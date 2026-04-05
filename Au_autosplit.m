clear; clc; close all;

input_file = fullfile('input','Au_split_contrast.png');
output_dir = 'output';

if ~exist(output_dir,'dir')
    mkdir(output_dir);
end

I = imread(input_file);
if size(I,3) == 3
    I = rgb2gray(I);
end
I = im2double(I);

[~,W] = size(I);
nm_per_pixel = 200 * 36.12 / (7.76 * W);

alpha = 0.52;
BW = I >= alpha * max(I(:));
BW = bwareaopen(BW,20);

[L,num] = bwlabel(BW);
B = bwboundaries(BW);

dmin_pix = inf;
best_pts = [];

for i = 1:num-1
    Pi = [B{i}(:,2), B{i}(:,1)];
    for j = i+1:num
        Pj = [B{j}(:,2), B{j}(:,1)];
        D = pdist2(Pi,Pj);
        [d,idx] = min(D(:));
        if d < dmin_pix
            [ii,jj] = ind2sub(size(D),idx);
            dmin_pix = d;
            best_pts = [Pi(ii,:); Pj(jj,:)];
        end
    end
end

dmin_nm = dmin_pix * nm_per_pixel;

fprintf('最小边界距离 = %.2f pixels\n', dmin_pix);
fprintf('最小分辨距离估计 = %.2f nm\n', dmin_nm);

figure('Color','w');
imshow(I,[]);
hold on;
axis image off;
scale_nm = 200;
scale_pix = scale_nm / nm_per_pixel;
x0 = 0.08 * W;
y0 = 0.92 * size(I,1);
plot([x0, x0 + scale_pix],[y0, y0],'-','Color','y','LineWidth',6);
text(x0 + scale_pix/2, y0 - 0.03*size(I,1), '200 nm', ...
    'Color','y','FontSize',12,'FontWeight','bold', ...
    'HorizontalAlignment','center');
exportgraphics(gca,fullfile(output_dir,'Au_01_original.png'),'Resolution',300);

figure('Color','w');
imshow(BW);
axis image off;
exportgraphics(gca,fullfile(output_dir,'Au_02_mask.png'),'Resolution',300);

figure('Color','w');
imshow(I,[]);
hold on;
visboundaries(BW,'Color','g','LineWidth',0.5);
axis image off;
exportgraphics(gca,fullfile(output_dir,'Au_03_boundaries.png'),'Resolution',300);

figure('Color','w');
imshow(zeros(size(I)));
hold on;
visboundaries(BW,'Color','w','LineWidth',0.5);
colormap gray;
axis image off;
exportgraphics(gca,fullfile(output_dir,'Au_04_boundary_only.png'),'Resolution',300);

figure('Color','w');
RGB = label2rgb(L,'jet','k','shuffle');
imshow(RGB);
axis image off;
exportgraphics(gca,fullfile(output_dir,'Au_05_labels.png'),'Resolution',300);

figure('Color','w');
imshow(I,[]);
hold on;
visboundaries(BW,'Color','g','LineWidth',0.5);
plot(best_pts(:,1), best_pts(:,2), 'r-', 'LineWidth', 2);
plot(best_pts(:,1), best_pts(:,2), 'ro', 'MarkerSize', 6, 'LineWidth', 1.2);
axis image off;
exportgraphics(gca,fullfile(output_dir,'Au_07_min_distance.png'),'Resolution',300);