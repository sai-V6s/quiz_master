# README
# Quiz_Master-技術用語4択クイズアプリ  


## アプリ概要  
技術用語とその説明文を、4択クイズ形式で気軽に復習できるアプリです。  

## アプリ作成の背景  
学習中にインプット中心の学習となってしまい、
隙間時間でも気軽にアウトプットできるようなアプリがあれば知識の定着に役立つと考えたため。  

## 想定しているユーザー  
自分と同じように初心者の方で学習中のアウトプットに困っている方。  
学習時間の確保が難しい日に、罪悪感を感じる方。  
(クイズに挑戦するだけで少しは勉強できた！と前向きに捉えられます!)

## 主な機能  
下記の2つのクイズモードから選択して遊ぶことができる。  
・用語から適切な説明文を選択するモード  
・説明文から用語を選択するモード  
・その場で正誤判定が行われる
・回答結果から使用されている技術や他の選択肢の解説が閲覧できる。  

## 使用技術  
・フレームワーク：Ruby on Rails(ver.8.1.4)  
・DB：MySQL  
・ライブラリ：Tailwind  

## 画面イメージ  
トップ画面  
![トップ画面sc](../quiz_master/app/assets/images/スクリーンショット_Top画面.png)  
回答画面  
![回答画面](../quiz_master/app/assets/images/スクリーンショット_回答画面.png)  
結果画面  
![結果画面](../quiz_master/app/assets/images/スクリーンショット_結果画面.png)  

## ER図

```mermaid
erDiagram

    TERMS ||--o{ TAG_TERMS : ""
    TAGS ||--o{ TAG_TERMS : ""

    TERMS {
        bigint id PK
        string term
        text description
    }

    TAGS {
        bigint id PK
        string name
    }

    TAG_TERMS {
        bigint id PK
        bigint term_id FK
        bigint tag_id FK
    }
```

## 今後追加予定の機能
・ログイン機能  
・ログインによるマイページから過去の回答状況を閲覧できるようにする。  
・レスポンシブデザイン