function [getvalue] = selectrnd(ub,lb)

a=inf;

for h=1:length(ub)
    if ub(h)==a | lb(h)==a
        getvalue(h,1)=rand(1,1);
    else
        getvalue(h,1)=lb(h)+rand(1).*(ub(h)-lb(h));
    end
    
end