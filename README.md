# Bilingual MFCC-DTW Speech Recognition

## 1. Project Overview

A MATLAB-based isolated digit speech recognition system supporting both English and Mandarin Chinese digits (0–9).

The system uses Mel-Frequency Cepstral Coefficients (MFCC) for speech feature extraction and Dynamic Time Warping (DTW) for template matching.

A graphical user interface provides language selection, template training, audio recording, and digit recognition.

## 2. Main Features

- English and Mandarin Chinese digit recognition
- Microphone-based speech input
- Audio preprocessing and sample rate normalization
- Voice activity detection
- MFCC feature extraction
- DTW-based template matching
- Speech waveform and spectrogram visualization
- Interactive graphical user interface

## 3. System Workflow

```mermaid
flowchart TD
    A[Audio Recording] --> B[Signal Preprocessing]
    B --> C[Voice Activity Detection]
    C --> D[MFCC Feature Extraction]
    D --> E[DTW Template Matching]
    F[Template Database] --> E
    E --> G[Digit Recognition Result]
```

## 4. Project Demonstration

### Main Interface

![Main Interface](docs/main_interface.png)

### English Digit Recognition

![English Recognition](docs/english_recognition.png)

### Chinese Digit Recognition

![Chinese Recognition](docs/chinese_recognition.png)

### Speech Waveform and Spectrogram

![Speech Analysis](docs/speech_analysis.png)

## 5. Source Files

| File | Description |
|---|---|
| digit_recognition_gui.m | Main GUI and interaction control |
| digit_recognition_gui.fig | GUI layout |
| record_audio.m | Audio recording and visualization |
| train_templates.m | Speech template generation |
| recognize_digit.m | Digit recognition and decision logic |
| extract_mfcc.m | MFCC feature extraction |
| dtw_distance.m | Dynamic Time Warping distance calculation |
| create_mel_filterbank.m | Mel filter bank generation |
| voice_activity_detection.m | Speech endpoint detection |

## 6. Dataset and Template Databases

| File or Directory | Description |
|---|---|
| EnglishSamples/ | English training recordings |
| EnglishTest/ | English test recordings |
| MySamples/ | Chinese training recordings |
| MyTest/ | Chinese test recordings |
| englishDatabase.mat | English feature templates |
| myDatabase.mat | Chinese feature templates |

## 7. Development Environment

- MATLAB R2024b
- Signal Processing Toolbox
- Audio Toolbox
- Windows
- Microphone

## 8. How to Run

1. Download or clone this repository.
2. Open MATLAB.
3. Set the current folder to the project directory.
4. Run the following command:

```matlab
digit_recognition_gui
```

5. Select English or Chinese.
6. Click **Train** to generate speech templates.
7. Click **Record** and speak a digit.
8. Click **Recognize** to display the result.

## 9. Experimental Results

The system achieved 100% recognition accuracy in the reported English and Chinese evaluation runs using locally collected speech samples.

These results are limited to the evaluated recordings and recording conditions. Speaker-independent performance has not been established.

## 10. Technical Improvements

- Standardized the sampling rate to 8 kHz.
- Improved speech endpoint detection.
- Refined audio amplitude normalization.
- Improved MFCC and DTW processing.
- Added bilingual recognition support.
- Reorganized the source code into functional modules.
- Improved the graphical interface and result visualization.

## 11. Future Work

- Speaker-independent recognition
- Evaluation with larger datasets
- Recognition under noisy conditions
- Computational complexity optimization
- Embedded implementation

## 12. Author

Zhou Hanyang

Electronic Information Engineering

Central South University