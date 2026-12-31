# 09 — Reproduction guide

## Verification level

Static inspection only. The archived files have not been executed with MATLAB, Simulink, Arduino or physical hardware. The reported paper results have not been independently reproduced.

## Requirements inferred from the files

- MATLAB R2024b (Update 6 was recorded in all three model archives).
- MATLAB Control System Toolbox (tf, ss).
- Simulink and the Arduino support packages appropriate for MATLAB and Simulink; the principal PID models target Arduino Mega 2560.
- Arduino IDE and Encoder library for the historical sketch, if separately reviewed.
- The development copy references a fractional PID block in the external fod library; its exact version and license are not established.

## Start with modelling only

The modelling files are in [source/original/PID_Done/pid_model_try](../source/original/PID_Done/pid_model_try/).

Inspect parameters_TRMS.m first, then TRMS_Modeling_tf_ss.m. The second script depends on variables initialized by the first. They contain no Arduino connection calls. Run them only after reviewing their formulas; the transfer-function expressions use scalar denominator expressions in places and are not a verified reconstruction of all manuscript dynamics. Confirm the intended polynomial coefficients against the source equations.

## Hardware artifacts — inspection only

The PID models contain Arduino encoder, PWM and digital I/O blocks, and the MATLAB hardware script connects to a serial port and enters an unbounded loop. The sketch drives actuators. Do not run or deploy these originals without a supervised hardware safety review. The LQR prototype references an unresolved K variable and the hardware board in its saved configuration is None. Do not assign a guessed gain or deploy it.

## Missing files and next steps

1. Original LQR design script or workspace containing K, state definitions and input selection.
2. Original plant-only simulation models and configuration for the paper's simulation plots; missing PWM test model.
3. Raw time-series logs for PID/LQR with timestamps, signal units, reference and sampling details.
4. Controller labels and provenance for the recovered response records and laboratory video.
5. Confirm the precise model version used for each reported result and relevant collaborator permissions.

The contributor confirms the full experimental logs, LQR initialization and PWM test model are unavailable. [Recovered numeric records and video](12_recovered_records.md) can be inspected without executing hardware. They cannot independently reproduce the paper’s metrics.

