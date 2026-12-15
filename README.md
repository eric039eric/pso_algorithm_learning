# pso_algorithm_learning
把自己寫過的MATLAB PSO演算法程式都放在這個倉儲裡面，方便未來我進行版本管理。

## 12/12截止 | 我所做的東西有哪些
我今天跟昨天先把pso的演算法先用自己的方式先寫了兩份出來，兩個題目都是依照教授提供的教材"introduction to PSO.pptx"投影片後面兩個題目【example1、example2】試著先寫出來，把 y = a1.*exp(a2*t)+b 以及擬合模型相比起來的圖表用MATLAB程式先畫出來，呈現圖表做比較。

### 圖表:
<img width="991" height="624" alt="image" src="https://github.com/user-attachments/assets/6be75388-3e77-428a-84ac-e8ffd3955535" />

## 12/13 | 優化初始化演算法的部分
今天我新增初始化的部分，使用for、if-else迴圈邏輯去寫出速度位置邊界的條件設定(有參考教授的pso影片內容，再參照我自己原本設定的ub、lb邊界條件去設定)。

## 初始化
初始化的地方我也先寫出了架構:
(1)設定初始化位置
(2)設定初始化速度
(3)估算cost

再來是寫出:
(1)更新個體最佳解
(2)更新群體最佳解

以上初始化的部分使用for、if條件判斷式，就可以完成初始化設定。


## 12/14 | 更新粒子的速度、位置向量
今天我嘗試寫更新粒子速度與位置的程式邏輯，但目前我認為我寫的程式碼看起來怪怪的:

```MATLAB=94
%% 更新速度、位置向量

for i=1:N
    v1=w*particle(i).vel+c1*r1.*(empty_particle.best.pos(i)-particle(i).pos)+c2*r2.*(g_best(i)-empty_particle.pos);
    
    
    x1=particle(i).pos+v(i);

end

v1
x1
```
這裡我寫的程式碼內容輸出的結果跟我自己預期的不同，workspace裡面也沒有顯示計算出來的 v1、x1 出來，所以我認為我在撰寫更新速度位置的程式還需要再改進。

### 輸出的圖案
workspace:
<img width="375" height="714" alt="image" src="https://github.com/user-attachments/assets/c7ec36e2-a36f-47fa-bf19-2c3b90fffbc7" />

變數的部分:
<img width="380" height="294" alt="image" src="https://github.com/user-attachments/assets/bf78f0b7-9413-4272-a747-573741832ef7" />
<img width="381" height="211" alt="image" src="https://github.com/user-attachments/assets/7c3b6ef6-6a5f-4319-9597-712ad2030c0a" />
50x1的矩陣:
<img width="379" height="468" alt="image" src="https://github.com/user-attachments/assets/84c28f19-bd8d-4c59-8912-9ab4f4fbb243" />

總之，跟我結果的預期完全不一樣，這代表我必須要再把前面初始化的程式以及後續的更新部分要再更改。

## 12/15 | 調整粒子更新與成本函式

- 今天我把三參數 PSO 練習裡的速度、位置更新改成用矩陣一次處理 50 顆粒子，並嘗試在更新後套用速度和位置的上下限。
- 我整理了兩版成本函式，用參考曲線和預測曲線的均方誤差（MSE）來計算成本：[cost_func_1215.m](pso/1215/cost_func_1215.m)、[cost_func_1215_2(2).m](pso/1215/cost_func_1215_2%282%29.m)。
- 目前主程式還沒跟 `objFunc` 接好，更新位置後也還沒重新評分、更新個體最佳解（pbest）和群體最佳解（gbest），所以整套 PSO 還沒跑通。
