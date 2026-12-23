% 定义 Mel 滤波器组计算函数
function melFilterBank = create_mel_filterbank(numFilters, NFFT, fs)
    % 计算 Mel 滤波器组
    lowFreq = 0;
    highFreq = fs / 2;
    lowMel = hz2mel(lowFreq);
    highMel = hz2mel(highFreq);
    melPoints = linspace(lowMel, highMel, numFilters + 2);
    hzPoints = mel2hz(melPoints);
    
   bin = floor(NFFT * hzPoints / fs) + 1;
bin = max(1, min(bin, floor(NFFT/2) + 1)); % 确保所有索引值至少为1
    melFilterBank = zeros(numFilters, floor(NFFT/2 + 1));
    
    for m = 2:numFilters+1
        melFilterBank(m-1, bin(m-1):bin(m)) = (0:(bin(m)-bin(m-1))) / (bin(m)-bin(m-1));
        melFilterBank(m-1, bin(m):bin(m+1)) = (bin(m+1)-(bin(m):bin(m+1))) / (bin(m+1)-bin(m));
    end
end
