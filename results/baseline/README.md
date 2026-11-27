# Baseline Detection Results

## Experimental Setup

The template-based defect detection algorithm was
evaluated on 11 image pairs from the DeepPCB test
split, containing 66 annotated defects.

## Quantitative Results

| Board ID | Ground Truth | Detected | Missed | False Alarms |
|---|---:|---:|---:|---:|
| 20085291 | 9 | 9 | 0 | 0 |
| 12100000 | 7 | 6 | 1 | 0 |
| 44000011 | 8 | 8 | 0 | 0 |
| 90100000 | 6 | 6 | 0 | 0 |
| 50600050 | 5 | 5 | 0 | 0 |
| 00041200 | 5 | 5 | 0 | 0 |
| 12000001 | 9 | 9 | 0 | 0 |
| 12300060 | 6 | 6 | 0 | 0 |
| 13000198 | 4 | 4 | 0 | 4 |
| 77000100 | 4 | 4 | 0 | 0 |
| 92000111 | 3 | 3 | 0 | 0 |
| **Total** | **66** | **65** | **1** | **4** |

## Performance Summary

- Defect recall: 98.48% (65/66)
- Missed defects: 1
- False alarms: 4
- Evaluated image pairs: 11
- Machine learning or training: None

## Evaluation Protocol

A ground-truth defect is considered detected when
a predicted bounding box overlaps its annotation
and matches its copper anomaly category
(extra or missing copper).

This is an overlap-based evaluation rather than
a standard one-to-one IoU-based benchmark.

## Visualization Legend

- Red: Detected extra copper
- Blue: Detected missing copper
- Green: Ground-truth annotation

## Limitations

The missed defect occurs on a thin copper track.
All four false alarms occur on board 13000198.

The evaluation is limited to an 11-image subset
and does not establish performance across the
complete DeepPCB dataset.

## Reproduction

The evaluation and annotated result images can
be generated using:

- `experiments/main.m`
- `experiments/save_outputs.m`

Dataset preparation instructions are available
in `data/deeppcb/README.md`.
