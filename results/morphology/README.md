# Mathematical Morphology Validation

## Objective

Experimentally validate the equivalence between
chessboard distance (D8) based edge tolerance and
morphological dilation and erosion.

## Mathematical Foundation

The chessboard distance between two pixels is:

$$
D_8(p,q)=\max(|x_p-x_q|,|y_p-y_q|)
$$

A 5 x 5 square structuring element represents
a chessboard distance neighbourhood of radius 2.

Let T denote the binary reference copper mask,
S denote the binary test copper mask, and B denote
the structuring element.

### Extra Copper Detection

Extra copper is retained only outside the
dilated reference copper region.

$$
M_{\text{extra}}=S\cap(T\oplus B)^c
$$

### Missing Copper Detection

Missing copper is retained only inside the
eroded reference copper region.

$$
M_{\text{missing}}=S^c\cap(T\ominus B)
$$

## Experimental Configuration

- Dataset: 11 DeepPCB image pairs
- Ground-truth defects: 66
- Distance metric: Chessboard distance (D8)
- Edge tolerance: 2 pixels
- Structuring element: 5 x 5 square

## Quantitative Results

| Metric | D8-Based Method | Morphological Method |
|---|---:|---:|
| Defects detected | 65 | 65 |
| Defect recall | 98.48% | 98.48% |
| Missed defects | 1 | 1 |

| Equivalence Test | Differing Pixels |
|---|---:|
| Distance neighbourhood vs. dilation | 0 |
| Distance interior vs. erosion | 0 |

Pixel-wise equivalence was observed across all
11 evaluated reference images.

## Interpretation

The experiment establishes that the morphological
formulation reproduces the distance-based edge
tolerance for the selected structuring element.

This provides an alternative implementation using
standard binary morphological operations without
changing the observed detection performance.

## Limitations

Edge tolerance may suppress genuine defects on
very thin copper tracks.

Computational performance was not benchmarked;
equivalent detection results do not establish
equivalent execution time.

## Reproduction

Experiment:

- `experiments/morphology_demo.m`

Supporting implementations:

- `src/detection/find_defects.m`
- `src/detection/find_defects_morph.m`
- `src/detection/check_result.m`
