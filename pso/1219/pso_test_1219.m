clc
clear
close all

% curve fitting - Example 2

N=100; % 粒子數量
d=4; % 維度是3 [a1,a2,b] (12/19更改: 維度為4 [a1,a2,a3,b])
t=1:0.01:10; % 取樣時間
y=3*sin(2*pi*5*t).*exp(-0.7*t)+1; % 正確答案

%% 參數設定
w=1; % 慣性權重(決定粒子保留多少原本的速度)
wd=0.99; % 慣性權重衰減倍率
c1=1.5; % 自身經驗學習因子
c2=2; % 群體經驗學習因子
rho=0.05; % 限制粒子每次更新的速度
maxiter=150; % 最大迭代次數
tolerance=1e-3; % 迭代更新後，如果誤差值是在這個範圍之內，則判定為收斂，停止計算pso
%rng(5); % 控制全域偽隨機數生成器的種子、演算法與狀態


ub=[10 10 10 10]; % 位置上界限
lb=[-10 -10 -10 -10]; % 位置下界限

vmax=rho.*(ub-lb); % 速度越界上限
vmin=-vmax; % 速度越界下限

%% 初始化

pos=lb+rand(N,d).*(ub-lb); % 初始化位置
vel=zeros(N,d); % 初始化速度

pbest_pos=pos;
pbest_cost=inf(N,1); % 建立一個(N,1)的陣列維度出來
gbest_cost=inf; % 先建立一個(N,1)維度矩陣，裡面的值是inf
gbest_pos=zeros(1,d); % 初始化出群體最佳位置，建立1*d維度矩陣
gbest_cost_history=[]; % 先建立一個給gbest_cost可以記錄的地方


% 開始初始化
for i=1:N
    
    pred=searchFcn(pos(i,:),t);
    cost=cost_func_2(pred,y);

    pbest_pos(i,:)=pos(i,:);

    pbest_cost(i,1)=cost; % 計算逐次位置的cost值(配合打包好的副函式進行計算)  (改過)

    if pbest_cost(i)<gbest_cost % 如果個體位置最佳cost小於群體最佳的cost
        gbest_cost=pbest_cost(i,1); % 那麼群體最佳cost就會等於個體位置最佳cost
        gbest_pos=pbest_pos(i,:); % 群體最佳位置會等於位置的(第i個粒子,所有column的數值)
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
        vel(i,:)=w*vel(i,:)+c1*r1.*(pbest_pos(i,:)-pos(i,:))+c2*r2.*(gbest_pos(1,:)-pos(i,:)); % 12/17 更改: 把gbest_pos(i,1)更改成現在的gbest_pos(1,3)，就讓整個程式運作正常了!
        
        % 防止速度越界
        % for p=1:d    % p=維度1~4
        %     if vel(i,p)<vmin(p) | vel(i,p)>vmax(p) % 中間的 "|" 代表或者的意思 (改過)
        % 
        %         vel(i,p)=selectrnd(vmax(p),vmin(p)); % 改過
        %         over_vel(k,i)=1;
        %     end
        % end
        for p=1:d

            if vel(i,p)>vmax(p)
                vel(i,p)=selectrnd(vmax(p),vmin(p));
            % elseif vel(i,:)<vmin(1,:)
            %     vel(i,:)=vmin(1,:);
            end
        end

        % 更新位置
        pos(i,:)=vel(i,:)+pos(i,:);

        % 防止位置越界
        % for p=1:d
        %     if pos(i,p)<lb(p) | pos(i,p)>ub(p) % 改過
        % 
        %         pos(i,p)=selectrnd(ub(p),lb(p)); % 改過
        %         over_pos(k,i)=1;
        %     end
        % end
        for p=1:d
            if pos(i,p)>ub(p) | pos(i,p)<lb(p)
                pos(i,p)=selectrnd(ub(p),lb(p));
                % pos(i,:)=lb+rand(N,d).*(ub-lb); 錯誤寫法，會變成50*3的資料維度
                % 我的想法:我要更新的應該是單一粒子位置之每個[a1,a2,a3]數值
            % elseif pos(i,p)<lb(p)
            %     pos(i,p)=selectrnd(lb(p))
                % pos(i,:)=lb+rand(N,d).*(ub-lb); 錯誤寫法，會變成50*3的資料維度
            end
        end
            
        pred=searchFcn(pos(i,:),t);
        cost=cost_func_2(pred,y);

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

        % 紀錄gbest_cost

        %if gbest_cost
        %gbest_cost=gbest_cost_history;
        
    end

%% 紀錄每一輪的gbest_cost
    gbest_cost_history(k,1)=gbest_cost;

    disp(['疊代: ',num2str(k),' ,最佳cost: ',num2str(gbest_cost)]);
    disp(['群體最佳位置: ',num2str(gbest_pos)])
    w=w*wd;

%     % 如果經過疊代更新後的cost之相對誤差在此值內，則判定收斂，並結束pso計算
%     if gbest_cost<tolerance
%         disp('此計算已收斂')
%         break
%     end
% 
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


% 12/17第一次修改測試
% 我在進行測試的時候，Command Window標出來的錯誤是:
% Index in position 1 exceeds array bounds. Index must not exceed 1.

%Error in pso_test_1216 (line 71)
%vel(i,:)=w*vel(i,:)+c1*r1.*(pbest_pos(i,:)-pos(i,:))+c2*r2.*(gbest_pos(i,1)-pos(i,:));
                                                            % ^^^^^^^^^^^^^^
% 這表示我在試圖存取矩陣中，第一個維度裡不存在的索引
