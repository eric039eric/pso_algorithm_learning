clc
clear
close all

%% 參數定義


d=3; % 維度是3 [a1,a2,b]
t=-10:0.01:10; % 疊代
y=0.7.*exp(-0.4*t)+1; % y 的函式 y=a1.*exp(a2*t)+b
y_head=0.688.*exp(-0.4*t)+1.03; % 預測的 y_head (擬合模型)
cost_func= @(y) cost(y,y_head); % 定義 cost function

% 參數設定
w=1; % 慣性權重(決定粒子保留多少原本的速度)
wd=0.99; % 慣性權重衰減倍率
c1=1.5; % 自身經驗學習因子
c2=2; % 群體經驗學習因子
rho=0.05; % 限制粒子每次更新的速度
N=50; % 粒子數量
maxiter=100; % 最大迭代次數
tolerance=1e-3; % 迭代更新後，如果誤差值是在這個範圍之內，則判定為收斂，停止計算pso
r1=rand(); % 隨機產生0~1的亂數
r2=rand(); % 隨機產生0~1的亂數


ub=[1,1,2]; % 位置上界限
lb=[-1,-1,-2]; % 位置下界限

% 先前我自己一開始寫的速度上下界設定

%v_ub=[1,1,1]; % 速度上邊界設定
%v_lb=[0,0,0]; %速度下邊界設定

%vmax=rho*(ub-lb); % 最大速度
%vmin=-vmax; %最小速度

vmax=[]; % 速度越界上限
vmin=[]; % 速度越界下限

% 後來更新的寫法(參考老師的影片)
for k=1:d
    if ub(k)==1 | lb(k)==1 % 如果位置邊界有1的話，那麼速度邊界也會是1
        vmax(k,1)=1;
        vmin(k,1)=-1;
    else
        vmax(k,1)=rho*(ub(k)-lb(k));
        vmin(k,1)=-vmax(k,1);
    end
end


%% 初始化

empty_particle.pos=[]; % 粒子目前的位置
empty_particle.vel=[]; % 粒子目前的速度
empty_particle.cost=[]; % 粒子目前的cost
empty_particle.best.pos=[]; % 粒子曾經到達的最佳位置
empty_particle.best.cost=[]; % 粒子曾經到達的最佳cost

particle=repmat(empty_particle,N,1);
%X=lb+rand(N,d).*(ub-lb); % 粒子初始位置
%V=zeros(N,d); % 粒子初始速度=0
%f=zeros(N,1);

p_best=[];
p_best.cost=[];
g_best.pos=[];
g_best.cost=Inf;
g_best.cost.history=[]; % 紀錄群體歷史最佳cost值(可能不會更新)

% 開始初始化(第0輪)
for i=1:N
    particle(i).pos=lb+rand(1,d).*(ub-lb); % 初始化位置，給他上限下限一個範圍去隨機化一個位置
    particle(i).vel=zeros(1,d); % 初始化速度
    particle(i).cost=cost_func(particle(i).pos); % 估算cost

    % 更新個人最佳解
    particle(i).best.pos=particle(i).pos;
    particle(i).best.cost=particle(i).cost;

    % 更新群體最佳解
    if particle(i).best.cost<g_best.cost

        g_best=particle(i).best;
    end

end
%% 計算粒子適應值




%% 更新速度、位置向量

for i=1:N
    v1=w*particle(i).vel+c1*r1.*(empty_particle.best.pos(i)-particle(i).pos)+c2*r2.*(g_best(i)-empty_particle.pos);
    
    
    x1=particle(i).pos+v(i);

end

v1
x1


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