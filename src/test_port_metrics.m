% Run without Antenna Toolbox. Use known loads at a 50 ohm reference.
t = port_metrics((1:4)*1e9, [50; 150; 50+50i; 0], 50);
assert(isinf(t.ReturnLoss_dB(1)) && t.VSWR(1) == 1 && t.Reflected_pct(1) == 0);
assert(abs(t.ReturnLoss_dB(2) - 6.02059991328) < 1e-9);
assert(t.VSWR(2) == 3 && t.Reflected_pct(2) == 25);
assert(abs(t.S11_real(3) - 0.2) < 1e-12 && abs(t.S11_imag(3) - 0.4) < 1e-12);
assert(abs(t.Reflected_pct(3) - 20) < 1e-10);
assert(isinf(t.VSWR(4)) && t.ReturnLoss_dB(4) == 0 && t.Reflected_pct(4) == 100);
disp('Port metric checks passed.');
