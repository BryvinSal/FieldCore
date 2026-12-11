function [tr, n, x, w, v10, v90] = func_rise_fall_time(t, y, kind)
% 10%-90% rise time (kind = 'rise') or 90%-10% fall time (kind = 'fall')
% of a normalized square-wave response
% edges are aligned at the 50% crossing and averaged before the measurement

pre = 40; post = 80;
y = y(:);

ys = conv(y, ones(5,1)/5, 'same');
if strcmp(kind, 'rise')
    idx = find(ys(1:end-1) < 0.5 & ys(2:end) >= 0.5);
else
    idx = find(ys(1:end-1) > 0.5 & ys(2:end) <= 0.5);
end
idx = idx(idx-pre >= 1 & idx+post-1 <= length(y));
n = length(idx);

% averaged edge
w = zeros(pre+post, 1);
for k = 1:n
    w = w + y(idx(k)-pre : idx(k)+post-1);
end
w = w/n;
x = ((0:pre+post-1)' - pre) * (t(2)-t(1));

% plateau levels
a = median(w(1:20));
b = median(w(end-29:end));
lo = min(a,b); hi = max(a,b);
v10 = lo + 0.1*(hi-lo);
v90 = lo + 0.9*(hi-lo);

if strcmp(kind, 'rise')
    tr = cross_time(x, w, v90, 1) - cross_time(x, w, v10, 1);
else
    tr = cross_time(x, w, v10, -1) - cross_time(x, w, v90, -1);
end
end

function xc = cross_time(x, w, level, s)
if s > 0
    k = find(w(1:end-1) < level & w(2:end) >= level, 1);
else
    k = find(w(1:end-1) > level & w(2:end) <= level, 1);
end
xc = x(k) + (level - w(k)) * (x(k+1)-x(k)) / (w(k+1)-w(k));
end
