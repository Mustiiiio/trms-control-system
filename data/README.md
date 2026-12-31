# Recovered response records

Two saved MATLAB Simulink output files were supplied after the initial source audit. They refer to the missing model `pwm_test_input_output.slx` (version 1.10). Numeric arrays have been exported to CSV; the original MAT files are not distributed here because their saved metadata includes local system and user details.

| Column | Meaning |
|---|---|
| tout_s | Logged Simulink output time, seconds, 0–30 s at 0.01 s steps |
| pitch_raw | Saved integer pitch signal; physical unit and calibration not verified |
| error_logged | Saved error field; reference, units and computation not verified |

Each record contains 3,001 samples. The arrays are aligned by equal length and sample order to tout; independent timing is not verifiable. Gains are extracted values from the saved model diagnostic, not inferred from filenames. The archived MATs also contain a lower-rate clock array, omitted because its alignment is not established.

The data cannot be reliably linked to a specific hardware or simulation run in the paper. They do not establish full-state LQR, do not substitute for the missing initialization or test model, and must not be used to recompute the paper's performance metrics without the missing reference and calibration.
