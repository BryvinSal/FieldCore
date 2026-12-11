function [dataWave, scFreqs] = func_fdm_tx(dataSymStreams, AWGBitRate, BaudRate, rolloff, rrcSpan, scStart, scSpacing)
% FDM waveforms of the four input ports
% dataSymStreams: 4 x Nsc cell, symbol sequence (row vector) of each input port on each subcarrier
% scStart, scSpacing: frequency of the first subcarrier and subcarrier spacing

sps = AWGBitRate / BaudRate;
sps = round(sps);

Nsc     = size(dataSymStreams, 2);
scFreqs = scStart + (0:Nsc-1) * scSpacing;

rrc = rcosdesign(rolloff, rrcSpan, sps, 'sqrt');
gd  = rrcSpan * sps / 2;

dataWave = cell(4,1);
for port = 1:4
    dataWave{port} = make_scm_wave(dataSymStreams(port,:), scFreqs, AWGBitRate, rrc, gd, sps);
end
end

function wave = make_scm_wave(symCell, scFreqs, Fs, rrc, gd, sps)
% symCell: 1 x Nsc cell, symbol sequence on each subcarrier
% returns the real-valued FDM waveform of one input port

Nsc = numel(symCell);
composite = [];
t = [];

for k = 1:Nsc
    sym = symCell{k};
    bb  = upfirdn(sym, rrc, sps, 1);
    bb  = bb(gd+1:end-gd);

    if isempty(composite)
        composite = zeros(size(bb));
        t = (0:length(bb)-1) / Fs;
    end

    % up-conversion to the k-th subcarrier
    composite = composite + bb .* cos(2*pi*scFreqs(k)*t);
end

wave = composite;
end
