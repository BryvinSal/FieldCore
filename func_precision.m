function [Precision, SNR, RMSE, ENOB] = func_precision(Txdata, Rxdata)
% Txdata: ideal result, Rxdata: measured result
% Precision in bits, SNR in dB, RMSE relative to the output range, ENOB in bits

SNR = 10 * log10((std(Rxdata,1) / std(Txdata-Rxdata))^2);
Precision = log2((max(Rxdata)-min(Rxdata)) / std(Txdata-Rxdata));

RMSE = sqrt(mean((Rxdata-Txdata).^2)) / (max(Rxdata)-min(Rxdata));
ENOB = log2((max(Rxdata)-min(Rxdata)) / (sqrt(12)*std(Txdata-Rxdata)));
end
