# 12 — Recovered response records and laboratory video

## Response data

The two saved Simulink outputs contain numeric pitch, error and time arrays. Both identify the missing PWM test input/output model. No complete run configuration or calibration is available.

| Original file | Gain recorded in diagnostic | Samples | Maximum raw pitch | Final raw pitch |
|---|---:|---:|---:|---:|
| `Lqrk=-1.7.mat` | -1.77698512195214 | 3001 | 268 | 191 |
| `lqrk=0.2.mat` | 0.218648065494263 | 3001 | 277 | 209 |

The two gain values are approximately components of the manuscript's printed K vector. This is a numerical correspondence, not proof of the original controller configuration. The comparison below is descriptive only, not a valid controlled PID–LQR benchmark.

![Recovered pitch records](../results/figures/recovered_pitch_comparison.png)

CSV exports: [negative gain](../data/processed/gain_negative.csv), [positive gain](../data/processed/gain_positive.csv). See [data notes](../data/README.md) for units and provenance.

## Laboratory footage

[View the laboratory demonstration (MP4)](../results/videos/trms_lab_demonstration.mp4)

![Still from the laboratory video](../results/figures/trms_video_still.jpg)

The short phone recording shows the Simulink interface and physical TRMS apparatus. The supplied video has been copied with audio and embedded metadata removed for the portfolio. It is visual context, not a measured performance test; controller identity, motion, and correspondence to the reported metrics are not established.

## Missing assets

The complete raw experimental datasets, original LQR initialization, and PWM test input/output model are unavailable according to the contributor. Consequently the manuscript metrics remain reported rather than independently reproduced. No replacement inputs or initialization have been invented.
