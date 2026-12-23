
function ufileName = record_audio()

    % Recording parameters
    fs = 8000;      % Sampling rate: 8 kHz
    nBits = 24;     % Bit depth: 24 bits
    nChannels = 1;  % Mono audio

    % Create an audio recorder
    recObj = audiorecorder(fs, nBits, nChannels);

    % Record speech for 2 seconds
    disp('Recording... Please speak.');

    recordblocking(recObj, 2);

    disp('Recording completed.');

    % Retrieve recorded audio
    y = getaudiodata(recObj);

    % Peak amplitude normalization
    y = y / max(max(abs(y)), eps);

    % Fourth-order Butterworth high-pass filter
    % Remove low-frequency noise below 70 Hz
    [b, a] = butter(4, 70/(fs/2), 'high');
    y = filter(b, a, y);

    % Prevent audio clipping
    y = y / max(1, max(abs(y)));

    % Save the recorded audio as a WAV file
    ufileName = 'ceshi.wav';
    audiowrite(ufileName, y, fs, ...
        'BitsPerSample', nBits);

    disp(['Recording saved as ' ufileName]);

    % Display the speech waveform and spectrogram
    figure('Name', 'Recorded Speech Analysis', ...
        'NumberTitle', 'off');

    % Speech waveform
    subplot(2,1,1);
    plot(y);
    title('Recorded Speech Waveform');
    xlabel('Sample Index');
    ylabel('Amplitude');

    % Speech spectrogram
    subplot(2,1,2);
    spectrogram(y, 256, 250, 256, fs, 'yaxis');
    title('Speech Spectrogram');
    xlabel('Time (s)');
    ylabel('Frequency (kHz)');
    cb = colorbar;
cb.Label.String = 'Power/Frequency (dB/Hz)';

end
