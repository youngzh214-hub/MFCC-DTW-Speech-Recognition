
function [combinedFeatures]=extract_mfcc(filename)
    % 读取音频文件
    [y, fs] = audioread(filename);
    % 统一转换为单声道
if size(y, 2) > 1
    y = mean(y, 2);
end

% 统一采样率为8000 Hz
targetFs = 8000;
if fs ~= targetFs
    y = resample(y, targetFs, fs);
    fs = targetFs;
end
    % %双门限法处理
    [y] = voice_activity_detection(y, fs);
    % 预处理：归一化和去除直流分量
    y = y / max(abs(y));  % 归一化到 [-1, 1]
    y = y - mean(y);      % 去除直流分量
    % 预加重
    preEmphasis = 0.97;
    y = filter([1 -preEmphasis], 1, y);
    % 分帧参数
    frameSize = 0.025; % 25 ms
    frameShift = 0.01; % 10 ms
    % 计算帧长度和帧移位
    frameLength = round(frameSize * fs);
    frameStep = round(frameShift * fs);
    % 分帧
    signalLength = length(y);
    numFrames = 1 + floor((signalLength - frameLength) / frameStep);
    indices = repmat(1:frameLength, numFrames, 1) + repmat((0:numFrames-1)'*frameStep, 1, frameLength);
    frames = y(indices);
    % 加窗（汉明窗）
    frames = frames .* hamming(frameLength)';
    % 更新分帧和加窗后的数据
    y = frames;
    % 定义 FFT 的点数
    NFFT = 512;
    % 计算 FFT
    magFrames = abs(fft(y, NFFT, 2));
    % 计算功率谱
    powerFrames = (1 / NFFT) * (magFrames .^ 2);
    % 定义 Mel 滤波器的数量
    numMelFilters = 26;
    % 计算 Mel 滤波器组
    melFilterBank = create_mel_filterbank(numMelFilters, NFFT, fs);
    % 应用 Mel 滤波器组
    melEnergies = powerFrames(:, 1:NFFT/2+1) * melFilterBank';
    % 取对数
    logMelEnergies = log(melEnergies + eps);%Mel频率数据
     % 计算离散余弦变换 (DCT) 以进行谱线能量分析
    dctCoefficients = dct(logMelEnergies, [], 2);
    % 定义要保留的 DCT 系数数量
    numCepstralCoeffs = 13;
    % 截取前 numCepstralCoeffs 个 DCT 系数作为 MFCC
    staticMFCC= dctCoefficients(:, 1:numCepstralCoeffs);

    
   % staticMFCC 是一个 M x N 的矩阵，M是帧数，N是静态MFCC的维数

   % 定义计算差分时使用的窗口长度（必须为大于2的奇数）
    deltaWindowLength = 9; % 默认常用值为9

   % 计算一阶差分 (Delta)
    deltaMFCC = audioDelta(staticMFCC, deltaWindowLength);

    % 计算二阶差分 (Delta-Delta, 在差分的基础上再次计算差分)
     deltaDeltaMFCC = audioDelta(deltaMFCC, deltaWindowLength);

   % 组合所有特征
   combinedFeatures = [staticMFCC, deltaMFCC, deltaDeltaMFCC];
    %save('combinedFeatures.mat', 'combinedFeatures');
    % 查看组合后特征的维度
    %disp(size(combinedFeatures)); % 应为 [帧数, 3*N] (例如 N=13 时，结果为39维)