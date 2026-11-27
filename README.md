# PCB Defect Inspection

A MATLAB-based Automated Optical Inspection (AOI) system for detecting PCB defects through classical digital image processing, without machine learning.

The system evaluates template-based defect detection on the DeepPCB dataset and extends the approach to camera-based inspection of a physical ESP32 development board.

## 1. Live PCB Inspection

An interactive MATLAB application captures reference and test photographs and automatically localizes visible anomalies.

![Live PCB Inspection](results/real_board/photo_paper_found.png)

The application integrates automatic board localization, perspective correction, image registration, illumination compensation and morphological processing.

---

## 2. Template-Based Defect Detection

The algorithm compares a test PCB image against a defect-free reference to identify missing and extra copper.

### Processing Pipeline

- Image alignment using 2-D DFT phase correlation.
- Binary thresholding and image subtraction.
- D8 distance-based edge tolerance.
- Connected-component analysis.
- Defect localization using bounding boxes.

### Experimental Results

| Metric | Result |
|---|---:|
| DeepPCB image pairs | 11 |
| Ground-truth defects | 66 |
| Detected defects | 65 |
| Missed defects | 1 |
| False alarms | 4 |
| Defect recall | **98.48%** |

The evaluation uses overlap-based matching with ground-truth annotations on the selected DeepPCB subset.

[Detailed detection results](results/baseline/README.md)

---

## 3. Image Restoration and Robustness

The detection algorithm was evaluated under seven simulated image degradation conditions.

| Degradation | Restoration Technique | Before | After |
|---|---|---:|---:|
| Low resolution | Unsharp masking | 57 | 64 |
| Gaussian noise | Median filtering | 65 | 64 |
| Salt-and-pepper noise | Median filtering | 64 | 64 |
| Dim illumination | Contrast stretching | 0 | 65 |
| Uneven illumination | Gaussian low-pass filtering | 56 | 61 |
| Periodic interference | Notch filtering | 45 | 65 |
| Gaussian blur | Unsharp masking | 52 | 62 |

Values represent detected defects out of 66.

Median filtering reduced false alarms under 20% salt-and-pepper noise from 192 to 6.

[Detailed robustness results](results/robustness/README.md)

---

## 4. Mathematical Morphology

The D8 distance-based edge tolerance was alternatively implemented using dilation and erosion with a 5 x 5 square structuring element.

Both implementations produced identical defect masks across all 11 evaluated image pairs.

- Pixel-wise difference: 0
- Defects detected by both methods: 65/66

[Detailed morphology results](results/morphology/README.md)

---

## 5. Colour-Space Analysis

Grayscale and HSV hue-based segmentation were compared using synthetically colourized PCB images with similar copper and substrate luminance.

| Method | Detected Defects | False Alarms |
|---|---:|---:|
| Grayscale | 0/66 | 0 |
| HSV hue | 65/66 | 4 |
| HSV with colour noise | 65/66 | 9 |
| HSV with noise and smoothing | 64/66 | 4 |

HSV hue preserves chromatic information that grayscale conversion can discard.

[Detailed colour-space results](results/color_analysis/README.md)

---

## 6. Physical PCB Inspection

### Perspective Correction and Change Detection

![Inspection Pipeline](results/real_board/photo_test.png)

The board corners are extracted automatically using morphological operations. A projective transformation corrects perspective distortion before RGB-based change detection.

### Metallic Wire Detection

![Wire Detection](results/real_board/photo_wire_found.png)

### Screw Detection — Position 1

![Screw Detection](results/real_board/photo_screw_found.png)

Metallic reflections and shadows can produce additional detection regions.

### Screw Detection — Position 2

![Screw Detection](results/real_board/photo_screw_found_2.png)

With controlled illumination, both detected regions correspond to the introduced object.

### Unchanged Board

![Negative Control](results/real_board/photo_no_defect.png)

No anomalies were detected when the board remained unchanged.

### Experimental Summary

| Scenario | Detected Regions | False Alarms |
|---|---:|---:|
| Paper obstruction | 1 | 0 |
| Unchanged board | 0 | 0 |
| Metallic wire | 5 | 1 |
| Screw — Position 1 | 4 | 1 |
| Screw — Position 2 | 2 | 0 |

The physical experiments evaluate visible surface anomalies rather than actual manufacturing defects.

[Detailed physical inspection results](results/real_board/README.md)

---

## 7. Repository Structure

    PCB-Defect-Inspection/
    ├── src/
    │   ├── detection/
    │   ├── restoration/
    │   └── camera/
    ├── experiments/
    ├── data/
    │   ├── deeppcb/
    │   └── esp32/
    ├── results/
    ├── scripts/
    ├── setup.m
    └── README.md

## 8. Tools and Technologies

- MATLAB
- Image Processing Toolbox
- Fourier transforms and phase correlation
- Mathematical morphology
- Spatial and frequency-domain filtering
- RGB and HSV colour spaces
- Projective transformations
- Camera integration and GUI development

## 9. Running the Project

Open the repository root in MATLAB and initialize
the project paths:

    setup

Launch the interactive inspection application:

    pcb_app

Live camera capture requires compatible webcam support.

DeepPCB benchmark images must be obtained separately.
See [dataset instructions](data/deeppcb/README.md).

Runtime verification of the reorganized repository
is pending.

## 10. Limitations

- Benchmark evaluation is limited to 11 image pairs.
- Edge tolerance may suppress defects on thin copper tracks.
- Metallic reflections can introduce false detections.
- Controlled illumination improves inspection reliability.
- Random noise experiments may produce slightly different
  results in MATLAB and Octave.

## Dataset Reference

[DeepPCB — Online PCB Defect Detector on a New PCB Defect Dataset](https://github.com/tangsanli5201/DeepPCB)
