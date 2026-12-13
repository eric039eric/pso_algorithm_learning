% 12/13 cost_func.m 撰寫

function [cost_func] = cost_func(y,y_head)

cost_func=mean((y-y_head).^2);

end

% 個人覺得目前寫出來的副函式cost_func應該寫的還不好，我覺得我在函式設定上可能要
% 稍微更改一下(cost_func(y,y_head)這部分)，之後應該會再更改