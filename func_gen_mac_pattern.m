function [data1, data2, Txdata] = func_gen_mac_pattern(steps, upsampleno, numofsymbols)
% two staircase operands for the addition / MAC test (steps = 8)

datasery = 1:steps;
dataseries = zeros(1,steps*upsampleno);
for i = 1:upsampleno
    dataseries(i:upsampleno:end) = datasery;
end
datafast = repmat(dataseries,1,steps);
dataslow = zeros(1,length(datafast));
for k = 1:steps
    dataslow(k:steps:end)= dataseries;
end
data1 = repmat(datafast,1,ceil(numofsymbols/length(datafast)));
data1 = data1(1:numofsymbols);
data2 = repmat(dataslow,1,ceil(numofsymbols/length(dataslow)));
data2 = data2(1:numofsymbols);

Txdata = data1 + data2;
end
