# Colour-Space Analysis

## Objective

Investigate the effectiveness of HSV hue-based
segmentation compared with conventional grayscale
thresholding when copper and substrate regions
have similar luminance.

## Experimental Configuration

- Dataset: 11 DeepPCB image pairs
- Ground-truth defects: 66
- Colour model: RGB and HSV
- Hue threshold: 0.22
- Gaussian colour noise standard deviation: 0.1
- Spatial smoothing: 5 x 5 averaging filter
- Random seed: 1

The original grayscale images are synthetically
colourized to represent copper and substrate
with similar grayscale intensities.

## Colour Representation

| Material | Normalized RGB | Grayscale | HSV Hue |
|---|---|---:|---:|
| Copper | (0.80, 0.45, 0.20) | 0.526 | 0.069 |
| Substrate | (0.15, 0.75, 0.25) | 0.514 | 0.361 |

Grayscale conversion produces nearly identical
intensities for both materials, making fixed
threshold segmentation ineffective.

The HSV hue channel preserves their chromatic
separation, enabling reliable segmentation
using a threshold of 0.22.

## Quantitative Results

| Processing Method | Detected Defects | Recall | False Alarms |
|---|---:|---:|---:|
| Grayscale thresholding | 0/66 | 0.00% | 0 |
| HSV hue thresholding | 65/66 | 98.48% | 4 |
| HSV with colour noise | 65/66 | 98.48% | 9 |
| HSV with noise and smoothing | 64/66 | 96.97% | 4 |

## Key Observations

- Grayscale conversion can discard useful
  chromatic information.
- HSV hue provides effective material separation
  under the selected colour configuration.
- Gaussian colour noise increases false alarms.
- Spatial smoothing reduces false alarms from
  9 to 4, at the cost of one detected defect.
- Colour-space selection and preprocessing
  influence the performance of the detector.

## Limitations

The colour images are synthetically generated
from DeepPCB grayscale images.

The experiment does not establish general
HSV superiority across real PCB materials,
lighting conditions, or camera sensors.

The fixed hue threshold is specific to the
selected experimental colour configuration.

## Reproduction

Experiment:

- `experiments/color_test.m`

Supporting implementations:

- `src/detection/read_board.m`
- `src/detection/find_defects.m`
- `src/detection/check_result.m`
