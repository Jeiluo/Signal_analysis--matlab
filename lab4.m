%% 一维信号小波变换去噪
load noissin; %加载 noissin 函数信号
t = 1:1000;
e0 = sin(0.03*t);%原始信号
e1 = noissin ; %噪声待处理信号

subplot(2,1,1);
plot(e0);
title('原始信号')
subplot(2,1,2);
plot(e1);
title('噪声信号');
%% 
% 使用 db4 对信号进行小波变换 4 层分解
[c_db4,l_db4] = wavedec(e1, 4, "db4");
subplot(3,2,1);
plot(e0);
title('原始信号')
subplot(3,2,2);
plot(e1);
title('噪声信号（db4）');
% 提取第一层低频图像实现信号去噪
image1 = wrcoef('a', c_db4, l_db4, "db4", 1);
subplot(3,2,3);
plot(image1);
title('db4 第一层低频图像');
% 提取第二层低频图像实现信号去噪
image2 = wrcoef('a', c_db4, l_db4, "db4", 2);
subplot(3,2,4);
plot(image2);
title('db4 第二层低频图像');
% 提取第三层低频图像实现信号去噪
image3 = wrcoef('a', c_db4, l_db4, "db4", 3);
subplot(3,2,5);
plot(image3);
title('db4 第三层低频图像');
% 提取第四层低频图像实现信号去噪
image4 = wrcoef('a', c_db4, l_db4, "db4", 4);
subplot(3,2,6);
plot(image4);
title('db4 第四层低频图像');
%% 
figure;
% 使用 sym8 对信号进行小波变换 4 层分解
[c_sym8,l_sym8] = wavedec(e1, 4, "sym8");
subplot(3,2,1);
plot(e0);
title('原始信号')
subplot(3,2,2);
plot(e1);
title('噪声信号（sym8）');
% 提取第一层低频图像实现信号去噪
image1 = wrcoef('a', c_sym8, l_sym8, "sym8", 1);
subplot(3,2,3);
plot(image1);
title('sym8 第一层低频图像');
% 提取第二层低频图像实现信号去噪
image2 = wrcoef('a', c_sym8, l_sym8, "sym8", 2);
subplot(3,2,4);
plot(image2);
title('sym8 第二层低频图像');
% 提取第三层低频图像实现信号去噪
image3 = wrcoef('a', c_sym8, l_sym8, "sym8", 3);
subplot(3,2,5);
plot(image3);
title('sym8 第三层低频图像');
% 提取第四层低频图像实现信号去噪
image4 = wrcoef('a', c_sym8, l_sym8, "sym8", 4);
subplot(3,2,6);
plot(image4);
title('sym8 第四层低频图像');

%% 一维信号自适应滤波处理
%%自适应滤波的最小均方误差法LMS
clc,clear,close all;
g=100;%滤波次数
L=1024;%信号长度
k=128;%滤波器阶数
pp=zeros(g,L-k);
u=0.001;
for q=1:g
    t=1:L;
    a=1;
    s=a*sin(0.05*pi*t);
    figure(1);
    subplot(311);
    plot(s);
    title('信号s时域波形');
    xlabel('n');
    axis([0,L,-a-1,a+1]);
    xn=awgn(s,5);               %信噪比5dB的WGN
    y=zeros(1,L);
    y(1:k)=xn(1:k);
    w=zeros(1,k);
    e=zeros(1,L);
    for i=(k+1):L
        XN=xn((i-k+1):(i));
        y(i)=w*XN';
        e(i)=s(i)-y(i);
        pp(i)=pp(i)+e(i);
        w=w+u*e(i)*XN;
    end
end
subplot(312)
plot(xn);
title('信号加高斯白噪声后的时域波形');
axis([0,L,-a-2,a+2]);
subplot(313)
plot(y);
axis([0,L,-a-1,a+1]);
title('LMS算法自适应滤波后的输出时域波形');

% 维纳滤波，调用自定义的wienerfilt函数进行滤波
[window_size, noise_psd] = deal(11, var(xn - s));  % 假设噪声方差等于加噪信号与原始信号之差的方差

wiener_filtered_signal = wienerfilt(xn, window_size, noise_psd);

% 绘图
figure;
subplot(311);
plot(s);
axis([0,L,-a-2,a+2]);
title('信号s时域波形');
subplot(312)
plot(xn);
title('信号加高斯白噪声后的时域波形');
axis([0,L,-a-2,a+2]);
subplot(313)
plot(wiener_filtered_signal);
axis([0,L,-a-1,a+1]);
title('维纳滤波后的输出时域波形');

%  卡尔曼滤波
noise_std = sqrt(0.01);  % 假设的噪声标准差
% 卡尔曼滤波参数设置
n = length(t);
Q = 1e-5;  % 过程噪声协方差
R = noise_std^2;  % 测量噪声协方差
x = zeros(n, 1);  % 状态估计
P = 1;  % 状态估计误差协方差
x_hat = zeros(n, 1);  % 卡尔曼滤波后的信号

% 初始状态估计
x(1) = xn(1);

% 卡尔曼滤波
for k = 2:n
    % 预测
    x_pred = x(k-1);
    P_pred = P + Q;
    
    % 更新
    K = P_pred / (P_pred + R);  % 卡尔曼增益
    x(k) = x_pred + K * (xn(k) - x_pred);
    P = (1 - K) * P_pred;
    
    % 存储滤波后的信号
    x_hat(k) = x(k);
end

% 绘图
figure;
subplot(311);
plot(s);
axis([0,L,-a-2,a+2]);
title('信号s时域波形');
subplot(312)
plot(xn);
title('信号加高斯白噪声后的时域波形');
axis([0,L,-a-2,a+2]);
subplot(313)
plot(wiener_filtered_signal);
axis([0,L,-a-1,a+1]);
title('卡尔曼滤波后的输出时域波形');

%% 音频信号自适应滤波
clc;clear all;close all;
% 产生信号源
[X,Fs] = audioread('Rolling in the Deep.wav');%音频过长无法计算自相关
signal = X(:,1); %取出双通道中其中一个通道作为信号源signal
audiowrite('原始音频.wav',signal,Fs); %创建原始音频.wav
n = length(signal);
t=(0:n-1);
figure;
subplot(3,1,1);
plot(t,signal);grid;ylim([-2 2]);
ylabel('幅度');
xlabel('时间');
title('原始音频信号');

% 产生噪声信号
dn = awgn(signal,10);             %加入信噪比为10dB的高斯白噪声
noise=dn-signal;
audiowrite('含噪音频.wav',dn,Fs); %创建含噪音频
subplot(3,1,2);
plot(t,dn);grid;ylim([-2 2]);
ylabel('幅度');
xlabel('时间');
title('含噪音频信号');
 
% LMS滤波算法
M = 128;     %滤波器阶数M
u = 0.0004;  %滤波器的步长 
[yLMS,W,eLMS] =LMSfilter(noise,dn,M,u);
 
% 绘制去噪后的语音信号
subplot(3,1,3);
plot(t,eLMS);grid;ylim([-2 2]);
ylabel('幅度');
xlabel('时间');
title('LMS去噪后的音频信号');
audiowrite('LMS去噪音频.wav',yLMS,Fs);%保存去除噪声的音频
 
%绘制剩余噪声
e = signal-eLMS;%剩余噪声
figure;
subplot(2,1,1);
plot(t,e);grid;
ylabel('幅度');
xlabel('时间');
title('LMS剩余的噪声');
 
% 一小段三个信号比较
subplot(2,1,2);
ct=(1000000:1005000);
plot(ct,eLMS(1000000:1005000,1 ),'r',ct,e(1000000:1005000,1),'g',ct,signal(1000000:1005000,1),'b');
axis([1000000,1005000,-1,1]);
ylabel('幅度');
xlabel('时间');
legend('去噪后的语音信号','剩余噪声','原始音频');
title('LMS滤波后一小段三个信号比较');

%% 音频信号卡尔曼滤波
%  卡尔曼滤波
noise_std = sqrt(0.01);  % 假设的噪声标准差
% 卡尔曼滤波参数设置
Q = 1e-5;  % 过程噪声协方差
R = noise_std^2;  % 测量噪声协方差
x = zeros(n, 1);  % 状态估计
P = 1;  % 状态估计误差协方差
x_hat = zeros(n, 1);  % 卡尔曼滤波后的信号

% 初始状态估计
x(1) = dn(1);

% 卡尔曼滤波
for k = 2:n
    % 预测
    x_pred = x(k-1);
    P_pred = P + Q;
    
    % 更新
    K = P_pred / (P_pred + R);  % 卡尔曼增益
    x(k) = x_pred + K * (dn(k) - x_pred);
    P = (1 - K) * P_pred;
    
    % 存储滤波后的信号
    x_hat(k) = x(k);
end
%绘图
figure;
subplot(3,1,1);
plot(t,signal);grid;ylim([-2 2]);
ylabel('幅度');
xlabel('时间');
title('原始音频信号');
subplot(3,1,2);
plot(t,dn);grid;ylim([-2 2]);
ylabel('幅度');
xlabel('时间');
title('含噪音频信号');
% 绘制去噪后的语音信号
subplot(3,1,3);
plot(t,x_hat);grid;ylim([-2 2]);
ylabel('幅度');
xlabel('时间');
title('卡尔曼去噪后的音频信号');
audiowrite('卡尔曼去噪音频.wav',x_hat,Fs);%保存去除噪声的音频

%绘制剩余噪声
e = signal-x_hat;%剩余噪声
figure;
subplot(2,1,1);
plot(t,e);grid;
ylabel('幅度');
xlabel('时间');
title('卡尔曼滤波剩余的噪声');
 
% 一小段三个信号比较
subplot(2,1,2);
plot(ct,x_hat(1000000:1005000,1 ),'r',ct,e(1000000:1005000,1),'g',ct,signal(1000000:1005000,1),'b');
axis([1000000,1005000,-1,1]);
ylabel('幅度');
xlabel('时间');
legend('去噪后的语音信号','剩余噪声','原始音频');
title('wiener滤波后一小段三个信号比较');

%% 光学影像处理

% 读取光学影像
opticalImage = imread('GF2_Barcelona_41.4122_2.2088.tif');

figure;
imshow(opticalImage);
title('原始光学影像');

%% 

% 显示原始光学影像
figure('Name','光学影像处理');
subplot(2,2,1);
imshow(opticalImage);
title('原始光学影像');

% 多种小波变换,进行二层分解
waveletFunctions = {'db2', 'db4', 'sym4'};
for i = 1:length(waveletFunctions)
    [cA,cH,cV,cD] = dwt2(opticalImage,waveletFunctions{i});
    [cA_1,cH_1,cV_1,cD_1] = dwt2(cA,waveletFunctions{i});

    % 将对角线细节图像数据类型转换为 uint8 以方便显示
    cD_uint8 = uint8(mat2gray(cD_1)*255);
    
    
    % 绘制原始图像与小波变换效果图
    subplot(2,2,i+1);
    imshow(cD_uint8);
    title(['小波变换对角线细节图像（', waveletFunctions{i}, '）']);
end

%% 
%构建噪声图像
I_noise = imnoise(opticalImage,'salt & pepper',0.1);
% 高频系数阈值选择
thr = 2*mean(mean2(opticalImage));
% 使用软阈值和硬阈值方法处理
[cA1,cH1,cV1,cD1] = dwt2(I_noise,'db4');
cH1Soft = softThreshold(cH1,thr);
cV1Soft = softThreshold(cV1,thr);
cD1Soft = softThreshold(cD1,thr);
cH1Hard = hardThreshold(cH1,thr);
cV1Hard = hardThreshold(cV1,thr);
cD1Hard = hardThreshold(cD1,thr);

% 低频系数线性增强
cA1EnhancedLinear = cA1 * 1.5; 

% 使用不同阈值处理后的逆变换图像
reconstructedImageSoft = idwt2(cA1EnhancedLinear,cH1Soft,cV1Soft,cD1Soft,'db4');
reconstructedImageHard = idwt2(cA1EnhancedLinear,cH1Hard,cV1Hard,cD1Hard,'db4');

% 将处理后的图像数据类型转换为 uint8 以方便显示
reconstructedImageSoft = uint8(mat2gray(reconstructedImageSoft)*255);
reconstructedImageHard = uint8(mat2gray(reconstructedImageHard)*255);

% 绘制原始图像与阈值处理效果图
figure;
subplot(2,2,1);
imshow(opticalImage);
title('原始光学影像');
subplot(2,2,2);
imshow(I_noise);
title('噪声影像');
subplot(2,2,3);
imshow(reconstructedImageSoft,[]);
title('软阈值处理后的光学影像');
subplot(2,2,4);
imshow(reconstructedImageHard,[]);
title('硬阈值处理后的光学影像');

%% 
% 计算光学影像加噪声后和处理后的信噪比和结构相似性指标
[psnrOpticalnoise, ssimOpticalnoise] = psnr_ssim(opticalImage,I_noise);
[psnrOpticalSoft, ssimOpticalSoft] = psnr_ssim(opticalImage,reconstructedImageSoft);
[psnrOpticalHard, ssimOpticalHard] = psnr_ssim(opticalImage,reconstructedImageHard);

% 显示光学影像处理前后的评价指标
disp(['加噪声光学影像：PSNR = ', num2str(psnrOpticalnoise), ', SSIM = ', num2str(ssimOpticalnoise)]);
disp(['软阈值处理光学影像：PSNR = ', num2str(psnrOpticalSoft), ', SSIM = ', num2str(ssimOpticalSoft)]);
disp(['硬阈值处理光学影像：PSNR = ', num2str(psnrOpticalHard), ', SSIM = ', num2str(ssimOpticalHard)]);

%% 
% 自适应滤波处理部分
filteredImageMedian = I_noise;
filteredImageWiener = I_noise;
filteredImageButterworth = I_noise;

% 自适应中值滤波
for channel = 1:3
    filteredImageMedian(:,:,channel) = medfilt2(I_noise(:,:,channel), [3 3]); % 使用中值滤波器，调整窗口大小
    filteredImageMedian(:,:,channel) = adapthisteq(filteredImageMedian(:,:,channel),'ClipLimit',0.01,'Distribution','rayleigh');
end

% 自适应维纳滤波
for channel = 1:3
    localVariance = stdfilt(I_noise(:,:,channel)); % 计算局部方差
    filteredImageWiener(:,:,channel) = wiener2(I_noise(:,:,channel), [3 3], localVariance); % 调整窗口大小并使用局部方差
end

% 巴特沃斯滤波
for channel = 1:3
    filteredImageButterworth(:,:,channel) = imgaussfilt(I_noise(:,:,channel), 1); % 减小标准差
end

% 绘制原始图像与自适应滤波效果图
figure('Name','自适应滤波处理效果');
subplot(2,2,1);
imshow(I_noise);
title('加噪声影像');
subplot(2,2,2);
imshow(filteredImageMedian);
title('自适应中值滤波后的光学影像');
subplot(2,2,3);
imshow(filteredImageWiener);
title('自适应维纳滤波后的光学影像');
subplot(2,2,4);
imshow(filteredImageButterworth);
title('巴特沃斯滤波后的光学影像');
%% 
% 计算光学影像处理后的信噪比和结构相似性指标
[psnrOpticalnoise, ssimOpticalnoise] = psnr_ssim(opticalImage,I_noise);
[psnrOpticalMedian, ssimOpticalMedian] = psnr_ssim(opticalImage,filteredImageMedian);
[psnrOpticalWiener, ssimOpticalWiener] = psnr_ssim(opticalImage,filteredImageWiener);
[psnrOpticalButterworth, ssimOpticalButterworth] = psnr_ssim(opticalImage,filteredImageButterworth);

% 显示光学影像处理后的评价指标
disp(['加噪声光学影像：PSNR = ', num2str(psnrOpticalnoise), ', SSIM = ', num2str(ssimOpticalnoise)]);
disp(['自适应中值滤波光学影像：PSNR = ', num2str(psnrOpticalMedian), ', SSIM = ', num2str(ssimOpticalMedian)]);
disp(['自适应维纳滤波光学影像：PSNR = ', num2str(psnrOpticalWiener), ', SSIM = ', num2str(ssimOpticalWiener)]);
disp(['巴特沃斯滤波光学影像：PSNR = ', num2str(psnrOpticalButterworth), ', SSIM = ', num2str(ssimOpticalButterworth)]);

%% %% GNSS时序信号小波变换

% 读取数据
data = importdata('gnss_data.txt');
dates_str = data.textdata;
values = data.data;

% 将日期字符串转换为日期向量
dates = datetime(dates_str, 'InputFormat', 'yyyy-MM-dd');

% 绘制原始信号
figure;
subplot(1,1,1);
plot(dates, values);
title('原始信号');
xlabel('日期');
ylabel('值');

% 使用 db4 对信号进行小波变换 4 层分解
[c_db4,l_db4] = wavedec(values, 4, "db4");

figure;
% 提取第一层低频图像
image1 = wrcoef('a', c_db4, l_db4, "db4", 1);
subplot(2,2,1);
plot(dates, image1);
title('db4 第一层低频图像');

% 提取第二层低频图像
image2 = wrcoef('a', c_db4, l_db4, "db4", 2);
subplot(2,2,2);
plot(dates, image2);
title('db4 第二层低频图像');

% 提取第三层低频图像
image3 = wrcoef('a', c_db4, l_db4, "db4", 3);
subplot(2,2,3);
plot(dates, image3);
title('db4 第三层低频图像');

% 提取第四层低频图像
image4 = wrcoef('a', c_db4, l_db4, "db4", 4);
subplot(2,2,4);
plot(dates, image4);
title('db4 第四层低频图像');
%% 

% 使用 sym8 对信号进行小波变换 4 层分解
[c_sym8,l_sym8] = wavedec(values, 4, "sym8");

figure;
% 提取第一层低频图像
image1 = wrcoef('a', c_sym8, l_sym8, "sym8", 1);
subplot(2,2,1);
plot(dates, image1);
title('sym8 第一层低频图像');

% 提取第二层低频图像
image2 = wrcoef('a', c_sym8, l_sym8, "sym8", 2);
subplot(2,2,2);
plot(dates, image2);
title('sym8 第二层低频图像');

% 提取第三层低频图像
image3 = wrcoef('a', c_sym8, l_sym8, "sym8", 3);
subplot(2,2,3);
plot(dates, image3);
title('sym8 第三层低频图像');

% 提取第四层低频图像
image4 = wrcoef('a', c_sym8, l_sym8, "sym8", 4);
subplot(2,2,4);
plot(dates, image4);
title('sym8 第四层低频图像');
%% GNSS时序信号自适应滤波
% 自适应中值滤波
filteredValuesMedian = medfilt1(values, 3); % 使用一维中值滤波器，调整窗口大小

% 一维信号的简单自适应滤波器（假设使用移动平均滤波器并根据局部方差调整权重）
windowSize = 5; % 窗口大小
filteredValuesAdaptive = zeros(size(values));
for i = windowSize+1:length(values)-windowSize
    localValues = values(i-windowSize:i+windowSize);
    localVariance = var(localValues);
    weights = exp(-localValues.^2/(2*localVariance));
    filteredValuesAdaptive(i) = sum(weights.*localValues)/sum(weights);
end

% 巴特沃斯滤波（这里假设使用一维的巴特沃斯滤波器，需要安装 signal 处理工具箱）
Fs = 1; % 假设采样频率
fc = 0.2; % 截止频率（可调整）
[b,a] = butter(4,fc/(Fs/2)); % 调整截止频率等参数
filteredValuesButterworth = filter(b,a,values);

% 绘制原始信号与自适应滤波效果图
figure('Name','自适应滤波处理效果');
subplot(2,2,1);
plot(dates, values);
title('原始信号');
xlabel('日期');
ylabel('值');
subplot(2,2,2);
plot(dates, filteredValuesMedian);
title('自适应中值滤波后的信号');
xlabel('日期');
ylabel('值');
subplot(2,2,3);
plot(dates, filteredValuesAdaptive);
title('自适应滤波后的信号');
xlabel('日期');
ylabel('值');
subplot(2,2,4);
plot(dates, filteredValuesButterworth);
title('巴特沃斯滤波后的信号');
xlabel('日期');
ylabel('值');
%% 实验当中的函数

% 软阈值函数
function y = softThreshold(x,t)
    y = sign(x).*max(abs(x)-t,0);
end

% 硬阈值函数
function y = hardThreshold(x,t)
    y = x.*(abs(x)>t);
end


function [psnrValue, ssimValue] = psnr_ssim(image1, image2)
    if size(image1,3) == 3 % 如果是 RGB 图像
        psnrValues = zeros(1,3);
        ssimValues = zeros(1,3);
        for channel = 1:3
            mseValue = mean(mean((double(image1(:,:,channel)) - double(image2(:,:,channel))).^2));
            if mseValue == 0
                psnrValues(channel) = inf;
            else
                psnrValues(channel) = 10*log10(255^2/mseValue);
            end
            ssimValues(channel) = ssim(image1(:,:,channel),image2(:,:,channel));
        end
        psnrValue = mean(psnrValues);
        ssimValue = mean(ssimValues);
    else % 如果是灰度图像
        mseValue = mean((double(image1) - double(image2)).^2);
        if mseValue == 0
            psnrValue = inf;
        else
            psnrValue = 10*log10(255^2/mseValue);
        end
        ssimValue = ssim(image1,image2);
    end
end

% 自定义维纳滤波函数
function filtered_signal = wienerfilt(input_signal, window_size, noise_var)
    % 获取输入信号长度
    N = length(input_signal);
    % 初始化滤波后的信号
    filtered_signal = zeros(size(input_signal));
    % 计算窗口一半的长度（用于后续的滑动窗口操作）
    half_win = floor(window_size / 2);
    
    % 对每个样本点进行滤波处理（采用滑动窗口的方式）
    for n = 1:N
        % 确定当前窗口内的信号范围（处理边界情况）
        start_idx = max(1, n - half_win);
        end_idx = min(N, n + half_win);
        window_signal = input_signal(start_idx:end_idx);
        
        % 计算窗口内信号的自相关
        rxx = xcorr(window_signal, 'unbiased');
        rxx = rxx(floor(length(rxx)/2)+1:end);
        
        % 计算信号与期望信号的互相关
        % 这里暂且用输入信号自身当作期望信号（不太准确，只是示例简化）
        rsx = xcorr(window_signal, input_signal(start_idx:end_idx), 'unbiased');
        rsx = rsx(floor(length(rsx)/2)+1:end);
        
        % 防止自相关值过小导致数值不稳定，设置极小值阈值
        epsilon = 1e-10;
        rxx(rxx < epsilon) = epsilon;
        
        % 计算维纳滤波器的系数（根据维纳滤波原理）
        h = rsx ./ (rxx + noise_var);
        
        % 检查h和window_signal维度是否匹配，若不匹配进行调整
        if length(h) > length(window_signal)
            h = h(1:length(window_signal));
        elseif length(h) < length(window_signal)
            h = [h; zeros(length(window_signal) - length(h), 1)];
        end
        
        % 对当前窗口中心样本点进行滤波（卷积操作）
        temp_result = conv(h, window_signal) * 0.5; % 乘以0.5是因为卷积操作会扩展信号的长度
        filtered_signal(n) = temp_result(half_win + 1);
    end
end

function [y,W,e]=LMSfilter(xn,d,L,mu)
% 输入参数:
%     xn   输入的信号序列      (列向量)
%     d   所期望的响应序列    (列向量)
%     L    滤波器的阶数        (标量)
%     mu   收敛因子(步长)      (标量)     要求0<mu<xn的相关矩阵最大特征值的倒数
% 输出参数:
%     W    滤波器的权值矩阵     (矩阵)
%          大小为M x t,
%     e   误差序列(t x 1)    (列向量)
%     y   实际输出序列         (列向量)
    t = length(xn);
    e = zeros(t,1);             % 误差序列,en(k)表示第k次迭代时预期输出与实际输入的误差
    W = zeros(L,t);             % 每一行代表一个加权参量,每一列代表-次迭代,初始为0
    % 迭代计算
    for k = L:t                  % 第k次迭代
        x = xn(k:-1:k-L+1);        % 滤波器L个抽头的输入
        y = W(:,k-1).'*x;        % 滤波器的输出
        e(k) = d(k)- y ;        % 第k次迭代的误差
        W(:,k) = W(:,k-1) + 2*mu*e(k)*x;    % 滤波器权值计算的迭代式
    end
    % 求最优时滤波器的输出序列  r如果没有yn返回参数可以不要下面的
    y = inf * ones(size(xn)); % inf 是无穷大的意思
    for k = L:length(xn)
        x = xn(k:-1:k-L+1);
        y(k) = W(:,end).'* x;%用最后得到的最佳估计得到输出
    end
end