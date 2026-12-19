clc
clear
close all

N=50;
d=3;
t=1:0.01:10; % 取樣時間

% 三個未知數
a1=inf;
a2=inf;
a3=inf;


y=0.7.*exp(-0.4*t)+1; % 正確答案
pred=a1.*exp(a2*t)+a3; % 預測的值 (三個未知數)
cost=mean((y-pred).^2); % 要計算的 MSE

%% 參數設定
w=1.2; % 慣性權重(決定粒子保留多少原本的速度)
wd=0.99; % 慣性權重衰減倍率
c1=1.5; % 自身經驗學習因子
c2=2; % 群體經驗學習因子
rho=0.07; % 限制粒子每次更新的速度
maxiter=150; % 最大迭代次數
tolerance=1e-3; % 迭代更新後，如果誤差值是在這個範圍之內，則判定為收斂，停止計算pso
rng(1);

ub=[1 1 2]; % 位置上界限
lb=[-1 -1 -2]; % 位置下界限

vmax=rho.*(ub-lb);
vmin=-vmax;

%% 初始化
pos=lb+rand(N,d).*(ub-lb); % 在位置向量裡面隨機產生(N個粒子,d個維度)的矩陣，再加上下界限，再點乘以(上界限減掉下界限)
vel=zeros(N,d); % 速度直接隨機生成(N個粒子,d個維度)的矩陣

pbest_pos=pos;
pbest_cost=inf(N,1); % 建立一個(N,1)的陣列維度出來
gbest_cost=inf; % 先建立一個(N,1)維度矩陣，裡面的值是inf
gbest_pos=zeros(1,d); % 初始化出群體最佳位置，建立1*d維度矩陣
gbest_cost_history=[]; % 先建立一個給gbest_cost可以記錄的地方

%% 更新速度、位置
for k=1:maxiter
    for i=1:N
        r1=rand();
        r2=rand();
    
    
        vel(i,:)=w*vel(i,:)+c1*r1.*(pbest_pos(i,:)-pos(i,:))+c2*r2.*(gbest_pos(1,:)-pos(i,:));


% 越界問題處理
% 如果說一個粒子超越了解空間的範圍[xi_min,xi,...,xi_max]，那解決方法可以使用位置
% 個粒子在隨機生成一個數字使的粒子被拉回解空間內。

% 同理，速度也是一樣。
        if vel(i,:)>vmax
            vel(i,:)=vmax;
        elseif vel(i,:)<vmin
            vel(i,:)=vmin;
        end

    % 更新位置
        pos(i,:)=vel(i,:)+pos(i,:);

    % 位置越界處理
        if pos(i,:)>ub(1,:)
        % pos(i,:)=lb+rand(N,d).*(ub-lb); 錯誤寫法，會變成50*3的資料維度
        % 我的想法:我要更新的應該是單一粒子位置之每個[a1,a2,a3]數值
        elseif pos(i,:)<lb(1,:)
        % pos(i,:)=lb+rand(N,d).*(ub-lb); 錯誤寫法，會變成50*3的資料維度
        end

        pbest_pos(i,:)=pos(i,:);
    
    
    % % 更新pbest、gbest
    % 
    % if pbest_cost<gbest_cost
    %     gbest_cost=pbest_cost(i,1);
    %     gbest_pos=pbest_pos(i,:);
    % end
    
    % 更新粒子自身最佳pbest

        if cost<pbest_cost(i,1)
            pbest_cost(i,1)=cost;
            pbest_pos(i,:)=pos(i,:); % 更新每個粒子自身最佳位置
        end
    
    % 更新粒子群群體最佳gbest

        if pbest_cost(i,1)<gbest_cost
            gbest_cost=pbest_cost(i,1);
            gbest_pos=pbest_pos(i,:); % 12/17 更新:今天把gbest_pos(i,:)=pbest_pos(i,:)改成gbest_pos=pbest_pos(i,:)之後，workspace裡面的gbest_pos資料維度也不會亂跳了
        end



    end

    over_pos=zeros(maxiter,N);
    over_vel=zeros(maxiter,N);

%% 記錄每一輪之gbest_cost
    gbest_cost_history(k,1)=gbest_cost;

    disp(['疊代: ',num2str(k),' ,最佳cost: ',num2str(gbest_cost)]')
    disp(['群體最佳位置: ',num2str(gbest_pos)])

% 如果經過疊代更新後的cost之相對誤差在此值內，則判定收斂，並結束pso計算
    if gbest_cost<tolerance
        disp('此計算已收斂')
        break
    end

end

s=gbest_pos;

%% 繪圖

pred=searchFcn(s,t);
figure(1)
plot(t,y,t,pred,'r-.')
legend('true','prediction')
xlabel('t')
ylabel('')
grid on



figure(2)
plot(gbest_cost_history)
xlabel('Iteration')
ylabel('gbest cost function')
grid on
