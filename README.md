# FieldCore
Key functions for data mapping, signal generation and analysis in "Fully multiplexed photonic tensor computing".

## Requirements
MATLAB with the Signal Processing Toolbox and the Image Processing Toolbox.

## File Structure
**Data mapping**
- func_img_split.m: data mapping for the optical convolution.
- func_gen_mac_pattern.m: operands for the arithmetic operations.

**Signal generation and recovery**
- func_fdm_tx.m: generation of the frequency-multiplexed signals.
- func_fdm_rx.m: recovery of the frequency-multiplexed signals.

**Analysis**
- func_ideal_conv.m: reference results of the convolution.
- func_precision.m: evaluation of the computing precision.
- func_rise_fall_time.m: evaluation of the weight reprogramming speed.
