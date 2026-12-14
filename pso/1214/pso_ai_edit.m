clc
clear
close all

% 1. 基本參數與邊界設定
N    = 30;                  % 粒子數
d    = 2;                   % 變數維度
maxIter = 100;                 % 最大迭代次數
lb      = [-10, -10];          % 各維度下界
ub      = [ 10,  10];          % 各維度上界

w  = 0.7;                      % 慣性權重
c1 = 1.5;                      % 個體學習因子
c2 = 1.5;                      % 社會學習因子

% 目標函式範例（求最小值）
costFunc = @(x) x(1)^2 + x(2)^2;

% 2. 初始化粒子位置與速度
pos = lb + rand(N, d) .* (ub - lb); % 在 [lb, ub] 均勻隨機初始化位置
vel = zeros(N, d);                   % 初始速度設為 0（亦可改用小範圍隨機數）

% 3 & 4. 評估初始適應值，並建立 pbest 與 gbest
pbest_pos  = pos;
pbest_cost = inf(N, 1);
gbest_cost = inf;
gbest_pos  = zeros(1, d);

for i = 1:N
    pbest_cost(i) = costFunc(pos(i, :));
    if pbest_cost(i) < gbest_cost
        gbest_cost = pbest_cost(i);
        gbest_pos  = pos(i, :);
    end
end
