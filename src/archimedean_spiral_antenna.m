%% Design and Analysis of Archimedean Spiral Antenna operating at 5 GHz
% Markand Joshi, Mittal Kalal
% Course: 2EC701 Microwave & Antenna Engineering
%
% Requires: MATLAB Antenna Toolbox

clear; clc; close all;

%% 1. Design specifications
freq          = 5e9;      % Design (operating) frequency: 5 GHz
numArms       = 2;        % Two-arm Archimedean spiral
numTurns      = 1.5;      % Number of turns
innerRadius   = 0.0068;   % Inner radius, r1 (m)  -> sets f_high
outerRadius   = 0.0273;   % Outer radius, r2 (m)  -> sets f_low

c = physconst('LightSpeed');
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

%% 3. Frequency sweep for impedance / return loss / VSWR
freqRange = linspace(2e9, 8e9, 121);   % 2-8 GHz sweep

figure('Name','Impedance');
impedance(spiral, freqRange);
title('Antenna Impedance vs Frequency');

figure('Name','Return Loss');
returnLoss(spiral, freqRange);
title('Return Loss vs Frequency');

figure('Name','VSWR');
vswrRange = linspace(1e9, 6e9, 101);
vswr(spiral, vswrRange);
title('VSWR vs Frequency');

%% 4. Current / charge distribution at design frequency
figure('Name','Current Distribution');
current(spiral, freq);
title(sprintf('Current Distribution on Antenna at %.1f GHz', freq/1e9));

%% 5. Radiation pattern and directivity at 5 GHz
figure('Name','3D Radiation Pattern');
pattern(spiral, freq);
title(sprintf('3D Radiation Pattern at %.1f GHz', freq/1e9));

D = pattern(spiral, freq, 0, 0);   % Directivity at boresight (theta=0, phi=0)
fprintf('Simulated directivity at %.1f GHz (boresight) = %.2f dBi\n', freq/1e9, D);

% Azimuth and elevation cuts (useful for measuring HPBW, as in Fig. 4 of the report)
figure('Name','Azimuth Pattern');
patternAzimuth(spiral, freq, 0);
title('Azimuth Cut at 5 GHz');

figure('Name','Elevation Pattern');
patternElevation(spiral, freq, 0);
title('Elevation Cut at 5 GHz');

%% 6. Resonant frequency check (where reactance crosses zero)
Z = impedance(spiral, freqRange);
[~, idx] = min(abs(imag(Z)));
fprintf('Approx. resonant frequency (X=0): %.3f GHz (R = %.1f ohm)\n', ...
    freqRange(idx)/1e9, real(Z(idx)));
