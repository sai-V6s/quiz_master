class QuizzesController < ApplicationController
#↓DBから用語を抽出し、配列化したうえで、他の3つのレコードが格納された配列と結合させシャッフルしている
    def index
        @term = Term.order("RAND()").first#ランダムでtermテーブルから1件レコードを抽出
        choices = Term.where.not(id: @term.id).to_a.sample(3)#上記の抽出したレコードIDを持たないレコードを3件配列化して抽出
        @choices = ([@term] + choices).shuffle#1件のレコードを配列化して3件と結合させシャッフルする
        session[:correct_id] = @term.id # 出題時に正解IDをセッションに保存しておく
    end

#正誤判定を行うアクション
    def answer
        Rails.logger.debug(params[:answer_id])
        params[:answer_id].to_i == session[:correct_id] # セッションに保存していた正解と回答のIDを比較
    end

end