function [Y_ideal, Edge] = func_ideal_conv(I, ksize, padding, stride)
% ideal outputs of the four 2x2 kernels, used as the reference,
% and the edge map fused from them

[x1, x2, x3, x4, outH, outW] = func_img_split(I, ksize, padding, stride);

Y_ideal = cell(1,4);
for kernel_idx = 1:4
    switch kernel_idx
        case 1, W = [ 1  1; -1 -1];   % bottom
        case 2, W = [-1  1; -1  1];   % left
        case 3, W = [-1 -1;  1  1];   % top
        case 4, W = [ 1 -1;  1 -1];   % right
    end

    y_ideal_vec = W(1,1)*x1 + W(1,2)*x2 + W(2,1)*x3 + W(2,2)*x4;
    Y_ideal{kernel_idx} = reshape(y_ideal_vec, outH, outW);
end

Edge = edge_fusion(Y_ideal);
end

function Edge = edge_fusion(Y_k)
% Y_k: 1x4 cell, 1=Bottom, 2=Left, 3=Top, 4=Right

Gy = (Y_k{1} - Y_k{3})/2;         % Bottom - Top
Gx = (Y_k{4} - Y_k{2})/2;         % Right  - Left

Edge = sqrt(Gx.^2 + Gy.^2);
Edge = Edge/max(Edge,[],'all');
end
