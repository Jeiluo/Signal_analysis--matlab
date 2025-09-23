% 1.随机信号生成与基本特性分析
% 读入音频文件
[y, Fs] = audioread('录音.m4a');
y = y(140001:140400,1);%作信号截断处理，方便后续效果展示
audioLength = length(y);
disp(['音频信号长度：', num2str(audioLength)]);
audioTime = (0:audioLength-1)/Fs;
disp(['音频信号采样时间：', num2str(audioTime(end))]);

%播放音频
sound(y,Fs)
%% 


% 构建各种分布的随机信号与音频信号等长
rand_signal = randn(audioLength,1);
x_unif = rand(audioLength,1);
x_norm = normrnd(0,1,audioLength,1);
x_binom = binornd(100,0.5,audioLength,1);
lambda = 5;
x_poisson = poissrnd(lambda,audioLength,1);
lambda_exp = 2;
x_exp = exprnd(1/lambda_exp,audioLength,1);
%% 

% 绘制多种信号在一个图中
figure;
subplot(3,2,1);
plot(y);
title('音频信号');
xlabel('样本点');
ylabel('幅度');

subplot(3,2,2);
plot(rand_signal);
title('高斯随机信号');
xlabel('样本点');
ylabel('幅度');

subplot(3,2,3);
plot(x_unif);
title('均匀分布随机信号');
xlabel('样本点');
ylabel('幅度');

subplot(3,2,4);
plot(x_norm);
title('正态分布随机信号');
xlabel('样本点');
ylabel('幅度');

subplot(3,2,5);
plot(x_binom);
title('二项分布随机信号');
xlabel('样本点');
ylabel('幅度');

subplot(3,2,6);
plot(x_poisson);
title('泊松分布随机信号');
xlabel('样本点');
ylabel('幅度');

%% 

% 计算并显示各随机信号的均值和方差
mean_y = mean(y);
var_y = var(y);
mean_rand = mean(rand_signal);
var_rand = var(rand_signal);
mean_unif = mean(x_unif);
var_unif = var(x_unif);
mean_norm = mean(x_norm);
var_norm = var(x_norm);
mean_binom = mean(x_binom);
var_binom = var(x_binom);
mean_poisson = mean(x_poisson);
var_poisson = var(x_poisson);
mean_exp = mean(x_exp);
var_exp = var(x_exp);
disp(['原始音频信号均值：', num2str(mean_y), '，方差：', num2str(var_y)]);
disp(['高斯随机信号均值：', num2str(mean_rand), '，方差：', num2str(var_rand)]);
disp(['均匀分布随机信号的均值：', num2str(mean_unif), '，方差：', num2str(var_unif)]);
disp(['正态分布随机信号的均值：', num2str(mean_norm), '，方差：', num2str(var_norm)]);
disp(['二项分布随机信号的均值：', num2str(mean_binom), '，方差：', num2str(var_binom)]);
disp(['泊松分布随机信号的均值：', num2str(mean_poisson), '，方差：', num2str(var_poisson)]);
disp(['指数分布随机信号的均值：', num2str(mean_exp), '，方差：', num2str(var_exp)]);
%% 

% 绘制各随机信号的概率密度函数曲线
% 高斯随机信号
[pdf_gauss,x_gauss] = ksdensity(rand_signal);

% 均匀分布随机信号
[pdf_unif,x_unif_range] = ksdensity(x_unif);

% 正态分布随机信号
[pdf_norm,x_norm_range] = ksdensity(x_norm);

% 二项分布随机信号
[pdf_binom,x_binom_range] = ksdensity(x_binom);

% 泊松分布随机信号
[pdf_poisson,x_poisson_range] = ksdensity(x_poisson);

% 指数分布随机信号
[pdf_exp,x_exp_range] = ksdensity(x_exp);

% 绘制在同一张图上
figure;
plot(x_gauss,pdf_gauss,'b',x_unif_range,pdf_unif,'r',x_norm_range,pdf_norm,'g',x_binom_range,pdf_binom,'c',x_poisson_range,pdf_poisson,'m',x_exp_range,pdf_exp,'y');
title('各种随机信号概率密度函数对比');
xlabel('随机变量值');
ylabel('概率密度');
legend('高斯随机信号','均匀分布随机信号','正态分布随机信号','二项分布随机信号','泊松分布随机信号','指数分布随机信号');

%% 

% 2.时域分析
% 生成复杂信号 1：不同频率正弦波的叠加
f1 = 100;
f2 = 300;
f3 = 500;
t = 0:0.01:4;
x1 = sin(2*pi*f1*t);
x2 = sin(2*pi*f2*t);
x3 = sin(2*pi*f3*t);
complex_signal1 = x1 + x2 + x3;

% 生成复杂信号 2：随机噪声与周期信号的混合
original_signal = sin(2*pi*200*t);
noise = randn(size(original_signal));
complex_signal2 = original_signal + noise;

% 绘制两个复杂信号在一张图上
figure;
subplot(2,1,1);
plot(t,complex_signal1);
title('复杂信号 1');
xlabel('时间');
ylabel('幅度');

subplot(2,1,2);
plot(t,complex_signal2);
title('复杂信号 2');
xlabel('时间');
ylabel('幅度');

% 计算复杂信号的均值和方差
mean_complex1 = mean(complex_signal1);
var_complex1 = var(complex_signal1);
mean_complex2 = mean(complex_signal2);
var_complex2 = var(complex_signal2);
disp(['复杂信号 1 均值：', num2str(mean_complex1), '，方差：', num2str(var_complex1)]);
disp(['复杂信号 2 均值：', num2str(mean_complex2), '，方差：', num2str(var_complex2)]);

%% 

% 计算自相关函数和互相关函数
[acf_complex1, lags_complex1] = xcorr(complex_signal1, 'coeff');
[acf_complex2, lags_complex2] = xcorr(complex_signal2, 'coeff');
[ccf_complex, lags_complex] = xcorr(complex_signal1, complex_signal2, 'coeff');

% 绘制自相关函数和互相关函数曲线
figure;
subplot(3,1,1);
plot(lags_complex1, acf_complex1);
title('复杂信号 1 自相关函数');
xlabel('滞后量');
ylabel('自相关系数');

subplot(3,1,2);
plot(lags_complex2, acf_complex2);
title('复杂信号 2 自相关函数');
xlabel('滞后量');
ylabel('自相关系数');

subplot(3,1,3);
plot(lags_complex, ccf_complex);
title('复杂信号 1 和 2 互相关函数');
xlabel('滞后量');
ylabel('互相关系数');

%% 
% 3.频域分析
%读取音频作为随机信号进行处理;
[complex_signal3,~] = audioread('录音.m4a');
complex_signal3 = complex_signal3(1:400);

figure;
plot(complex_signal3);
title('复杂信号3');
xlabel('样本点');
ylabel('幅度');
%% 

% 使用窗函数法提取信号频谱
% 对复杂信号 3
window_rect_complex1 = rectwin(length(complex_signal3));
spectrum_complex1_rect = fft(complex_signal3.*window_rect_complex1);
window_hann_complex1 = hanning(length(complex_signal3));
spectrum_complex1_hann = fft(complex_signal3.*window_hann_complex1);
window_hamming_complex1 = hamming(length(complex_signal3));
spectrum_complex1_hamming = fft(complex_signal3.*window_hamming_complex1);
% 绘制窗函数法提取的频谱图
figure;
subplot(2,2,1);
plot(complex_signal3);
title('复杂信号 3 时域图');
xlabel('时间');
ylabel('幅度');

subplot(2,2,2);
plot(abs(spectrum_complex1_rect));
title('复杂信号 3 矩形窗频谱');
xlabel('频率');
ylabel('幅度');

subplot(2,2,3);
plot(abs(spectrum_complex1_hann));
title('复杂信号 3 汉宁窗频谱');
xlabel('频率');
ylabel('幅度');

subplot(2,2,4);
plot(abs(spectrum_complex1_hamming));
title('复杂信号 3 海明窗频谱');
xlabel('频率');
ylabel('幅度');

%% 

% 3.频域分析
% 对复杂信号 3 进行功率谱估计
[pxx_complex1_periodogram,f_complex1_periodogram] = periodogram(complex_signal3);
[pxx_complex1_welch,f_complex1_welch] = pwelch(complex_signal3);
nfft = 2^nextpow2(length(complex_signal3));
[pxx_complex1_ar,f_complex1_ar] = pburg(complex_signal3,16,nfft); 

% 绘制功率谱密度图在同一图中
figure;
subplot(3,1,1);
plot(f_complex1_periodogram,pxx_complex1_periodogram,'r');
title('复杂信号 3 周期图法功率谱估计');
xlabel('频率');
ylabel('功率谱密度');

subplot(3,1,2);
plot(f_complex1_welch,pxx_complex1_welch,'g');
title('复杂信号 3 Welch 法功率谱估计');
xlabel('频率');
ylabel('功率谱密度');

subplot(3,1,3);
plot(f_complex1_ar,pxx_complex1_ar,'b');
title('复杂信号 3 AR 模型法功率谱估计');
xlabel('频率');
ylabel('功率谱密度');
%% 

% 使用不同窗函数对复杂信号 3 进行功率谱估计
window_rect_complex1 = rectwin(length(complex_signal3));
[pxx_complex1_rect,f_complex1_rect] = periodogram(complex_signal3,window_rect_complex1);
window_hann_complex1 = hanning(length(complex_signal3));
[pxx_complex1_hann,f_complex1_hann] = periodogram(complex_signal3,window_hann_complex1);
window_hamming_complex1 = hamming(length(complex_signal3));
[pxx_complex1_hamming,f_complex1_hamming] = periodogram(complex_signal3,window_hamming_complex1);

%窗函数法功率谱估计图绘制
figure;
subplot(3,1,1);
plot(f_complex1_rect ,pxx_complex1_rect,'r');
title('复杂信号 3 矩形窗功率谱估计');
xlabel('频率');
ylabel('功率谱密度');

subplot(3,1,2);
plot(f_complex1_hann,pxx_complex1_hann,'g');
title('复杂信号 3 汉宁窗功率谱估计');
xlabel('频率');
ylabel('功率谱密度');

subplot(3,1,3);
plot(f_complex1_hamming,pxx_complex1_hamming,'b');
title('复杂信号 3 海明窗功率谱估计');
xlabel('频率');
ylabel('功率谱密度');
%% 

% 4.滤波处理
% 生成一个包含多种频率成分的随机信号
f1 = 100; % 第一个频率
f2 = 500; % 第二个频率
f3 = 1000; % 第三个频率
t = 0:0.01:4; % 时间向量
x1 = sin(2*pi*f1*t);
x2 = sin(2*pi*f2*t);
x3 = sin(2*pi*f3*t);
x = x1 + x2 + x3 + randn(size(t)); % 叠加随机噪声

figure;
plot(t,x);
title('滤波信号');
xlabel('时间');
ylabel('幅度');
%% 

% 设计低通滤波器
Fs = 1000; % 采样频率
fc = 200;
wn = fc / (Fs / 2);
[b_low, a_low] = butter(4, wn, 'low');

% 设计高通滤波器
fc_high = 400;
wn_high = fc_high / (Fs / 2);
[b_high, a_high] = butter(4, wn_high, 'high');

% 设计带通滤波器
fc_bandpass_low = 300;
fc_bandpass_high = 400;
wn_bandpass = [fc_bandpass_low fc_bandpass_high] / (Fs / 2);
[b_bandpass, a_bandpass] = butter(4, wn_bandpass, 'bandpass');

% 设计带阻滤波器
fc_stop_low = 300;
fc_stop_high = 400;
wn_stop = [fc_stop_low fc_stop_high] / (Fs / 2);
[b_stop, a_stop] = butter(4, wn_stop, 'stop');

% 计算滤波器频率响应
[h_low,w_low] = freqz(b_low,a_low);
[h_high,w_high] = freqz(b_high,a_high);
[h_bandpass,w_bandpass] = freqz(b_bandpass,a_bandpass);
[h_stop,w_stop] = freqz(b_stop,a_stop);

% 绘制滤波器频率响应在一个图中
figure;
subplot(2,2,1);
plot(w_low/pi,abs(h_low));
title('低通滤波器频率响应');
xlabel('归一化频率');
ylabel('幅度');

subplot(2,2,2);
plot(w_high/pi,abs(h_high));
title('高通滤波器频率响应');
xlabel('归一化频率');
ylabel('幅度');

subplot(2,2,3);
plot(w_bandpass/pi,abs(h_bandpass));
title('带通滤波器频率响应');
xlabel('归一化频率');
ylabel('幅度');

subplot(2,2,4);
plot(w_stop/pi,abs(h_stop));
title('带阻滤波器频率响应');
xlabel('归一化频率');
ylabel('幅度');
%% 

% 对随机信号进行滤波处理
y_low = filter(b_low, a_low, x);
y_high = filter(b_high, a_high, x);
y_bandpass = filter(b_bandpass, a_bandpass, x);
y_stop = filter(b_stop, a_stop, x);

% 绘制滤波前后的信号时域图和频域图
% 时域图
figure;
subplot(5,1,1);
plot(t, x);
title('滤波前的信号时域图');
xlabel('时间 (s)');
ylabel('幅度');
subplot(5,1,2);
plot(t, y_low);
title('低通滤波后的信号时域图');
xlabel('时间 (s)');
ylabel('幅度');
subplot(5,1,3);
plot(t, y_high);
title('高通滤波后的信号时域图');
xlabel('时间 (s)');
ylabel('幅度');
subplot(5,1,4);
plot(t, y_bandpass);
title('带通滤波后的信号时域图');
xlabel('时间 (s)');
ylabel('幅度');
subplot(5,1,5);
plot(t, y_stop);
title('带阻滤波后的信号时域图');
xlabel('时间 (s)');
ylabel('幅度');
%% 

% 频域图
N = length(x);
X = fft(x);
Y_low = fft(y_low);
Y_high = fft(y_high);
Y_bandpass = fft(y_bandpass);
Y_stop = fft(y_stop);
f = (0:N-1) * Fs / N;
figure;
subplot(5,1,1);
plot(f, abs(X));
title('滤波前的信号频域图');
xlabel('频率 (Hz)');
ylabel('幅度');
subplot(5,1,2);
plot(f, abs(Y_low));
title('低通滤波后的信号频域图');
xlabel('频率 (Hz)');
ylabel('幅度');
subplot(5,1,3);
plot(f, abs(Y_high));
title('高通滤波后的信号频域图');
xlabel('频率 (Hz)');
ylabel('幅度');
subplot(5,1,4);
plot(f, abs(Y_bandpass));
title('带通滤波后的信号频域图');
xlabel('频率 (Hz)');
ylabel('幅度');
subplot(5,1,5);
plot(f, abs(Y_stop));
title('带阻滤波后的信号频域图');
xlabel('频率 (Hz)');
ylabel('幅度');