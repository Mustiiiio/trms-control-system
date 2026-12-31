# 10 — Source review notes

## Inspected inventory

Seven original source artifacts: three MATLAB scripts, three Simulink models and one Arduino sketch. The separately uploaded LQR ZIP is itself a valid SLX-format package; it is preserved byte-for-byte under its conventional .slx extension. Generated slprj caches and .slxc files are excluded, as is a collaborator's course report containing personal student information.

## Static model inspection

| File | Observed evidence | Remaining uncertainty |
|---|---|---|
| pid3_works_1.slx | Active standard PID blocks: P/I/D = 0/0.9/0.2 and 8/4.5/5; Arduino Mega 2560; fixed-step setting 0.01 s; model stop time 60 s | Exact association with manuscript experiment and runtime behavior |
| Copy_of_pid3_works_1.slx | Similar model variant; standard PID blocks commented; external fod/Fractional PID controller reference | External dependency and purpose of this variant |
| trms_pitch_lqr.slx | Encoder feedback, gain block K, sum, direction logic and PWM; saved board None | No supplied K or seven-state feedback implementation; filename alone cannot verify LQR |

The SMC subsystem is commented out in both PID models. It is development evidence, not proof of experimental SMC benchmarking.

## Script and firmware review

- parameters_TRMS.m provides constants and transfer-function expressions; TRMS_Modeling_tf_ss.m consumes them and constructs separate pitch (2-state) and yaw (3-state) models. These are not the manuscript's 7-state system.
- The hardware MATLAB script uses a fixed assumed sample time without explicit cycle timing, encoder counts without a clearly implemented angular conversion, and different gains from the documented final pitch PID model. Its while loop lacks a demonstrated motor-safe shutdown path; its integral and saturation behavior need review.
- The Arduino sketch uses serial integer commands, encoder readings and duty-cycle clipping. The commanded pitch/yaw values appear to be passed to opposite named motor channels; verify against actual wiring. Confirm command framing, loss-of-communication behavior and motor-safe shutdown before any use.
- The LQR model's gain K is unresolved; the sole encoder input does not demonstrate full seven-state feedback. The original manuscript's 7×2 B, scalar R and 1×7 K ambiguity remains unresolved.

All source findings are static; no controller behavior or historical authorship is inferred solely from filenames. Two response records have since been extracted for descriptive plotting; no manuscript performance metrics were recomputed. See [recovered records](12_recovered_records.md). A supervised review of wiring, mechanical limits, electrical limits and emergency shutdown is required before physical tests.

