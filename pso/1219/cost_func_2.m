function [cost]=cost_func_2(pred,y)

cost=mean((y-pred).^2);


end