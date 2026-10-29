class QuizzesController < ApplicationController

    def index
        session[:asked_ids] ||= [] # 初回は空配列で初期化する
        @term = Term.where.not(id: session[:asked_ids]).order("RAND()").first#ランダムでtermテーブルから1件レコードを抽出(セッションに保存されたIDのものは避ける)
        choices = Term.where.not(id: @term.id).to_a.sample(3)#上記の抽出したレコードIDを持たないレコードを3件配列化して抽出
        @choices = ([@term] + choices).shuffle#1件のレコードを配列化して3件と結合させシャッフルする
        
        session[:choices_ids] = @choices.map { |choice| choice.id }#出題した正解を含む選択肢のIDをセッションに保持しておく
        session[:correct_id] = @term.id # 正誤判定の為に出題時に正解となる用語のIDをセッションに保存しておく
        session[:asked_ids] << @term.id # 同じ問題を出題させないよう、出題した1用語のIDを履歴に追加
    end

# 正誤判定を行うアクション
    def answer
        @correct = params[:answer_id].to_i == session[:correct_id] # セッションに保存していた正解と回答のIDを比較
        @term = Term.find(session[:correct_id])#問題文も表示させなおす必要があるため、セッションのidからレコードを特定している
        @choices = session[:choices_ids].map {|choice| Term.find(choice)}#セッションに保存されたIDからmapメソッドでDBを探索して問題を順番通りに復元している
        
        Rails.logger.debug(params[:answer_id])
        render :index
    end

end