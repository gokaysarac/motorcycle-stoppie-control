# Stoppie Stabilisation of a Motorcycle

Term project for **ME471/571 Advanced System Modeling**, Bilkent University (Fall 2024).

A *stoppie* (nose wheelie) is a manoeuvre in which the rear wheel leaves the ground and the motorcycle pivots about the front contact point. This project derives the nonlinear equations of motion of the manoeuvre, builds them in Simulink and designs a PID controller that drives the pitch of the centre of gravity to the upright position (θ = π/2) through the force transmitted to the front wheel.

![Free body diagram](figures/free_body_diagram.png)

## What is in the project

- **Modelling.** Position, velocity and acceleration of the CoG relative to the front contact point; force balances in x and y and the moment equation about the pivot, including aerodynamic drag, lift and pitch moment. The result is a nonlinear 4-state model (θ, θ̇, x_D, ẋ_D) with the front-wheel force as input.
- **Analysis.** Without a controller the closed loop does not reach the desired angle. The linearised model (Simulink Model Linearizer) is unstable for every gain on the root locus.
- **Controller design.** Specifications: overshoot ≤ 20 %, 2 % settling time ≤ 4 s, zero steady-state error for a step.
  - *Root-locus design:* a PD zero placed by the angle condition to meet the transient specs, plus a PI part to make the loop type 1. The gain is chosen as K = 1900 on the root locus.
  - *Comparison:* a second PID tuned with Simulink's PID Tuner App.
  - The controller output is saturated at ±3 kN so the brake/drive force stays realistic.

## Results

| Controller | Overshoot | Settling time (2 %) | Steady-state error |
|---|---|---|---|
| Root-locus PID (K = 1900) | 10.9 % | 3.33 s | 0 |
| PID Tuner App | 11.3 % | 2.88 s | 0 |

Both controllers meet all three specifications. The tuned controller settles faster at the cost of slightly more overshoot.

| Root-locus PID | PID Tuner |
|---|---|
| ![Response with root-locus PID](figures/response_root_locus_pid.png) | ![Response with PID Tuner](figures/response_pid_tuner.png) |

More figures (open-loop behaviour, root locus, Simulink diagram, cursor measurements) are in [`figures/`](figures). The full derivation is in the [final report](report/final_report.pdf).

## Repository structure

```
├── models/
│   ├── stoppie_pid_root_locus.slx   # nonlinear plant + root-locus PID (P = 8151, I = 3600, D = 1900)
│   └── stoppie_pid_tuner.slx        # nonlinear plant + PID tuned with the PID Tuner App
├── scripts/
│   ├── stoppie_parameters.m         # parameters, initial conditions, PID gains (from the report) - run first
│   ├── run_stoppie.m                # simulates both models and prints the step metrics
│   └── step_metrics.m               # overshoot / settling time from a simulation run
├── figures/                         # plots and diagrams from the report
└── report/                          # proposal, progress report and final report
```

## How to run

Requires MATLAB/Simulink (models saved in R2024b, tested in R2026a).

```matlab
cd scripts
run_stoppie          % loads the parameters, simulates both models and prints overshoot / settling time
```

To work with a single model:

```matlab
cd scripts
stoppie_parameters                 % loads m, C_D, C_l, C_p, A_f, rho, g, initial conditions and PID gains
cd ../models
open_system('stoppie_pid_root_locus')
```

The scopes show θ, θ̇, θ̈ and the front-wheel force F_b.

## Tools

MATLAB, Simulink, Simulink Control Design (Model Linearizer, PID Tuner)
