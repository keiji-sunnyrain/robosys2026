# robosys2026
ロボットシステム学2026の課題1提出用のリポジトリ

# bigprintコマンド
![test](https://github.com/keiji-sunnyrain/robosys2026/actions/workflows/test.yml/badge.svg)

標準入出力での入力やコマンドの後に続く文字列をアスキーアートのように特定の記号の並びで表現した物として出力できます。

# コマンドの使い方:
```./bigprint text```<br>
```./bigprint -c '使いたい記号' text```<br>
のようにターミナル上で利用する<br>
-c '使いたい記号' は省略可能(省略した場合は#で表示される)<br>
注意点
表示に対応している表示テキストはアルファベット"a~z", 数字"0~9", 一部の記号".,!?()+-"などのみです。<br>
'使いたい記号'の中身は文字や記号を1文字('a'や'あ')だけにし、''で囲んで入力してください。(半角,全角文字共に使用可能)

# 実行例:
- 単一のコマンドのみで実行<br>
実行例1: ```./bigprint 32 abc```<br>
```
 #####   #####                  #              
#     # #     #          #####  # ####    ####          
      #       #               # ##    #  #    #
  ####       #           ###### #     #  #     
      #    ##           #     # ##    #  #    #
#     #   #              ###### # ####    #### 
 #####  #######                                
```
実行例2: ```./bigprint -c 'A' look at```<br>
```
  AA                    A                         A    
   A     AAAAA   AAAAA  A   A            AAAAA   AAAAA 
   A    A     A A     A A  A                  A   A    
   A    A     A A     A AAA              AAAAAA   A    
   A    A     A A     A A  A            A     A   A    
    AA   AAAAA   AAAAA  A   A            AAAAAA    AAA 
                                                       
```
- パイプを使いファイル内の文字列を入力する(```test_werd```の中身は```AbC!```)                                          
実行例3: ```cat test_werd | ./bigprint -c 'H'```<br>
```
  HHH   H         HHHH     H  
 H   H  H HHHH   H    H    H  
H     H HH    H H          H  
HHHHHHH H     H H          H  
H     H HH    H H          H  
H     H H HHHH   H    H       
H     H           HHHH     H  
```
実行例4: ```cat test_werd | ./bigprint -c '難'```<br>
```
    難難難     難                 難難難難          難  
  難      難   難  難難難難     難        難        難  
難          難 難難        難 難                   難  
難難難難難難難  難          難 難                   難  
難          難 難難        難 難                   難  
難          難 難  難難難難     難        難           
難          難                    難難難難         難  
```
# 利用用途例:
・カウントダウンの表示<br>
・強調したい文字の表示<br>
・アスキーアートでの文書作成<br>

# セットアップ:
このコマンドの仕様にはbigprintとletter_data.pyのファイルをダウンロードし<br>
```chmod +x bigprint```<br>
などでパーミッションを付与してください。
また、実行する時は必ずbigprintだけでなくletter_data.pyもダウンロードし同じディレクトリ内に入れてください。

## 必要なソフトウェア
- Python
  - テスト済みバージョン: 3.10〜3.14

## テスト環境
- Ubuntu 24.04 LTS

## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- このパッケージの構成やコードの一部は下記のスライド（CC BY-SA 4.0 by Taro Suzuki）のものを、
  本人の許可を得て自身の著作としたものです。
    - https://github.com/tarolab-cit/lectures/tree/main/robosys2026
- © 2026 Keiji Fujie

