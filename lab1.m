% 1. 实验数据准备
% 1.1 读入音频数据
[y, Fs] = audioread('Hum.wav');
y = y';%转置后方便后续处理
y = y(1:400);%作信号截断处理，方便后续效果展示

% 1.2 根据音频信号构建正弦信号和方波信号
% 获取音频信号的长度和时间序列
audioLength = length(y);
audioTime = (0:audioLength-1)/Fs;

% 构建正弦信号
f = 100; % 设定正弦信号频率
sin_signal = sin(2*pi*f*audioTime);

% 构建方波信号
square_signal = square(2*pi*f*audioTime);

% 显示读入的音频信号波形
figure;
subplot(3,1,1);
plot(audioTime, y);
title('原始音频信号时域图');
xlabel('时间');
ylabel('幅度');

% 显示构建的正弦信号波形
subplot(3,1,2);
plot(audioTime, sin_signal);
title('构建的正弦信号时域图');
xlabel('时间');
ylabel('幅度');

% 显示构建的方波信号波形
subplot(3,1,3);
plot(audioTime, square_signal);
title('构建的方波信号时域图');
xlabel('时间');
ylabel('幅度');

% 播放原始音频信号前显示音频信号特征
disp('原始音频信号特征：');
fprintf('采样频率：%d Hz\n', Fs);
fprintf('信号长度：%d 个样本点\n', length(y));

% 播放原始音频信号
sound(y, Fs);
%% 

% 2. 进行离散时间信号的时域运算
% 2.1 信号相加
% 音频信号与正弦信号相加
added_signal1 = y + sin_signal;

% 音频信号与方波信号相加
added_signal2 = y + square_signal;

% 正弦信号与方波信号相加
added_signal3 = sin_signal + square_signal;

% 显示相加前后对比图
figure;
subplot(3,2,1);
plot(audioTime, y);
title('原始音频信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,2);
plot(audioTime, added_signal1);
title('音频信号与正弦信号相加结果');
xlabel('时间');
ylabel('幅度');

subplot(3,2,3);
plot(audioTime, sin_signal);
title('原始正弦信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,4);
plot(audioTime, added_signal3);
title('正弦信号与方波信号相加结果');
xlabel('时间');
ylabel('幅度');

subplot(3,2,5);
plot(audioTime, square_signal);
title('原始方波信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,6);
plot(audioTime, added_signal2);
title('音频信号与方波信号相加结果');
xlabel('时间');
ylabel('幅度');

% 播放处理后音频信号
sound(added_signal1 , Fs);

%% 

% 2.2 信号相乘
multiplied_signal1 = y.*sin_signal;
multiplied_signal2 = y.*square_signal;
multiplied_signal3 = sin_signal.*square_signal;

% 显示相乘前后对比图
figure;
subplot(3,2,1);
plot(audioTime, y);
title('原始音频信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,2);
plot(audioTime, multiplied_signal1);
title('音频信号与正弦信号相乘结果');
xlabel('时间');
ylabel('幅度');

subplot(3,2,3);
plot(audioTime, sin_signal);
title('原始正弦信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,4);
plot(audioTime, multiplied_signal3);
title('正弦信号与方波信号相乘结果');
xlabel('时间');
ylabel('幅度');

subplot(3,2,5);
plot(audioTime, square_signal);
title('原始方波信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,6);
plot(audioTime, multiplied_signal2);
title('音频信号与方波信号相乘结果');
xlabel('时间');
ylabel('幅度');

%% 

% 2.3 信号移位
shifted_signal = circshift(y, 1000);
shifted_sin = circshift(sin_signal, 1000);
shifted_square = circshift(square_signal, 1000);

% 显示移位前后对比图
figure;
subplot(3,2,1);
plot(audioTime, y);
title('原始音频信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,2);
plot(audioTime, shifted_signal);
title('音频信号移位结果');
xlabel('时间');
ylabel('幅度');

subplot(3,2,3);
plot(audioTime, sin_signal);
title('原始正弦信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,4);
plot(audioTime, shifted_sin);
title('正弦信号移位结果');
xlabel('时间');
ylabel('幅度');

subplot(3,2,5);
plot(audioTime, square_signal);
title('原始方波信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,6);
plot(audioTime, shifted_square);
title('方波信号移位结果');
xlabel('时间');
ylabel('幅度');
%% 

% 3. 实现 DFT、FFT 及 IDFT
% 3.1 DFT 实现（运行时间较长）
% 对音频信号进行 DFT
N = length(y);
k = 0:N-1;
n = 0:N-1;
dft_result = zeros(1,N);
for kk = k
    sum_term = 0;
    for nn = n
        sum_term = sum_term + y(nn+1)*exp(-1i*2*pi*kk*nn/N);
    end
    dft_result(kk+1) = sum_term;
end

% 对正弦信号进行 DFT
dft_sin_result = zeros(1,N);
for kk = k
    sum_term = 0;
    for nn = n
        sum_term = sum_term + sin_signal(nn+1)*exp(-1i*2*pi*kk*nn/N);
    end
    dft_sin_result(kk+1) = sum_term;
end

% 对方波信号进行 DFT
dft_square_result = zeros(1,N);
for kk = k
    sum_term = 0;
    for nn = n
        sum_term = sum_term + square_signal(nn+1)*exp(-1i*2*pi*kk*nn/N);
    end
    dft_square_result(kk+1) = sum_term;
end

% 显示 DFT 结果的幅度谱及原始信号对比图
figure;
subplot(3,2,1);
plot(audioTime, y);
title('原始音频信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,2);
plot(abs(dft_result));
title('音频信号 DFT 幅度谱');
xlabel('频率索引');
ylabel('幅度');

subplot(3,2,3);
plot(audioTime, sin_signal);
title('原始正弦信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,4);
plot(abs(dft_sin_result));
title('正弦信号 DFT 幅度谱');
xlabel('频率索引');
ylabel('幅度');

subplot(3,2,5);
plot(audioTime, square_signal);
title('原始方波信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,6);
plot(abs(dft_square_result));
title('方波信号 DFT 幅度谱');
xlabel('频率索引');
ylabel('幅度');
%% 

% 3.2 FFT 实现
fft_result = fft(y);
fft_sin_result = fft(sin_signal);
fft_square_result = fft(square_signal);

% 显示 FFT 结果的幅度谱及原始信号对比图
figure;
subplot(3,2,1);
plot(audioTime, y);
title('原始音频信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,2);
plot(abs(fft_result));
title('音频信号 FFT 幅度谱');
xlabel('频率索引');
ylabel('幅度');

subplot(3,2,3);
plot(audioTime, sin_signal);
title('原始正弦信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,4);
plot(abs(fft_sin_result));
title('正弦信号 FFT 幅度谱');
xlabel('频率索引');
ylabel('幅度');

subplot(3,2,5);
plot(audioTime, square_signal);
title('原始方波信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,6);
plot(abs(fft_square_result));
title('方波信号 FFT 幅度谱');
xlabel('频率索引');
ylabel('幅度');
%% 

% 3.3 IDFT 实现
idft_result = ifft(fft_result);
idft_sin_result = ifft(fft_sin_result);
idft_square_result = ifft(fft_square_result);

% 显示 IDFT 结果及原始信号对比图
figure;
subplot(3,2,1);
plot(audioTime, y);
title('原始音频信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,2);
plot(idft_result);
title('音频信号 IDFT 结果');
xlabel('时间索引');
ylabel('幅度');

subplot(3,2,3);
plot(audioTime, sin_signal);
title('原始正弦信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,4);
plot(idft_sin_result);
title('正弦信号 IDFT 结果');
xlabel('时间索引');
ylabel('幅度');

subplot(3,2,5);
plot(audioTime, square_signal);
title('原始方波信号');
xlabel('时间');
ylabel('幅度');

subplot(3,2,6);
plot(idft_square_result);
title('方波信号 IDFT 结果');
xlabel('时间索引');
ylabel('幅度');

%% 

% 4. 改变信号参数，观察对 DFT、FFT 结果及频谱分辨率的影响
% 改变正弦信号频率
f_changed = 200;
sin_signal_changed = sin(2*pi*f_changed*audioTime);

% 显示改变频率后的正弦信号的 DFT 和 FFT 幅度谱及原始信号对比图
figure;
subplot(2,2,1);
plot(audioTime, sin_signal);
title('原始正弦信号');
xlabel('时间');
ylabel('幅度');

subplot(2,2,2);
dft_result_changed = zeros(1,N);
for kk = k
    sum_term = 0;
    for nn = n
        sum_term = sum_term + sin_signal_changed(nn+1)*exp(-1i*2*pi*kk*nn/N);
    end
    dft_result_changed(kk+1) = sum_term;
end
plot(abs(dft_result_changed));
title('改变频率后正弦信号 DFT 幅度谱');
xlabel('频率索引');
ylabel('幅度');

subplot(2,2,3);
plot(audioTime, sin_signal_changed);
title('改变频率后的正弦信号');
xlabel('时间');
ylabel('幅度');

subplot(2,2,4);
fft_result_changed = fft(sin_signal_changed);
plot(abs(fft_result_changed));
title('改变频率后正弦信号 FFT 幅度谱');
xlabel('频率索引');
ylabel('幅度');

% 改变音频信号的采样频率（假设将采样频率降低一半）
Fs_changed = Fs/2;
y_changed = resample(y,Fs_changed,Fs);

% 显示改变采样频率后的音频信号的 DFT 和 FFT 幅度谱及原始信号对比图
figure;
subplot(2,2,1);
plot(audioTime, y);
title('原始音频信号');
xlabel('时间');
ylabel('幅度');

subplot(2,2,2);
fft_result_changed_audio = fft(y_changed);
plot(abs(fft_result_changed_audio));
title('改变采样频率后音频信号 FFT 幅度谱');
xlabel('频率索引');
ylabel('幅度');

subplot(2,2,3);
plot((0:length(y_changed)-1)/Fs_changed, y_changed);
title('改变采样频率后的音频信号');
xlabel('时间');
ylabel('幅度');

dft_result_changed_audio = zeros(1,length(y_changed));
for kk = 0:length(y_changed)-1
    sum_term = 0;
    for nn = 0:length(y_changed)-1
        sum_term = sum_term + y_changed(nn+1)*exp(-1i*2*pi*kk*nn/length(y_changed));
    end
    dft_result_changed_audio(kk+1) = sum_term;
end
subplot(2,2,4);
plot(abs(dft_result_changed_audio));
title('改变采样频率后音频信号 DFT 幅度谱');
xlabel('频率索引');
ylabel('幅度');

% 播放处理后的音频信号
sound(idft_result, Fs);
%% 5.读入GNSS时序数据
% 读取数据
% 读取数据
data = importdata('gnss_data.txt');
dates_str = data.textdata;
values = data.data;

% 将日期字符串转换为日期向量
dates = datetime(dates_str, 'InputFormat', 'yyyy-MM-dd');

figure;
plot(dates, values);
title('原始信号');
xlabel('日期');
ylabel('值');

%% 
% 离散傅里叶变换（DFT）
N = length(values);
k = 0:N-1;
n = 0:N-1;
W = exp(-1i*2*pi/N);
dft_result = zeros(1, N);
for kk = 1:N
    for nn = 1:N
        dft_result(kk) = dft_result(kk) + values(nn)*W^((kk-1)*(nn-1));
    end
end

% 快速傅里叶变换（FFT）
fft_result = fft(values);

% 离散傅里叶反变换（IDFT）
idft_result = ifft(fft_result);

% 绘制在 2×2 布局中
figure;
subplot(2,2,1);
plot(dates, values);
title('原始信号');
xlabel('日期');
ylabel('值');

subplot(2,2,2);
plot(abs(dft_result));
title('离散傅里叶变换结果');
xlabel('频率索引');
ylabel('幅度');

subplot(2,2,3);
plot(abs(fft_result));
title('快速傅里叶变换结果');
xlabel('频率索引');
ylabel('幅度');

subplot(2,2,4);
plot(dates, real(idft_result));
title('离散傅里叶反变换结果');
xlabel('日期');
ylabel('值');
%% 6.内置图片二维傅里叶变换实验
% 读取两张matlab内置图片
img1 = imread('cameraman.tif');
img2 = imread('pout.tif');

% 图片名称数组
imgNames = {'cameraman', 'pout'};

% 准备一个2x3的subplot网格
figure;

% 循环处理每张图片
for k = 1:2
    % 选择当前处理的图片
    if k == 1
        img = img1;
    else
        img = img2;
    end
    
    % 显示原始图片
    subplot(2, 3, (k-1)*3 + 1);
    imshow(img);
    title(['Original Image: ' imgNames{k}]);
    
    % 将图片转换为灰度（如果是彩色图片）
    if size(img, 3) == 3
        img = rgb2gray(img);
    end
    
    % 计算傅里叶变换
    F = fft2(double(img));
    F = fftshift(F); % 将零频分量移到频谱中心，试试不做这一步操作
    
    % 计算幅度谱
    magnitude = abs(F);
    
    % 显示幅度谱
    subplot(2, 3, (k-1)*3 + 2);
    imshow(log(1 + magnitude), []);
    title(['Magnitude Spectrum: ' imgNames{k}]);
    
    % 计算相位谱
    phase = angle(F);
    
    % 显示相位谱
    subplot(2, 3, (k-1)*3 + 3);
    imshow(phase, []);
    title(['Phase Spectrum: ' imgNames{k}]);
end
