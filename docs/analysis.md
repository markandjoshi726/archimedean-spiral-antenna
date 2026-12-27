# Reading the antenna simulation

[Project overview](../README.md) · [Original report](antenna-report.pdf) · [MATLAB source](../src/archimedean_spiral_antenna.m)

## Geometry and frequency limits

For a first estimate, set the wavelength equal to the circumference of the active region. Using the script’s radii, the lower frequency estimate is c/(2π × 27.3 mm) ≈ 1.75 GHz and the upper estimate is c/(2π × 6.8 mm) ≈ 7.02 GHz. These estimates do not establish a matched operating bandwidth. The script sweeps beyond them to inspect the response.

## Feed impedance and reflected power

| Impedance, report figure 6 | Return loss, report figure 7 |
|:---:|:---:|
| <img src="../figures/impedance.jpg" width="300" alt="Real and imaginary input impedance from 2 to 8 GHz"> | <img src="../figures/return-loss.jpg" width="300" alt="Simulated return loss over the same frequency sweep"> |

The plotted impedance has a substantial real component near 5 GHz. A small reactive component alone cannot establish a match. For positive return loss RL in dB, the fraction of incident power reflected is 10^(-RL/10). Reading the plot to the nearest broad range gives 0.398 at 4 dB and 0.316 at 5 dB. This estimate describes mismatch only. It does not measure radiation efficiency.

## Interpreting the source

- The final calculation selects the sampled frequency with the smallest absolute reactance. Confirm a sign change and refine the sweep before reporting an exact resonance. The original report’s 2.3 GHz resonance claim is not supported by the plotted reactance at that frequency.
- The scalar pattern call samples azimuth 0° and elevation 0°. Treat it as one direction. For a spiral in the xy plane, compare the two normal directions at elevations +90° and −90° and search the full pattern for peak directivity.
- The report shows [charge distribution](../figures/charge-distribution.jpg). The supplied script calls current(), which produces a different quantity. The archived figures are extracted from the report and have not been regenerated from this script.

## Proposed validation

1. Confirm the feed reference impedance and inspect convergence as the mesh is refined.
2. Fabricate a prototype with an appropriate balanced feed. Calibrate a network analyzer at the feed reference plane and save the complex S11 sweep.
3. Repeat with the antenna installed near the vehicle electronics. Compare resonance shifts and return loss against the standalone sweep.
4. For a satellite modem, use an antenna appropriate to its actual band and polarization. Record message IDs, timestamps, byte counts and supply current in both directions. Report packet loss, latency and delivered throughput separately.

These are proposed tests. The 5 GHz model has not been validated for a specific satellite modem.
