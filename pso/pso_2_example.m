clc
clear
close all

%% 參數定義

d=4; % 維度是4 [a1,a2,a3,b]
t=0:0.01:10; % 迭代
y=3*sin(2*pi*5*t).*exp(-0.7*t)+1; % y 的函式
% cost_func=mean((y-y_head)^2); % 定義 cost function

%% 先繪出圖

plot(t,y)
xlabel("Iteration")
ylabel("prediction")
grid on