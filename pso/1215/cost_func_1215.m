% 12/14 cost_func.m 撰寫

function cost=cost_func_1215(y, y_head,~)


cost=mean((y-y_head).^2); % 計算MSE

end

%% 我的註解

%有參考網路上的寫法是怎麼寫的，我在'pso_1_example_1213'裡面已經有設定好 y、
%y_head兩個參數，所以在這個副函式裡面直接寫出cost=mean((y-y_head).^2)來計算MSE

%% 參考資料

% function cost = MyCost(x, A, y_target)
% 計算預測誤差的均方根 (RMSE)
% y_pred = A * x(:); % 確保 x 為行向量
% cost = sqrt(mean((y_pred - y_target).^2));
% end