function sweep = port_metrics(fHz, Z, Z0)
%PORT_METRICS Calculate feed mismatch for a real reference impedance.
validateattributes(Z0, {'numeric'}, {'real','scalar','positive','finite'});
validateattributes(fHz, {'numeric'}, {'real','vector','positive','finite'});
validateattributes(Z, {'numeric'}, {'vector','finite','numel',numel(fHz)});
Z = Z(:);
assert(all(real(Z) >= 0), 'Expected a passive load.');
gamma = (Z - Z0) ./ (Z + Z0);
rho = min(abs(gamma), 1); % Clamp roundoff at total reflection.
rho(real(Z) == 0) = 1;
sweep = table(fHz(:), real(Z), imag(Z), real(gamma), imag(gamma), ...
    -20*log10(rho), (1+rho)./(1-rho), 100*rho.^2, ...
    'VariableNames', {'Frequency_Hz','R_ohm','X_ohm','S11_real', ...
    'S11_imag','ReturnLoss_dB','VSWR','Reflected_pct'});
end
