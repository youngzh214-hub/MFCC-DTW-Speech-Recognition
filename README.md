Bilingual MFCC-DTW Speech Recognition

Author: Zhou Hanyang
Major: Electronic Information Engineering
University: Central South University
Project Type: Undergraduate Team Project with Subsequent Individual Improvements
Environment: MATLAB R2024b

⸻

1. Project Overview

This project presents a MATLAB-based spoken digit recognition system using Mel-Frequency Cepstral Coefficients (MFCC) and Dynamic Time Warping (DTW).

The original system was developed as an undergraduate team project based on established speech recognition methods. Subsequent improvements focused on feature extraction, template matching, and recognition reliability.

The current system supports both Chinese and English spoken digits from 0 to 9.

⸻

2. My Contributions

My main contributions focused on computational algorithms, debugging, and optimization.

* DTW Algorithm: Refinement and debugging of the dynamic programming-based template matching algorithm, including distance normalization.
* MFCC Feature Extraction: Refinement and debugging of the feature extraction pipeline, including FFT and Mel filter bank processing.
* Algorithm Optimization: Testing, debugging, and refinement of signal preprocessing, feature normalization, and DTW distance calculation.

⸻

3. System Architecture

Audio Input
     |
Signal Preprocessing
     |
Voice Activity Detection
     |
Framing and Windowing
     |
FFT and Mel Filter Bank
     |
MFCC Feature Extraction
     |
DTW Template Matching
     |
Recognition Result

The system adopts a modular structure that separates audio acquisition, feature extraction, template training, and recognition, facilitating debugging and subsequent improvements.

⸻

4. Core Algorithm Implementation

4.1 Signal Preprocessing

* Sampling rate conversion to 8 kHz.
* High-pass filtering and amplitude normalization.
* Voice Activity Detection (VAD) to remove unnecessary silence.
* Speech framing and windowing.

4.2 MFCC Feature Extraction

The MFCC pipeline consists of:

1. Fast Fourier Transform (FFT).
2. Power spectrum calculation.
3. Mel filter bank processing.
4. Logarithmic transformation.
5. Discrete Cosine Transform (DCT).
6. Feature normalization.

The resulting feature vectors provide a compact representation of speech characteristics.

4.3 Dynamic Time Warping

DTW compares speech feature sequences with different temporal lengths using dynamic programming.

The accumulated matching cost is calculated as:

D(i,j) = d(i,j) + min(
    D(i-1,j),
    D(i,j-1),
    D(i-1,j-1)
)

Here, d(i,j) is the local feature distance, and D(i,j) is the accumulated matching cost.

The recognition result is determined by selecting the reference template with the minimum matching distance.

⸻

5. Computational Characteristics and Architecture Relevance

Although implemented in MATLAB, the system contains computational structures relevant to computer architecture, parallel computing, and hardware-software co-design.

5.1 Numerical Computation and Data Parallelism

The MFCC pipeline involves FFT, vector and matrix operations, filter bank calculations, and DCT.

Feature extraction across different speech frames provides potential opportunities for data-level parallelism.

5.2 Dynamic Programming and Data Dependencies

Each element of the DTW accumulated cost matrix depends on neighboring elements.

For two feature sequences of lengths N and M, conventional DTW requires O(NM) dynamic programming states and O(NM) memory if the complete cost matrix is stored.

These characteristics are relevant to:

* Data dependencies and execution scheduling.
* Memory access patterns and storage efficiency.
* Wavefront-based parallel computation.
* Memory-efficient dynamic programming.

5.3 Performance-Oriented System Design

The computational workload depends on the sampling rate, speech duration, feature dimensionality, and number of reference templates.

Removing unnecessary silence reduces the number of speech frames and potentially decreases the computational workload of MFCC and DTW.

5.4 Potential Hardware Acceleration

Potential acceleration approaches include:

* Parallel MFCC feature extraction.
* FPGA-based FFT acceleration.
* Efficient DTW memory access.
* Parallel dynamic programming architectures.
* Fixed-point numerical representation.

Hardware acceleration and parallel execution have not yet been implemented in the current version.

⸻

6. Debugging and System Optimization

Several issues were investigated during subsequent development and testing.

Issue	Improvement
Inconsistent sampling rates	Unified audio sampling rate
Excessive silent segments	Refined voice activity detection
Inconsistent speech features	Improved feature normalization
Different sequence lengths	Refined DTW distance normalization

The modular implementation allows individual processing stages to be examined separately, helping identify problems in preprocessing, feature extraction, and template matching.

⸻

7. Bilingual Recognition

The system supports two recognition modes:

* Chinese spoken digits.
* English spoken digits.

Each language uses its own speech samples and reference template database while sharing the same MFCC-DTW recognition pipeline.

⸻

8. Graphical User Interface

The MATLAB graphical user interface provides:

* Language selection.
* Reference template training.
* Audio recording.
* Digit recognition.
* Recognition result and status display.

GUI screenshots are available in the docs/ directory.

⸻

9. Repository Structure

MFCC-DTW-Speech-Recognition/
|-- digit_recognition_gui.m
|-- digit_recognition_gui.fig
|-- record_audio.m
|-- voice_activity_detection.m
|-- extract_mfcc.m
|-- create_mel_filterbank.m
|-- dtw_distance.m
|-- train_templates.m
|-- recognize_digit.m
|-- englishDatabase.mat
|-- myDatabase.mat
|-- EnglishSamples/
|-- EnglishTest/
|-- MySamples/
|-- MyTest/
|-- docs/
|-- README.md
|-- .gitignore

Core Computational Modules

File	Function
extract_mfcc.m	MFCC feature extraction
create_mel_filterbank.m	Mel filter bank generation
dtw_distance.m	DTW distance calculation
voice_activity_detection.m	Speech region detection
train_templates.m	Reference template generation
recognize_digit.m	Template matching and recognition

⸻

10. Dataset and Testing

Separate training and testing samples are provided for Chinese and English digits.

Testing focuses on feature consistency, template matching behavior, and recognition functionality.

The dataset is relatively small and consists primarily of personally recorded speech samples. The system is therefore intended as an experimental prototype rather than a large-scale speaker-independent recognition system.

⸻

11. How to Run

Requirements

* MATLAB R2024b.
* Signal Processing Toolbox.
* Microphone for live recording.

Instructions

1. Download or clone the repository.
2. Open MATLAB and set the current folder to the project directory.
3. Run the following command:

digit_recognition_gui

4. Select Chinese or English.
5. Click Train to generate reference templates.
6. Click Record and speak a digit.
7. Click Recognize to display the result.

⸻

12. Future Work

* Profile the execution time of individual computational modules.
* Identify computational and memory-access bottlenecks.
* Investigate parallel MFCC feature extraction.
* Explore memory-efficient and parallel DTW implementations.
* Investigate FPGA-based acceleration of selected computational modules.
* Expand the dataset and evaluate recognition robustness.

⸻

13. Summary

This project demonstrates a bilingual spoken digit recognition system based on MFCC and DTW.

My contributions focused on core algorithm refinement, debugging, and optimization.

The project provides practical experience in numerical computation, digital signal processing, dynamic programming, and algorithm debugging, while offering potential extensions toward parallel computing and hardware acceleration.
