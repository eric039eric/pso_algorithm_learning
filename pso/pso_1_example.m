clc
clear
close all

%% 參數定義

d=3; % 維度是3 [a1,a2,b]
t=-10:0.01:10; % 迭代
y=0.7*exp(-0.4*t)+1; % y 的函式
% cost_func=mean((y-y_head)^2); % 定義 cost function
y_head=0.688.*exp(-0.4*t)+1.03; % 預測的 y_head (擬合模型)

% 參數設定
w=1; % 慣性權重
wd=0.99; % 慣性權重衰減倍率
c1=1.5; % 自身經驗學習因子
c2=2; % 群體經驗學習因子
rho=0.05; % 控制速度的參數(不讓粒子速度超越解空間的一個參數)

ub=[15,15,15]; % 上界限
lb=[0,0,0]; % 下界限
v_ub=[1,1,1]; % 速度上邊界設定
v_lb=[0,0,0]; %速度下邊界設定

vmax=rho*(ub(1,2)-lb(1,2)); % 最大速度
vmin=-vmax; %最小速度

%% 先繪出圖

plot(t,y,'-r','LineWidth', 1.5)
hold on
plot(t,y_head,'-g','LineWidth', 1.5)
hold off
xlabel("Iteration")
ylabel("prediction")
legend('true','prediction')
grid on