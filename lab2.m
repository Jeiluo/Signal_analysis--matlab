% 1.信号生成
[y, Fs] = audioread('录音.m4a');
%%y = y(8000:8400);%作信号截断处理，方便后续效果展示
audioLength = length(y);
audioTime = (0:audioLength-1)/Fs;

% 构建正弦信号
f = 100; % 设定正弦信号频率
sin_signal = sin(2*pi*f*audioTime);      
% 构建方波信号
square_signal = square(2*pi*f*audioTime);

% 显示原始音频信号波形
figure;
subplot(3,1,1);
plot(audioTime,y);
title('原始音频信号时域图');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,1,2);
plot(audioTime,sin_signal);
title('原始正弦信号时域图');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,1,3);
plot(audioTime,square_signal);
title('原始方波信号时域图');
xlabel('时间（秒）');
ylabel('幅度');
%% 

% 播放原始音频信号
sound(y,Fs);%%rear_y幅度，Fs频率

% 播放正弦信号
sound(sin_signal,Fs);

% 播放方波信号
sound(square_signal,Fs);

%% 
% 2.滤波器设计
% 高通滤波器设计（频域设计，使用 butter 函数）
% 设计高通滤波器，截止频率为 1000Hz
[b_high_butter,a_high_butter] = butter(4,1000/(Fs/2),'high');

% 带通滤波器设计（频域设计，使用 butter 函数）
% 设计带通滤波器，通带为 500Hz - 2000Hz
[b_bandpass,a_bandpass] = butter(4,[500 2000]/(Fs/2),'bandpass');

% 带阻滤波器设计（频域设计，使用 butter 函数）
% 设计带阻滤波器，阻带为 1000Hz - 1500Hz
[b_stop,a_stop] = butter(4,[1000 1500]/(Fs/2),'stop');

% 窗函数法设计高通滤波器
N = 50; % 滤波器阶数
fc = 1000; % 截止频率
wc = 2*fc/Fs; % 归一化截止频率
b_high_window = fir1(N,wc,'high');

% 计算频率响应
[h_high,w_high] = freqz(b_high_butter,a_high_butter);
[h_bandpass,w_bandpass] = freqz(b_bandpass,a_bandpass);
[h_stop,w_stop] = freqz(b_stop,a_stop);
[h_window,w_window] = freqz(b_high_window);

% 绘制在一张图中
figure;
subplot(2,2,1);
plot(w_high*Fs/(2*pi),abs(h_high));
title('Butterworth 高通滤波器频率响应');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(2,2,2);
plot(w_bandpass*Fs/(2*pi),abs(h_bandpass));
title('Butterworth 带通滤波器频率响应');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(2,2,3);
plot(w_stop*Fs/(2*pi),abs(h_stop));
title('Butterworth 带阻滤波器频率响应');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(2,2,4);
plot(w_window*Fs/(2*pi),abs(h_window));
title('窗函数法高通滤波器频率响应');
xlabel('频率（Hz）');
ylabel('幅度');

%% 

% 3.信号滤波及展示
% 频域设计高通滤波
figure;
subplot(3,2,1);
plot(audioTime,y);
title('原始音频信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,2);
filtered_high_audio_butter = filter(b_high_butter,a_high_butter,y);
plot(audioTime,filtered_high_audio_butter);
title('频域设计高通滤波后音频信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,3);
plot(audioTime,sin_signal);
title('原始正弦信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,4);
filtered_high_sin_butter = filter(b_high_butter,a_high_butter,sin_signal);
plot(audioTime,filtered_high_sin_butter);
title('频域设计高通滤波后正弦信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,5);
plot(audioTime,square_signal);
title('原始方波信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,6);
filtered_high_square_butter = filter(b_high_butter,a_high_butter,square_signal);
plot(audioTime,filtered_high_square_butter);
title('频域设计高通滤波后方波信号');
xlabel('时间（秒）');
ylabel('幅度');
%% 

% 带通滤波
figure;
subplot(3,2,1);
plot(audioTime,y);
title('原始音频信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,2);
filtered_bandpass_audio = filter(b_bandpass,a_bandpass,y);
plot(audioTime,filtered_bandpass_audio);
title('带通滤波后音频信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,3);
plot(audioTime,sin_signal);
title('原始正弦信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,4);
filtered_bandpass_sin = filter(b_bandpass,a_bandpass,sin_signal);
plot(audioTime,filtered_bandpass_sin);
title('带通滤波后正弦信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,5);
plot(audioTime,square_signal);
title('原始方波信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,6);
filtered_bandpass_square = filter(b_bandpass,a_bandpass,square_signal);
plot(audioTime,filtered_bandpass_square);
title('带通滤波后方波信号');
xlabel('时间（秒）');
ylabel('幅度');
%% 

% 带阻滤波
figure;
subplot(3,2,1);
plot(audioTime,y);
title('原始音频信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,2);
filtered_stop_audio = filter(b_stop,a_stop,y);
plot(audioTime,filtered_stop_audio);
title('带阻滤波后音频信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,3);
plot(audioTime,sin_signal);
title('原始正弦信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,4);
filtered_stop_sin = filter(b_stop,a_stop,sin_signal);
plot(audioTime,filtered_stop_sin);
title('带阻滤波后正弦信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,5);
plot(audioTime,square_signal);
title('原始方波信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,6);
filtered_stop_square = filter(b_stop,a_stop,square_signal);
plot(audioTime,filtered_stop_square);
title('带阻滤波后方波信号');
xlabel('时间（秒）');
ylabel('幅度');
%% 

% 窗函数法高通滤波
figure;
subplot(3,2,1);
plot(audioTime,y);
title('原始音频信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,2);
filtered_high_audio_window = filter(b_high_window,1,y);
plot(audioTime,filtered_high_audio_window);
title('窗函数法高通滤波后音频信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,3);
plot(audioTime,sin_signal);
title('原始正弦信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,4);
filtered_high_sin_window = filter(b_high_window,1,sin_signal);
plot(audioTime,filtered_high_sin_window);
title('窗函数法高通滤波后正弦信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,5);
plot(audioTime,square_signal);
title('原始方波信号');
xlabel('时间（秒）');
ylabel('幅度');

subplot(3,2,6);
filtered_high_square_window = filter(b_high_window,1,square_signal);
plot(audioTime,filtered_high_square_window);
title('窗函数法高通滤波后方波信号');
xlabel('时间（秒）');
ylabel('幅度');

%% 

% 4.频谱分析
% 原始音频信号的 FFT 和幅度谱
Y = fft(y);
mag_Y = abs(Y);

% 原始正弦信号的 FFT 和幅度谱
Y_sin = fft(sin_signal);
mag_Y_sin = abs(Y_sin);

% 原始方波信号的 FFT 和幅度谱
Y_square = fft(square_signal);
mag_Y_square = abs(Y_square);

% 频域设计高通滤波后音频信号的 FFT 和幅度谱
Y_high_audio_butter = fft(filtered_high_audio_butter);
mag_Y_high_audio_butter = abs(Y_high_audio_butter);

% 频域设计高通滤波后正弦信号的 FFT 和幅度谱
Y_high_sin_butter = fft(filtered_high_sin_butter);
mag_Y_high_sin_butter = abs(Y_high_sin_butter);

% 频域设计高通滤波后方波信号的 FFT 和幅度谱
Y_high_square_butter = fft(filtered_high_square_butter);
mag_Y_high_square_butter = abs(Y_high_square_butter);

% 窗函数法高通滤波后音频信号的 FFT 和幅度谱
Y_high_audio_window = fft(filtered_high_audio_window);
mag_Y_high_audio_window = abs(Y_high_audio_window);

% 窗函数法高通滤波后正弦信号的 FFT 和幅度谱
Y_high_sin_window = fft(filtered_high_sin_window);
mag_Y_high_sin_window = abs(Y_high_sin_window);

% 窗函数法高通滤波后方波信号的 FFT 和幅度谱
Y_high_square_window = fft(filtered_high_square_window);
mag_Y_high_square_window = abs(Y_high_square_window);

% 带通滤波后音频信号的 FFT 和幅度谱
Y_bandpass_audio = fft(filtered_bandpass_audio);
mag_Y_bandpass_audio = abs(Y_bandpass_audio);

% 带通滤波后正弦信号的 FFT 和幅度谱
Y_bandpass_sin = fft(filtered_bandpass_sin);
mag_Y_bandpass_sin = abs(Y_bandpass_sin);

% 带通滤波后方波信号的 FFT 和幅度谱
Y_bandpass_square = fft(filtered_bandpass_square);
mag_Y_bandpass_square = abs(Y_bandpass_square);

% 带阻滤波后音频信号的 FFT 和幅度谱
Y_stop_audio = fft(filtered_stop_audio);
mag_Y_stop_audio = abs(Y_stop_audio);

% 带阻滤波后正弦信号的 FFT 和幅度谱
Y_stop_sin = fft(filtered_stop_sin);
mag_Y_stop_sin = abs(Y_stop_sin);

% 带阻滤波后方波信号的 FFT 和幅度谱
Y_stop_square = fft(filtered_stop_square);
mag_Y_stop_square = abs(Y_stop_square);
%% 

% 绘制滤波前后三种信号的幅度谱对比图（频域设计高通滤波）
figure;
subplot(3,2,1);
plot((0:length(Y)-1)/Fs,mag_Y);
title('原始音频信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,2);
plot((0:length(Y_high_audio_butter)-1)/Fs,mag_Y_high_audio_butter);
title('频域设计高通滤波后音频信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,3);
plot((0:length(Y_sin)-1)/Fs,mag_Y_sin);
title('原始正弦信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,4);
plot((0:length(Y_high_sin_butter)-1)/Fs,mag_Y_high_sin_butter);
title('频域设计高通滤波后正弦信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,5);
plot((0:length(Y_square)-1)/Fs,mag_Y_square);
title('原始方波信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,6);
plot((0:length(Y_high_square_butter)-1)/Fs,mag_Y_high_square_butter);
title('频域设计高通滤波后方波信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');
%% 

% 绘制滤波前后三种信号的幅度谱对比图（窗函数法高通滤波）
figure;
subplot(3,2,1);
plot((0:length(Y)-1)/Fs,mag_Y);
title('原始音频信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,2);
plot((0:length(Y_high_audio_window)-1)/Fs,mag_Y_high_audio_window);
title('窗函数法高通滤波后音频信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,3);
plot((0:length(Y_sin)-1)/Fs,mag_Y_sin);
title('原始正弦信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,4);
plot((0:length(Y_high_sin_window)-1)/Fs,mag_Y_high_sin_window);
title('窗函数法高通滤波后正弦信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,5);
plot((0:length(Y_square)-1)/Fs,mag_Y_square);
title('原始方波信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,6);
plot((0:length(Y_high_square_window)-1)/Fs,mag_Y_high_square_window);
title('窗函数法高通滤波后方波信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');
%% 

% 绘制滤波前后三种信号的幅度谱对比图（带通滤波）
figure;
subplot(3,2,1);
plot((0:length(Y)-1)/Fs,mag_Y);
title('原始音频信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,2);
plot((0:length(Y_bandpass_audio)-1)/Fs,mag_Y_bandpass_audio);
title('带通滤波后音频信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,3);
plot((0:length(Y_sin)-1)/Fs,mag_Y_sin);
title('原始正弦信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,4);
plot((0:length(Y_bandpass_sin)-1)/Fs,mag_Y_bandpass_sin);
title('带通滤波后正弦信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,5);
plot((0:length(Y_square)-1)/Fs,mag_Y_square);
title('原始方波信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,6);
plot((0:length(Y_bandpass_square)-1)/Fs,mag_Y_bandpass_square);
title('带通滤波后方波信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');
%% 

% 绘制滤波前后三种信号的幅度谱对比图（带阻滤波）
figure;
subplot(3,2,1);
plot((0:length(Y)-1)/Fs,mag_Y);
title('原始音频信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,2);
plot((0:length(Y_stop_audio)-1)/Fs,mag_Y_stop_audio);
title('带阻滤波后音频信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,3);
plot((0:length(Y_sin)-1)/Fs,mag_Y_sin);
title('原始正弦信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,4);
plot((0:length(Y_stop_sin)-1)/Fs,mag_Y_stop_sin);
title('带阻滤波后正弦信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,5);
plot((0:length(Y_square)-1)/Fs,mag_Y_square);
title('原始方波信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(3,2,6);
plot((0:length(Y_stop_square)-1)/Fs,mag_Y_stop_square);
title('带阻滤波后方波信号幅度谱');
xlabel('频率（Hz）');
ylabel('幅度');
%% GNSS信号滤波实验
% 读取数据
data = importdata('gnss_data.txt');
dates_str = data.textdata;
values = data.data;

% 将日期字符串转换为日期向量
dates = datetime(dates_str, 'InputFormat', 'yyyy-MM-dd');

% 假设采样频率为 1Hz
Fs = 1;

% 设计滤波器
% 高通滤波
[b_high,a_high] = butter(4,0.5,'high');
% 低通滤波
[b_low,a_low] = butter(4,0.25,'low');
% 带通滤波
[b_bandpass,a_bandpass] = butter(4,[0.1 0.4],'bandpass');
% 带阻滤波
[b_stop,a_stop] = butter(4,[0.2 0.3],'stop');

% 绘制滤波器频率响应
figure;
subplot(2,2,1);
[h,w] = freqz(b_high,a_high);
plot(w/pi,abs(h));
title('高通滤波器频率响应');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(2,2,2);
[h,w] = freqz(b_low,a_low);
plot(w/pi,abs(h));
title('低通滤波器频率响应');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(2,2,3);
[h,w] = freqz(b_bandpass,a_bandpass);
plot(w/pi,abs(h));
title('带通滤波器频率响应');
xlabel('频率（Hz）');
ylabel('幅度');

subplot(2,2,4);
[h,w] = freqz(b_stop,a_stop);
plot(w/pi,abs(h));
title('带阻滤波器频率响应');
xlabel('频率（Hz）');
ylabel('幅度');
%% 
% 滤波并绘制信号图
% 高通滤波
values_high = filter(b_high,a_high,values);
% 低通滤波
values_low = filter(b_low,a_low,values);
% 带通滤波
values_bandpass = filter(b_bandpass,a_bandpass,values);
% 带阻滤波
values_stop = filter(b_stop,a_stop,values);

% 绘制原始信号时域和频域图
figure;
subplot(2,1,1);
plot(dates, values);
title('原始信号时域图');
xlabel('日期');
ylabel('值');

subplot(2,1,2);
Y_original = fft(values);
freq = 0:Fs/length(Y_original):Fs/2;
plot(freq,abs(Y_original(1:length(freq))));
title('原始信号频域图');
xlabel('频率 (Hz)');
ylabel('幅度');

% 绘制高通滤波后信号的时域和频域图
figure;
subplot(2,1,1);
plot(dates, values_high);
title('高通滤波时域图');
xlabel('日期');
ylabel('值');

subplot(2,1,2);
Y_high = fft(values_high);
plot(freq,abs(Y_high(1:length(freq))));
title('高通滤波频域图');
xlabel('频率 (Hz)');
ylabel('幅度');

% 绘制低通滤波后信号的时域和频域图
figure;
subplot(2,1,1);
plot(dates, values_low);
title('低通滤波时域图');
xlabel('日期');
ylabel('值');

subplot(2,1,2);
Y_low = fft(values_low);
plot(freq,abs(Y_low(1:length(freq))));
title('低通滤波频域图');
xlabel('频率 (Hz)');
ylabel('幅度');

% 绘制带通滤波后信号的时域和频域图
figure;
subplot(2,1,1);
plot(dates, values_bandpass);
title('带通滤波时域图');
xlabel('日期');
ylabel('值');

subplot(2,1,2);
Y_bandpass = fft(values_bandpass);
plot(freq,abs(Y_bandpass(1:length(freq))));
title('带通滤波频域图');
xlabel('频率 (Hz)');
ylabel('幅度');

% 绘制带阻滤波后信号的时域和频域图
figure;
subplot(2,1,1);
plot(dates, values_stop);
title('带阻滤波时域图');
xlabel('日期');
ylabel('值');

subplot(2,1,2);
Y_stop = fft(values_stop);
plot(freq,abs(Y_stop(1:length(freq))));
title('带阻滤波频域图');
xlabel('频率 (Hz)');
ylabel('幅度');

%% 7.图像滤波
% 读取两张内置图片
img1 = imread('WIN_20240305_19_55_33_Pro.jpg');
img2 = imread('WIN_20241204_10_18_37_Pro.jpg');
img1=rgb2gray(img1);%%rear_灰度
img2=rgb2gray(img2);%%rear_灰度

% 循环处理每张图片
for k = 1:2
    % 创建新的图形窗口
    figure;
    
    % 选择当前处理的图片和名称
    img = eval(['img' num2str(k)]);
    
    % 给图片加上噪声
    noisyImg = imnoise(img, 'gaussian', 0, 0.01);
    
    % 计算傅里叶变换
    F_img = fft2(double(img));
    F_img_shift = fftshift(F_img);
    F_noisy = fft2(double(noisyImg));
    F_noisy_shift = fftshift(F_noisy);
    
    % 获取图像尺寸
    [M, N] = size(F_img);
    
    % 创建频率矩阵
    u = 0:(M-1);
    v = 0:(N-1);
    idx = find(u > M/2);
    u(idx) = u(idx) - M;
    idy = find(v > N/2);
    v(idy) = v(idy) - N;
    [V, U] = meshgrid(v, u);
    D = sqrt(U.^2 + V.^2); % 距离频谱中心的距离
    
    % 巴特沃斯低通滤波器
    D0 = 72; % 截止频率，自己动手调整该参数试试
    n = 2; % 巴特沃斯滤波器的阶数
    H_low = 1 ./ (1 + (D./D0).^(2*n)); % 巴特沃斯低通滤波器
    
    % 巴特沃斯高通滤波器
    H_high = 1 - H_low; % 巴特沃斯高通滤波器
    
    % 应用低通滤波器
    G_low = H_low .* F_noisy;
    % 应用高通滤波器
    G_high = H_high .* F_noisy;
    
    % 逆傅里叶变换
    g_low = ifft2(ifftshift(G_low));
    g_high = ifft2(ifftshift(G_high));
    
    % 显示原始图片
    subplot(2, 4, 1);
    imshow(img);
    title('原始图像');
    
    % 显示加噪声后的图片
    subplot(2, 4, 2);
    imshow(noisyImg);
    title('噪声图像');
    
    % 显示高通滤波后的图片
    subplot(2, 4, 3);
    imshow(abs(g_high), []);
    title('高通滤波后');
    
    % 显示低通滤波后的图片
    subplot(2, 4, 4);
    imshow(abs(g_low), []);
    title('低通滤波后' );
    
    % 显示原始图像的傅里叶变换幅度谱
    subplot(2, 4, 5);
    imshow(log(1 + abs(F_img_shift)), []);
    title('原始图像幅度谱' );
    
    % 显示加噪声图像的傅里叶变换幅度谱
    subplot(2, 4, 6);
    imshow(log(1 + abs(F_noisy_shift)), []);
    title('噪声图像幅度谱' );
    
    % 显示高通滤波后的傅里叶变换幅度谱
    subplot(2, 4, 7);
    F_high_shift = fftshift(G_high); % 高通滤波后的频域数据
    imshow(log(1 + abs(F_high_shift)), []);
    title('高通滤波后幅度谱');
    
    % 显示低通滤波后的傅里叶变换幅度谱
    subplot(2, 4, 8);
    F_low_shift = fftshift(G_low); % 低通滤波后的频域数据
    imshow(log(1 + abs(F_low_shift)), []);
    title('低通滤波后幅度谱' );
end
