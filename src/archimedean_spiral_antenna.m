%% Design and Analysis of Archimedean Spiral Antenna operating at 5 GHz
% Markand Joshi, Mittal Kalal
% Course: 2EC701 Microwave & Antenna Engineering
%
% Requires: MATLAB Antenna Toolbox

% Keep existing figures and workspace intact.

%% 1. Design specifications
freq          = 5e9;      % Design (operating) frequency: 5 GHz
numArms       = 2;        % Two-arm Archimedean spiral
numTurns      = 1.5;      % Number of turns
innerRadius   = 0.0068;   % Inner radius, r1 (m)  -> sets f_high
outerRadius   = 0.0273;   % Outer radius, r2 (m)  -> sets f_low

c = 299792458; % speed of light in vacuum (m/s)
f_high = c/(2*pi*innerRadius);
f_low  = c/(2*pi*outerRadius);
fprintf('Theoretical f_low  = %.3f GHz\n', f_low/1e9);
fprintf('Theoretical f_high = %.3f GHz\n', f_high/1e9);

%% 2. Build the Archimedean spiral antenna
spiral = spiralArchimedean('NumArms', numArms, ...
                            'InnerRadius', innerRadius, ...
                            'OuterRadius', outerRadius, ...
                            'Turns', numTurns);

figure('Name','Spiral Geometry');
show(spiral);
title('Archimedean Spiral Antenna Geometry');

%% 3. Derive every port metric from one impedance sweep
Z0 = 50;
fHz = (1e9:50e6:8e9).';
Z = impedance(spiral, fHz.');
sweep = port_metrics(fHz, Z, Z0);
target = sweep.Frequency_Hz == freq;
assert(nnz(target) == 1, 'Design frequency must be on the sweep grid.');
disp(sweep(target, :));

outputDir = fullfile(fileparts(fileparts(mfilename('fullpath'))), 'results');
if ~isfolder(outputDir)
    mkdir(outputDir);
end
writetable(sweep, fullfile(outputDir, 'sweep.csv'));

band = fHz >= 2e9;
fGHz = fHz / 1e9;
figure('Name','Impedance');
plot(fGHz(band), sweep.R_ohm(band), fGHz(band), sweep.X_ohm(band), '--');
legend('Resistance','Reactance');
xlabel('Frequency (GHz)'); ylabel('Impedance (ohm)'); grid on;

figure('Name','Return Loss');
plot(fGHz(band), sweep.ReturnLoss_dB(band));
xlabel('Frequency (GHz)'); ylabel('Return loss (dB)'); grid on;

figure('Name','VSWR');
lowBand = fHz <= 6e9;
plot(fGHz(lowBand), sweep.VSWR(lowBand));
xlabel('Frequency (GHz)'); ylabel('VSWR'); grid on;

%% 4. Current distribution at design frequency
figure('Name','Current Distribution');
current(spiral, freq);
title(sprintf('Current Distribution on Antenna at %.1f GHz', freq/1e9));

%% 5. Radiation pattern and directivity at 5 GHz
figure('Name','3D Radiation Pattern');
pattern(spiral, freq);
title(sprintf('3D Radiation Pattern at %.1f GHz', freq/1e9));

% Sample the two normals to the xy plane separately from the in-plane direction.
for el = [-90, 0, 90]
    D = pattern(spiral, freq, 0, el, 'Type', 'directivity');
    fprintf('Azimuth 0 deg, elevation %+d deg, directivity %.2f dBi\n', el, D);
end

figure('Name','Azimuth Pattern');
patternAzimuth(spiral, freq, 0);
title('Azimuth Cut at 5 GHz');

figure('Name','Elevation Pattern');
patternElevation(spiral, freq, 0);
title('Elevation Cut at 5 GHz');

%% 6. Locate sampled reactance zeros and intervals that bracket a crossing
x = sweep.X_ohm(band);
f = fGHz(band);
exact = find(x == 0);
crossings = find(x(1:end-1) .* x(2:end) < 0);
if isempty(exact) && isempty(crossings)
    disp('No reactance zero or sign change found in the sampled band.');
end
for k = exact.'
    fprintf('Sampled zero reactance at %.3f GHz\n', f(k));
end
for k = crossings.'
    fprintf('Reactance changes sign between %.3f and %.3f GHz\n', f(k), f(k+1));
end
