# Physical PCB Inspection Results

Experimental evaluation of the camera-based inspection
pipeline using an ESP32 development board.

## Experimental Results

| Test Scenario | Detected Regions | False Alarms |
|---|---:|---:|
| Unchanged board | 0 | 0 |
| Paper obstruction | 1 | 0 |
| Metallic wire | 5 | 1 |
| Screw - Position 1 | 4 | 1 |
| Screw - Position 2 | 2 | 0 |

## Observations

- Automatic board localization and perspective correction
  enable comparison between separately captured photographs.
- Morphological processing suppresses isolated noise.
- Metallic reflections can introduce false detections.
- A single physical anomaly may produce multiple
  disconnected detection regions.
- Controlled illumination improves inspection reliability.

These experiments evaluate visible surface anomalies,
not actual PCB manufacturing defects.
