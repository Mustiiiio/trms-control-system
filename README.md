# Twin Rotor MIMO System — Experimental PID vs. LQR

**Control systems · Nonlinear modelling · MATLAB/Simulink · Arduino hardware**

A collaborative engineering study comparing classical PID and linear quadratic regulator (LQR) control of a two-degree-of-freedom Twin Rotor MIMO System (TRMS), with numerical results reported for pitch-axis stabilization in simulation and on physical hardware.

![TRMS experimental platform](results/figures/trms_setup.png)

*Image reproduced in the research manuscript; credited there to reference [2].*

## Experimental results

| Metric | PID | LQR |
|---|---:|---:|
| Rise time | 2.84 s | 0.065 s |
| Settling time | 19.40 s | Not settled within 30 s |
| Overshoot | 0.7% | 38.50% |
| Steady-state error | 0.0272 | 0.0202 |

| PID response | LQR response |
|---|---|
| ![PID hardware response](results/figures/pid_hardware_response.png) | ![LQR hardware response](results/figures/lqr_hardware_response.png) |

The reported LQR response rose quickly but oscillated and did not settle during the observation window. PID settled with lower overshoot in this experiment. These values are from Table IV of the manuscript, not independently recomputed from raw experimental logs.

## Recovered records and laboratory demonstration

![Recorded pitch comparison](results/figures/recovered_pitch_comparison.png)

Two saved Simulink output records contain 3,001 samples each over 30 seconds, captured with different recorded scalar gains. Physical units, controller configuration and the relationship to the paper's experiments are not verified. The figure shows the original logged pitch values, not reconstructed experimental metrics.

[View the exported data and evidence notes](docs/12_recovered_records.md)

[![Laboratory footage showing the TRMS rig](results/figures/trms_video_still.jpg)](results/videos/trms_lab_demonstration.mp4)

*Short laboratory recording showing Simulink and the physical apparatus; not a controlled performance demonstration.*

## Engineering approach

- Nonlinear pitch and yaw equations, including gravitational, friction and coupling terms.
- Linearized transfer-function and state-space modelling using MATLAB.
- Decentralized PID hardware model for pitch and yaw.
- Comparison with a manuscript-reported LQR design and analysis of simulation-to-hardware discrepancies.

```mermaid
flowchart LR
    R[Reference] --> E[Tracking error]
    E --> C[Controller]
    C --> I[Actuator interface]
    I --> P[TRMS pitch and yaw]
    P --> S[Encoder feedback]
    S --> E
```

*Conceptual feedback architecture; not a wiring schematic or a verified full-state LQR implementation.*

## Source artifacts

The recovered source files are archived without changes. The three models were saved in MATLAB R2024b.

| Artifact | Evidence / status |
|---|---|
| [Modelling scripts](source/original/PID_Done/pid_model_try/) | Original parameter, transfer-function and separate pitch/yaw state-space scripts |
| [PID model](source/original/PID_Done/pid3_works_1.slx) | Hardware-oriented Simulink model; an active PID block matches the reported gains |
| [PID development copy](source/original/PID_Done/Copy_of_pid3_works_1.slx) | Experimental variant with a fractional PID dependency; not the validated baseline |
| [Pitch LQR model](source/original/LQR/trms_pitch_lqr.slx) | Hardware-oriented gain-based prototype; required workspace variable K is missing |
| [MATLAB hardware script](source/original/PID_Done/pid_model_try/arduino_matlab_pid.m) | Historical Arduino interface, not a safe standalone execution entry point |
| [Arduino sketch](source/original/Pitch_Yaw_Control/Pitch_Yaw_Control.ino) | Original encoder and motor-interface firmware; bench review required |

**Status:** Original source recovered and statically inspected; not a verified reproducible release. Two saved response records and laboratory footage are included; full raw experimental datasets, complete LQR initialization, the PWM test model, and independently reproduced simulation results are unavailable. No hardware model or firmware should be run without supervised review.

## Mathematical models

The documented equations and controller design are provided in the [technical documentation](docs/01_system_overview.md). The manuscript's seven-state model was adopted from manufacturer documentation, not identified directly from this rig. The recovered modelling scripts describe separate two-state pitch and three-state yaw models; they do not establish the manuscript's seven-state implementation.

## Documentation and reproduction

- [Nonlinear model](docs/02_nonlinear_model.md)
- [State-space model](docs/03_state_space_model.md)
- [PID controller](docs/04_pid_controller.md)
- [LQR controller](docs/05_lqr_controller.md)
- [Simulation results](docs/06_simulation_results.md)
- [Experimental results](docs/07_experimental_results.md)
- [Results and limitations](docs/08_results_and_limitations.md)
- [Reproduction guide](docs/09_reproduction_guide.md)
- [Source review](docs/10_source_review_notes.md)
- [Traceability](docs/11_traceability.md)
- [Recovered records and lab video](docs/12_recovered_records.md)
- [Results gallery](results/RESULTS.md)
- [Source integrity manifest](MANIFEST.md)

## Authors and attribution

Yusuf Selim Şentürk, Ömer Hamza Acar and Mustafa Deri — Department of Electrical and Electronics Engineering, İzmir Kâtip Çelebi University.

Research manuscript: [Comparative Analysis of Classical PID and Optimal LQR Control Strategies for a Twin Rotor MIMO System: Simulation and Real-Time Implementation](paper/TRMS_Final_Paper_Senturk_Acar_Deri.pdf). Venue and DOI are not specified in the provided material. Individual contributions and redistribution rights require author confirmation.

No open-source license is asserted for collaborative source files or third-party figures. The archived artifacts are not deployment-ready firmware.

