function [x1, x2, x3, x4, outH, outW] = func_img_split(I, ksize, padding, stride)
% split an image into four patch sequences with a sliding window (2x2 here)
% x1..x4 go to the four input ports

Ipad = padarray(I, [padding(1), padding(2)], 'replicate', 'both');

[kH, kW] = deal(ksize(1), ksize(2));
[Hp, Wp] = size(Ipad);

allCols = im2col(Ipad, [kH, kW], 'sliding');

outH = floor((Hp - kH) / stride(1)) + 1;
outW = floor((Wp - kW) / stride(2)) + 1;

colIndexGrid   = reshape(1:((Hp-kH+1)*(Wp-kW+1)), (Hp-kH+1), (Wp-kW+1));
colIndexStride = colIndexGrid(1:stride(1):end, 1:stride(2):end);
patchCols      = allCols(:, colIndexStride(:));

% patch layout:
%   [ TL  TR
%     BL  BR ]
idx_tl = 1;
idx_tr = 1 + kH;
idx_bl = 2;
idx_br = 2 + kH;

x1 = patchCols(idx_tl,:).';   % TL
x2 = patchCols(idx_tr,:).';   % TR
x3 = patchCols(idx_bl,:).';   % BL
x4 = patchCols(idx_br,:).';   % BR
end
