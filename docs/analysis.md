# Reading the antenna simulation

[Project overview](../README.md) · [Original report](antenna-report.pdf) · [MATLAB source](../src/archimedean_spiral_antenna.m)

## Geometry and frequency limits

For a first estimate, set the wavelength equal to the circumference of the active region. Using the script’s radii, the lower frequency estimate is c/(2π × 27.3 mm) ≈ 1.75 GHz and the upper estimate is c/(2π × 6.8 mm) ≈ 7.02 GHz. These estimates do not establish a matched operating bandwidth. The script sweeps beyond them to inspect the response.

## Feed impedance and reflected power

| Impedance, report figure 6 | Return loss, report figure 7 |
|:---:|:---:|
| <img src="../figures/impedance.jpg" width="300" alt="Real and imaginary input impedance from 2 to 8 GHz"> | <img src="../figures/return-loss.jpg" width="300" alt="Simulated return loss over the same frequency sweep"> |

At 5 GHz, the graph suggests approximately 190 Ω resistance and nearly zero reactance. Assuming a real 50 Ω reference, the reflection coefficient is Γ = (Z − 50)/(Z + 50). Substituting 190 Ω gives |Γ| ≈ 0.583.

| Quantity | Calculation | Estimate |
|---|---|---:|
| Return loss | −20 log₁₀\|Γ\| | 4.68 dB |
| Fraction of incident power reflected | \|Γ\|² | 34% |
| VSWR | (1 + \|Γ\|)/(1 − \|Γ\|) | 3.8 |

The extra digits show the arithmetic. The input values are approximate readings from a plot. Reflected power alone cannot determine radiation efficiency.

### Why the original VSWR needs checking

![Original VSWR plot from the coursework report](../figures/vswr.jpg)

The archived trace approaches 1 around 5 GHz. A VSWR near 1 would imply very little reflected power, which conflicts with the other plots for the same feed. The archive lacks raw data to identify the cause. Check the reference impedance and geometry before comparing separate simulation runs.

## Resonance and radiation

- The reactance trace crosses zero near 5 GHz. It remains negative at 2.3 GHz, the resonance quoted in the report. The revised script identifies sampled zeros and brackets sign changes. Refine the frequency grid around each crossing to estimate its location more precisely.
- Zero reactance means a resistive input. A match also requires the resistance to equal the reference impedance.
- For an antenna in the xy plane, elevations ±90° point along the two normals. Elevation 0° samples the plane. See the [MATLAB pattern convention](https://www.mathworks.com/help/antenna/ref/cavity.pattern.html).
- The original [charge distribution](../figures/charge-distribution.jpg) and the script’s current plot show different quantities. All archived images come from the original report.

## Suggested validation

1. Repeat the simulation with a finer mesh and compare the complex impedance at 5 GHz.
2. Evaluate a balanced matching network and compare the resulting S11 against the original feed over the same frequency grid.
3. For a prototype, calibrate a network analyzer at the feed reference plane and compare measured and simulated S11.

