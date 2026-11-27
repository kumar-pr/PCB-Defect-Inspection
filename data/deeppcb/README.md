# DeepPCB Dataset

## Source

- Repository: https://github.com/tangsanli5201/DeepPCB
- Paper: Online PCB Defect Detector On A New PCB Defect Dataset
- Reference: https://arxiv.org/abs/1902.06197

## Evaluation Subset

The experiments use 11 image pairs containing
66 annotated defects.

| Board ID | Annotated Defects |
|---|---:|
| 20085291 | 9 |
| 12100000 | 7 |
| 44000011 | 8 |
| 90100000 | 6 |
| 50600050 | 5 |
| 00041200 | 5 |
| 12000001 | 9 |
| 12300060 | 6 |
| 13000198 | 4 |
| 77000100 | 4 |
| 92000111 | 3 |
| **Total** | **66** |

## Expected File Structure

For each board ID, place the following three files
in this directory:

- `<id>_temp.jpg` — Defect-free reference image
- `<id>_test.jpg` — Test image
- `<id>.txt` — Ground-truth annotations

## Attribution and Usage

DeepPCB is a third-party research dataset.
All rights remain with the original authors.

Obtain the images and annotations from the official
DeepPCB repository and follow its usage conditions.
