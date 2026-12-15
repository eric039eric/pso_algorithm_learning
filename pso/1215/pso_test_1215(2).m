clc
clear
close all

%% 參數定義

N=50; % 粒子數量
d=3; % 維度是3 [a1,a2,b]
t=-10:0.01:10; % 疊代
y=0.7.*exp(-0.4*t)+1; % y 的函式 y=a1.*exp(a2*t)+b
y_head=0.688.*exp(-0.4*t)+1.03; % 預測的 y_head (擬合模型)
y_target=rand(N,d);
objFunc= @(y) cost_func_1215_2(y,y_head); % 定義 cost function

% 參數設定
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

% 後來更新的寫法(參考老師的影片)
%for k=1:d
    %if ub(k)==1 | lb(k)==1 % 如果位置邊界有1的話，那麼速度邊界也會是1
        %vmax(k,1)=1;
        %vmin(k,1)=-1;
    %else
        %vmax(k,1)=rho*(ub(k)-lb(k));
        %vmin(k,1)=-vmax(k,1);
    %end
%end


%% 初始化

pos=lb+rand(N,d).*(ub-lb); % 初始化位置
vel=zeros(N,d); % 初始化速度

pbest_pos=pos;
pbest_cost=inf(N,1); % 建立一個(N,1)的陣列維度出來
gbest_cost=inf; % 先建立一個1*1維度矩陣，裡面的值是inf
gbest_pos=zeros(1,d); % 初始化出群體最佳位置，建立1*d維度矩陣


% 開始初始化(第0輪)
for i=1:N
    pbest_cost(i)=objFunc(pos(i,:)); % 計算逐次位置的cost值(配合打包好的副函式進行計算)
    if pbest_cost(i)<gbest_cost % 如果個體位置最佳cost小於群體最佳的cost
        gbest_cost=pbest_cost(i); % 那麼群體最佳cost就會等於個體位置最佳cost
        gbest_pos=pos(i,:); % 群體最佳位置會等於位置的(第i個粒子,所有column的數值)
    end

end
%% 計算粒子適應值




%% 更新速度、位置向量

for i=1:maxiter
    r1=rand(N,d); % 隨機產生0~1的亂數
    r2=rand(N,d); % 隨機產生0~1的亂數
    
    % 更新速度
    vel=w*vel+c1*r1.*(pbest_pos-pos)+c2*r2.*(repmat(gbest_pos,N,1)-pos);
    
    % 速度邊界限制
    vel=max(vel,vmin);
    vel=min(vel,vmax);
    
    % 更新位置
    pos=pos+vel;

    % 位置邊界限制
    pos=max(pos,lb);
    pos=min(pos,ub);

    
end




%% 越界處理








%% 先繪出圖

plot(t,y,'-r','LineWidth', 1.5)
hold on
plot(t,y_head,'-g','LineWidth', 1.5)
hold off
xlabel("Iteration")
ylabel("prediction")
legend('true','prediction')
grid on