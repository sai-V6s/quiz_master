class QuizzesController < ApplicationController

    def index
        session[:asked_ids] ||= [] # 初回は空配列で初期化する
        @term = Term.where.not(id: session[:asked_ids]).order("RAND()").first#ランダムでtermテーブルから1件レコードを抽出(セッションに保存されたIDのものは避ける)
        choices = Term.where.not(id: @term.id).to_a.sample(3)#上記の抽出したレコードIDを持たないレコードを3件配列化して抽出
        @choices = ([@term] + choices).shuffle#1件のレコードを配列化して3件と結合させシャッフルする
        
        session[:correct_id] = @term.id # 出題時に正解IDをセッションに保存しておく
        session[:asked_ids] << @term.id # 出題した用語のIDを履歴に追加
    end

# 正誤判定を行うアクション
    def answer
        Rails.logger.debug(params[:answer_id])
        @correct = params[:answer_id].to_i == session[:correct_id] # セッションに保存していた正解と回答のIDを比較
    end

end