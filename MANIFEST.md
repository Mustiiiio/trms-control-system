# Source integrity manifest

Original source hashes; all seven archived artifacts are byte-for-byte identical to the supplied files. The SLX-format LQR ZIP was only given its conventional extension.

| Path | SHA-256 |
|---|---|
| `source/original/LQR/trms_pitch_lqr.slx` | `b39cf13455d58ab47e380b5273a2e43facefc8b044c6eb05f0538f1c30a9d1cf` |
| `source/original/PID_Done/Copy_of_pid3_works_1.slx` | `b556cdba3e2c076ecd669ae9f32298198d809ee97623a3ffec423d07bfe23cb3` |
| `source/original/PID_Done/pid3_works_1.slx` | `1908b301c52577cb8864d3d2c61c73720da3cff5fbb2fcb32d054fd55642d6de` |
| `source/original/PID_Done/pid_model_try/TRMS_Modeling_tf_ss.m` | `7eda5dadfa8f736a3664645c06ea5e8fd71e99d312827d942bc501485f3d84af` |
| `source/original/PID_Done/pid_model_try/arduino_matlab_pid.m` | `55a11a8b3497b882feacb9b9f85f7413693667cba3a2f82d13f8a00fb33d0580` |
| `source/original/PID_Done/pid_model_try/parameters_TRMS.m` | `f7ad9101be432b8ea944fae7f64e42e96a70cac32e4a7ee758543bf5d00d7aca` |
| `source/original/Pitch_Yaw_Control/Pitch_Yaw_Control.ino` | `443a6b6f77103d87d1cec92834577781e4c79ed1ecae8381c4ab8bcf6bf7e30e` |

## Additional records

Original MAT files are not included; SHA-256 hashes identify the supplied inputs.

| Input file | SHA-256 |
|---|---|
| `Lqrk=-1.7.mat` | `8e126f8687281230aa810f10e144d4d9b8b4afab4e48d3f8b1dc2e8600228d96` |
| `lqrk=0.2.mat` | `3b234ec29f5239cfcb9032667436a0a1049d0df26a14aa3377470ce6d82b0301` |

The CSVs, plot, muted video and video still are derived portfolio artifacts.
- `data/processed/gain_negative.csv`: `6e4f811b2b47fcd1128087a81955c28484dbe482498635c34dde901855a7e60c`
- `data/processed/gain_positive.csv`: `6058dd931c770bff80c023641e67ab9f4fbca23b9e631a70ec43f7a35d26e5b4`
- `results/figures/recovered_pitch_comparison.png`: `9d40ac4890731330870bf14a90264fa21b37725f7de78aa5badab9017a2d620d`
- `results/figures/trms_video_still.jpg`: `d8aea285555cd33209e0b3c8bfe7db3303e319f5015ddba37d13d1f1bfb12417`
- `results/videos/trms_lab_demonstration.mp4`: `6417119e7e8eec57013e374f39f06b91328537af8046b17d06ff3b894663e2b9`
