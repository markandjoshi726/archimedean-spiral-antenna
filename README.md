# 5 GHz Archimedean spiral antenna

**Markand Joshi and Mittal Kalal** · Nirma University · Microwave & Antenna Engineering (2EC701)

We modeled a two-arm spiral in MATLAB Antenna Toolbox to investigate how it radiates at 5 GHz and how its input impedance changes with frequency. The model radiates on both sides of the spiral plane. The simulated feed match at 5 GHz leaves room for improvement.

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
| Impedance and return loss | 2 to 8 GHz, 121 points |
| Voltage standing wave ratio (VSWR) | 1 to 6 GHz, 101 points |
| Frequency step | 50 MHz for both sweeps |

## Run the simulation

Open the repository root in MATLAB with Antenna Toolbox installed. Run the following in the Command Window.

```matlab
run('src/archimedean_spiral_antenna.m')
```

The script clears the current workspace and closes open figures. Save any work first. It displays the geometry, impedance, return loss, VSWR, current distribution, 3D pattern and two angular cuts. It also prints approximate frequency limits, a directional pattern sample and a candidate resonance frequency.

## What the simulation shows

At 5 GHz, the [return-loss curve](figures/return-loss.jpg) reads roughly 4 to 5 dB. That corresponds to about 32% to 40% of incident power reflected at the reference port. The next design step would be to check the feed impedance and evaluate a matching network.

The plots are from the original coursework report. The repository contains simulation evidence only. No fabricated antenna, measured RF link or satellite service test is claimed. See [analysis and limitations](docs/analysis.md) for the calculation and a proposed bench check.

## Attribution

This was a two-person academic project. Both authors are credited in the report and source. Student identification numbers have been removed from the shared copies. The original report includes references on pages 14 and 15.
