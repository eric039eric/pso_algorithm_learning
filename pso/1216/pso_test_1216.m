clc
clear
close all

N=50; % 粒子數量
d=3; % 維度是3 [a1,a2,b]
t=1:100; % 疊代
y=0.7.*exp(-0.4*t)+1;

%% 參數設定
w=1; % 慣性權重(決定粒子保留多少原本的速度)
wd=0.99; % 慣性權重衰減倍率
c1=1.5; % 自身經驗學習因子
c2=2; % 群體經驗學習因子
rho=0.05; % 限制粒子每次更新的速度
maxiter=100; % 最大迭代次數
tolerance=1e-3; % 迭代更新後，如果誤差值是在這個範圍之內，則判定為收斂，停止計算pso



ub=[1 1 2]; % 位置上界限
lb=[-1 -1 -2]; % 位置下界限

vmax=rho.*(ub-lb); % 速度越界上限
vmin=-vmax; % 速度越界下限

%% 初始化

pos=lb+rand(N,d).*(ub-lb); % 初始化位置
vel=zeros(N,d); % 初始化速度

pbest_pos=pos;
pbest_cost=inf(N,1); % 建立一個(N,1)的陣列維度出來
gbest_cost=inf; % 先建立一個1*1維度矩陣，裡面的值是inf
gbest_pos=zeros(1,d); % 初始化出群體最佳位置，建立1*d維度矩陣


% 開始初始化
for i=1:N
    
    pred=searchFcn(pos(i,:));
    cost=cost_func_2(pred,y);

    pbest_pos(i,:)=pos(i,:);

    pbest_cost(i,1)=cost(i,1); % 計算逐次位置的cost值(配合打包好的副函式進行計算)

    if pbest_cost(i)<gbest_cost % 如果個體位置最佳cost小於群體最佳的cost
        gbest_cost=pbest_cost(i,1); % 那麼群體最佳cost就會等於個體位置最佳cost
        gbest_pos=pbest_pos(i,d); % 群體最佳位置會等於位置的(第i個粒子,所有column的數值)
    end




end

over_pos=zeros(maxiter,N);
over_vel=zeros(maxiter,N);

%% 開始執行更新

for k=1:maxiter

    for i=1:N

        r1=rand();
        r2=rand();

        % 更新速度
        vel(i,:)=w*vel(i,:)+c1*r1.*(pbest_pos(i,:)-pos(i,:))+c2*r2.*(gbest_pos(i,:)-pos(i,:));
        
        % 防止速度越界
        for p=1:d
            if vel(i,p)<vmin(p,1) | vel(i,p)>vmax(p,1) % 中間的 "|" 代表或者的意思

                vel(i,p)=selectrnd(vmax(p,1),vmin(p,1));
                over_vel(k,i)=1;
            end
        end

        % 更新位置
        pos(i,:)=vel(i,:)+pos(i,:);

        % 防止位置越界
        for p=1:d
            if pos(i,p)<lb(p,1) | pos(i,p)>ub(p,1)

                pos(i,p)=selectrnd(ub(p,1),lb(p,1));
                over_pos(k,i)=1;
            end
        end
    end

    % 再計算一次更新過後粒子的適應值
    pred=searchFcn(pos(i,:),t);
    cost=cost_func_2(pred,y);

    % 更新粒子自身最佳之cost值
    if cost(i,1)<pbest_cost(i,1)
        pbest_cost(i,1)=cost(i,1);
        pbest_pos(i,:)=pos(i,:); % 更新每個粒子自身最佳位置
    end

    w=w*wd;

    % 如果經過疊代更新後的cost之相對誤差在此值內，則判定收斂，並結束pso計算
    if gbest_cost<tolerance
        disp('此計算已收斂')
        break
    end
    
end