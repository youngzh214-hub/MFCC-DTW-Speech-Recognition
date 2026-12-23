function [signal1] = voice_activity_detection(signal, fs)
% 输入：signal - 原始语音信号, fs - 采样率
% 输出：signal1 - 检测到的语音信号段

% 预处理
if size(signal, 2) > 1
    signal = mean(signal, 2);  % 多通道转单声道
end
signal = signal - mean(signal);      % 去直流
signal = signal / max(abs(signal));  % 归一化
num_samples = length(signal);        % 统一使用num_samples

% 分帧参数
frame_len = round(0.025 * fs);       % 25ms帧长
frame_shift = round(0.01 * fs);     % 10ms帧移
num_frames = floor((num_samples - frame_len)/frame_shift) + 1;

% 初始化
energy = zeros(num_frames, 1);      % 短时能量
zcr = zeros(num_frames, 1);         % 短时过零率
window = hamming(frame_len);       % 汉明窗

% 计算特征（修正最后一帧处理）
for i = 1:num_frames
    start_idx = (i-1)*frame_shift + 1;
    end_idx = start_idx + frame_len - 1;
    
    % 正确处理最后一帧
    if end_idx > num_samples
        frame = [signal(start_idx:end); zeros(end_idx - num_samples, 1)];
    else
        frame = signal(start_idx:end_idx);
    end
    
    frame_win = frame .* window;
    energy(i) = log(sum(frame_win.^2) + eps);  % 对数能量
    zcr(i) = sum(abs(diff(sign(frame_win)))) / (2 * frame_len); % 过零率
end

% 特征平滑
energy_smooth = movmean(energy, 5);
zcr_smooth = movmean(zcr, 5);

% 自适应阈值计算
noise_frames = max(1, round(0.05 * num_frames));
energy_noise = mean(energy_smooth(1:noise_frames));
zcr_noise = mean(zcr_smooth(1:noise_frames));
energy_std = std(energy_smooth(1:noise_frames));
zcr_std = std(zcr_smooth(1:noise_frames));

% 阈值设置（使用元素级逻辑运算）
energy_th_high = max(energy_noise + 3 * energy_std, max(energy_smooth) - 4);
energy_th_low = max(energy_noise + 1.5 * energy_std, max(energy_smooth) - 6);
zcr_th = zcr_noise + 0.5 * zcr_std;

% 语音激活检测（使用|代替||）
speech_flags = (energy_smooth > energy_th_high) | ...
              ((energy_smooth > energy_th_low) & (zcr_smooth < zcr_th));

% 查找语音段
start_frame = find(speech_flags, 1, 'first');
end_frame = find(speech_flags, 1, 'last');

% 处理无语音情况
if isempty(start_frame) || isempty(end_frame)
    signal1 = [];
    warning('未检测到有效语音段');
else
    % 边界安全处理
    padding = round(0.05 * fs);
start_sample = max(1, (start_frame-1)*frame_shift + 1 - padding);
end_sample = min(num_samples, (end_frame-1)*frame_shift + frame_len + padding);
    
    % 提取语音信号
    signal1 = signal(start_sample:end_sample);
end
end



