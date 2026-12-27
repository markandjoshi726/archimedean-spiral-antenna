# 5 GHz Archimedean spiral antenna

**Markand Joshi and Mittal Kalal** · Nirma University · Microwave & Antenna Engineering (2EC701)

We modeled a two-arm spiral in MATLAB Antenna Toolbox to investigate how it radiates at 5 GHz and how its input impedance changes with frequency. The model radiates on both sides of the spiral plane. At 5 GHz, the archived plots suggest nearly zero reactance but about 190 Ω of resistance. With a 50 Ω feed, roughly one third of the incident power would be reflected.

[Read the project report](docs/antenna-report.pdf) · [View the MATLAB source](src/archimedean_spiral_antenna.m) · [Inspect the plots](docs/analysis.md)

| Spiral geometry | Simulated 3D pattern at 5 GHz |
|:---:|:---:|
| <img src="figures/geometry.jpg" width="270" alt="Top view of the two spiral arms with millimetre axes"> | <img src="figures/radiation-pattern.jpg" width="445" alt="Simulated radiation lobes on both sides of the antenna plane"> |

## Model and sweeps

| Parameter | Value |
|---|---|
| Design frequency | 5 GHz |
| Arms and turns | 2 arms, 1.5 turns per arm |
| Inner and outer radii | 6.8 mm and 27.3 mm |
| Impedance and return loss plots | 2 to 8 GHz, 121 points |
| Voltage standing wave ratio (VSWR) plot | 1 to 6 GHz, 101 points |
| Computed sweep | 1 to 8 GHz in 50 MHz steps, 141 samples |
| Reference impedance | 50 Ω in the revised analysis |

## Run the simulation

Open the repository root in MATLAB with Antenna Toolbox installed. Run the following in the Command Window.

```matlab
run('src/archimedean_spiral_antenna.m')
```

The script plots the geometry, feed response, current distribution, 3D pattern and two angular cuts. It prints the 5 GHz port metrics and directivity samples at elevations −90°, 0° and +90° for azimuth 0°. These samples do not locate the peak.

Each run writes `results/sweep.csv`, replacing any previous sweep. The columns include frequency, resistance, reactance, complex S11 components, return loss, VSWR and reflected power percentage.

To check the [port calculations](src/port_metrics.m) separately in MATLAB without Antenna Toolbox, run

```matlab
run('src/test_port_metrics.m')
```

## Comparing the original plots at 5 GHz

| Quantity | Approximate value | Basis |
|---|---:|---|
| Input impedance | 190 + j0 Ω | [Impedance plot](figures/impedance.jpg) |
| Return loss | 4.7 dB | [Return-loss plot](figures/return-loss.jpg) |
| Reflected power | 34% | Calculated for 190 Ω on a 50 Ω feed |
| VSWR | 3.8 | Calculated using the same impedances |

The archived VSWR curve appears close to 1 at 5 GHz. That conflicts with the return-loss plot under a common reference. The revised script derives all port metrics from one impedance sweep. [See the calculation and original VSWR figure](docs/analysis.md).

These figures document the coursework simulation. The revised script has yet to be run in MATLAB. No hardware measurements are available.

## Attribution

This was a two-person academic project. Both authors are credited in the report and source. Student identification numbers have been removed from the shared copies. The original report includes references on pages 14 and 15.

