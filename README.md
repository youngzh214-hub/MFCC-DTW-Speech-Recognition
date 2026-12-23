# Bilingual MFCC-DTW Speech Recognition

**Author:** Zhou Hanyang  
**Major:** Electronic Information Engineering  
**University:** Central South University  
**Development Environment:** MATLAB R2024b  
**Project Type:** Independent Undergraduate Project

## 1. Project Overview

This project is a bilingual isolated-digit speech recognition system based on Mel-Frequency Cepstral Coefficients (MFCC) and Dynamic Time Warping (DTW).

The system supports the recognition of spoken digits from 0 to 9 in both English and Chinese.

It integrates audio acquisition, signal preprocessing, feature extraction, template matching, and a graphical user interface into a complete recognition system.

The project was independently developed by me, from algorithm implementation and system design to debugging, testing, and subsequent optimization.

## 2. Individual Contributions

I was responsible for the entire development process, including:

- Designing the complete speech recognition pipeline.
- Implementing audio acquisition and signal preprocessing.
- Implementing voice activity detection (VAD).
- Constructing Mel filter banks and extracting MFCC features.
- Implementing DTW-based sequence matching.
- Collecting English and Chinese speech samples.
- Designing and implementing the MATLAB GUI.
- Integrating the bilingual recognition system.
- Debugging, testing, and optimizing the recognition pipeline.

Through this project, I gained practical experience in algorithm implementation, numerical computation, modular software design, and systematic debugging.

## 3. System Architecture

The recognition pipeline consists of the following stages:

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
    Digit Recognition Result

The training and recognition processes are implemented as separate modules.

English and Chinese recognition use separate speech datasets and template databases.

## 4. Core Algorithm Implementation

### 4.1 Signal Preprocessing

The preprocessing stage prepares the recorded speech signal for subsequent feature extraction.

The main operations include:

- Sampling rate standardization to 8 kHz.
- High-pass filtering.
- Amplitude normalization.
- Removal of unnecessary silence through voice activity detection.

These operations improve the consistency of speech signals collected under different recording conditions.

### 4.2 MFCC Feature Extraction

MFCC is used to represent the spectral characteristics of speech signals.

The feature extraction process includes:

1. Signal framing and windowing.
2. Fast Fourier Transform (FFT).
3. Power spectrum calculation.
4. Mel filter bank processing.
5. Logarithmic transformation.
6. Discrete Cosine Transform (DCT).

The resulting feature sequences are used for subsequent template matching.

### 4.3 Dynamic Time Warping

DTW is used to compare speech feature sequences with different temporal lengths.

The algorithm calculates the accumulated matching cost between feature sequences using dynamic programming.

This allows the system to recognize speech samples with variations in speaking speed and duration.

The final recognition result is determined by selecting the template with the minimum matching distance.

## 5. Computational Characteristics and Architecture Relevance

Beyond speech recognition, this project involves several computational problems relevant to computer architecture, parallel processing, and hardware-software co-design.

### 5.1 Numerical Computation and Data Parallelism

The MFCC feature extraction pipeline involves repeated numerical operations, including:

- FFT-based frequency-domain computation.
- Matrix and vector operations.
- Mel filter bank calculations.
- Frame-based signal processing.

Since individual speech frames can be processed independently during several stages, the algorithm provides opportunities for data-level parallelism and parallel execution.

### 5.2 Dynamic Programming and Data Dependencies

DTW involves repeated distance calculations and dynamic programming.

The accumulated cost matrix contains dependencies between neighboring elements, making the computation relevant to:

- Data dependency analysis.
- Computational complexity.
- Memory access patterns.
- Parallel execution strategies.

These characteristics provide an opportunity to investigate how algorithm structure influences execution efficiency.

### 5.3 Performance-Oriented System Design

During development, I investigated factors affecting recognition reliability and computational behavior, including:

- Inconsistent sampling rates.
- Unnecessary silence in speech signals.
- Feature sequence length.
- Feature normalization.
- Template matching behavior.

The project helped me understand the relationship between algorithm design, data representation, and system performance.

### 5.4 Potential Hardware Acceleration

Although the current system is implemented in MATLAB, several computational stages could potentially benefit from hardware acceleration.

Possible future extensions include:

- Parallel processing of speech frames.
- Hardware acceleration of FFT computation.
- Optimization of DTW computation.
- Fixed-point arithmetic implementation.
- FPGA-based signal processing.
- Comparison of software and hardware execution performance.

These extensions are particularly relevant to my interests in computer architecture, digital hardware, and efficient computing systems.

Hardware acceleration and parallel execution have not yet been implemented in the current version.

## 6. Debugging and System Optimization

During development and testing, I identified several factors that affected recognition performance.

### Sampling Rate Inconsistency

Speech samples with different sampling rates caused inconsistencies in feature extraction.

I standardized the sampling rate before feature extraction to improve compatibility between training and testing samples.

### Silence Interference

Excessive silence introduced unnecessary feature frames and affected template matching.

I improved the voice activity detection process to reduce this interference.

### Feature and Distance Processing

I investigated feature normalization and DTW distance calculation to improve the consistency of comparisons between speech samples.

### System Integration

I separated the major processing stages into individual MATLAB functions to improve readability, maintainability, and debugging efficiency.

## 7. Bilingual Recognition

The system supports two recognition modes:

| Language | Recognition Range |
|----------|-------------------|
| English  | Digits 0-9        |
| Chinese  | Digits 0-9        |

Each language uses an independent template database.

The recognition language can be selected directly through the graphical user interface.

## 8. Graphical User Interface

The MATLAB GUI provides the following functions:

- Language selection.
- Template training.
- Speech recording.
- Digit recognition.
- Recognition result display.

The interface integrates the complete recognition workflow into a single application.

Demonstration screenshots are available in the `docs` directory.

## 9. Repository Structure

    MFCC-DTW-Speech-Recognition/
    |
    |-- digit_recognition_gui.m
    |-- digit_recognition_gui.fig
    |-- record_audio.m
    |-- voice_activity_detection.m
    |-- create_mel_filterbank.m
    |-- extract_mfcc.m
    |-- dtw_distance.m
    |-- train_templates.m
    |-- recognize_digit.m
    |
    |-- englishDatabase.mat
    |-- myDatabase.mat
    |
    |-- EnglishSamples/
    |-- EnglishTest/
    |-- MySamples/
    |-- MyTest/
    |-- docs/
    |
    |-- README.md
    |-- .gitignore

## 10. Dataset and Testing

The repository includes English and Chinese speech samples for template training and independent testing.

The training and testing samples are stored in separate directories.

The current dataset is relatively small and primarily based on personal speech recordings.

Therefore, the project focuses on isolated-digit recognition and algorithm implementation rather than large-scale, speaker-independent speech recognition.

## 11. How to Run

### Requirements

- MATLAB R2024b or a compatible version.
- Signal Processing Toolbox.
- A microphone for live speech recording.

### Instructions

1. Download or clone this repository.
2. Open the project directory in MATLAB.
3. Set the project directory as the current folder.
4. Run the following command:

       digit_recognition_gui

5. Select English or Chinese.
6. Click Train to generate the corresponding template database.
7. Click Record to record a spoken digit.
8. Click Recognize to obtain the recognition result.

## 12. Future Work

Potential improvements include:

- Expanding the dataset to multiple speakers.
- Improving robustness under noisy conditions.
- Evaluating recognition accuracy using larger test datasets.
- Measuring the execution time of individual algorithm stages.
- Analyzing computational bottlenecks.
- Exploring parallel implementations of MFCC and DTW.
- Investigating FPGA-based acceleration.

## 13. Summary

This independent project provided me with practical experience in developing a complete signal processing and pattern recognition system.

In addition to speech recognition, it strengthened my understanding of numerical algorithms, computational data dependencies, system optimization, and modular software design.

I am interested in further exploring the relationship between algorithm implementation, computer architecture, and efficient hardware execution.
