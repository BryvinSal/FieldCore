function frames_raw = func_fdm_rx(rx_data, t_data, scFreqs, rrc, gd, sps, ph)
% down-conversion, matched filtering and sampling of every subcarrier
% ph: sampling phase of each subcarrier, 0..sps-1
% frames_raw: recovered symbols, one column per subcarrier

Nsc = numel(scFreqs);
frames_raw = [];

for k = 1:Nsc
    fk = scFreqs(k);

    bb = rx_data .* exp(-1j*2*pi*fk*t_data);

    bb_mf = upfirdn(bb, rrc, 1, 1);
    bb_mf = bb_mf(gd+1:end-gd);

    tmp = real(bb_mf(ph(k)+1:sps:end));
    frames_raw(:,k) = tmp(:);
end
end
