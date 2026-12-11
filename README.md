# FieldCore
Key functions for data mapping, signal generation and analysis in "Fully multiplexed photonic tensor computing".
## Requirements
MATLAB with the Signal Processing Toolbox and the Image Processing Toolbox.
## File Structure
func_img_split.m: splits an image into four sequences with a 2 x 2 sliding window, one for each input port.  
func_ideal_conv.m: ideal outputs of the four 2 x 2 kernels, used as the reference, and the edge map fused from them.  
func_fdm_tx.m: pulse shaping and up-conversion of the symbol sequences onto the RF subcarriers, for the four input ports.  
func_fdm_rx.m: down-conversion, matched filtering and sampling of every RF subcarrier.  
func_gen_mac_pattern.m: staircase operands used in the addition and MAC tests.  
func_precision.m: computational precision, SNR, RMSE and ENOB.  
func_rise_fall_time.m: 10%-90% rise and fall times of a square-wave response.  
