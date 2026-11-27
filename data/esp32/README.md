# ESP32 Physical Inspection Dataset

Original photographs of an ESP32 development board
captured to evaluate the camera-based inspection pipeline.

## Experimental Scenarios

| Reference Image | Test Image | Induced Change |
|---|---|---|
| good.jpg | faulty1.jpg | Paper obstruction |
| wire_good.jpg | wire_faulty.jpg | Metallic wire |
| screw_good.jpg | screw_faulty.jpg | Metallic screw |
| screw2_good.jpg | screw2_faulty.jpg | Screw at an alternative position |

## Purpose

These image pairs evaluate:

- Automatic board localization
- Projective transformation and perspective correction
- Image registration
- Illumination compensation
- RGB-based change detection
- Morphological noise suppression

The introduced objects simulate visible anomalies
rather than actual manufacturing defects.
