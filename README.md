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
