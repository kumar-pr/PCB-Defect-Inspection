# Robustness Evaluation

## Objective

Evaluate the sensitivity of template-based PCB defect
detection to image degradation and investigate the
effectiveness of spatial and frequency-domain
restoration techniques.

## Experimental Methodology

- Dataset: 11 DeepPCB image pairs
- Ground-truth defects: 66
- Degradation models: 7
- Experimental configurations: 24, including baseline
- Random seed: 1
- Evaluation metrics: Detected defects and false alarms

The detection algorithm remains unchanged across
all restoration experiments.

## Quantitative Results

| Degradation | Detected Before | False Alarms Before | Restoration | Detected After | False Alarms After |
|---|---:|---:|---|---:|---:|
| Low resolution (1/4 scale) | 57 | 10 | Unsharp masking | 64 | 11 |
| Gaussian noise | 65 | 21 | Median 5x5 | 64 | 6 |
| Salt-and-pepper noise (20%) | 64 | 192 | Median 3x3 | 64 | 6 |
| Dim illumination | 0 | 32 | Contrast stretching | 65 | 4 |
| Uneven illumination | 56 | 36 | Gaussian low-pass | 61 | 6 |
| Periodic interference | 45 | 49 | Frequency-domain notch filter | 65 | 4 |
| Gaussian blur | 52 | 9 | Unsharp masking | 62 | 4 |

## Alternative Restoration Techniques

Not every restoration technique improves detection.

| Degradation | Restoration | Detected | False Alarms |
|---|---|---:|---:|
| Gaussian noise | Averaging filter 5x5 | 62 | 10 |
| Dim illumination | Histogram equalization | - | 734 |

## Key Observations

- Median filtering substantially suppresses
  impulsive noise while preserving defect recall.
- Contrast stretching restores detection under
  reduced illumination.
- Frequency-domain notch filtering suppresses
  periodic interference.
- Unsharp masking improves defect recovery in
  blurred and low-resolution images.
- Restoration can introduce trade-offs between
  defect sensitivity and false alarms.
- Inappropriate enhancement techniques can
  significantly degrade inspection performance.

## Reproduction

Experiment: `experiments/stress_test.m`

Supporting modules:

- `src/restoration/damage_image.m`
- `src/restoration/clean_image.m`
- `src/detection/find_defects.m`
- `src/detection/check_result.m`

## Limitations

The degradations are synthetically generated.
These results characterize performance on the
selected evaluation subset, rather than all
possible industrial imaging conditions.
