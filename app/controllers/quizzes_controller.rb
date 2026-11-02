class QuizzesController < ApplicationController
#問題を表示するアクション
    def index
        session[:question_number] ||= 1 #初回のみ問題番号を1で初期化。||=は左辺がnullの場合のみを表す
        @question_number = session[:question_number] #問題番号をインスタンス変数に格納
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
        session[:results] ||= [] #回答結果を格納する配列が未作成の場合のみ、空配列で初期化する
        @correct = params[:answer_id].to_i == session[:correct_id] # セッションに保存していた正解と回答のIDを比較
        @term = Term.find(session[:correct_id])#問題文も表示させなおす必要があるため、セッションのidからレコードを特定している
        @choices = session[:choices_ids].map {|choice| Term.find(choice)}#セッションに保存されたIDからmapメソッドでDBを探索して問題を順番通りに復元している
        @question_number = session[:question_number]


        session[:results]<<{
            correct_id:session[:correct_id], #正解となる選択肢のID
            answer_id:params[:answer_id].to_i, #ユーザーが選んだ回答のID
            correct:@correct #正解/不正解の結果
        }

        Rails.logger.debug(session[:results].inspect)
        render :index
    end

#次の問題に進むアクション
    def next
        session[:question_number] += 1 #セッションに保存されている問題番号をインクリメント
        @question_number = session[:question_number] #インクリメントした値をインスタンス変数に格納
        
        redirect_to quizzes_path#次の出題ページに遷移する
    end

#結果画面に進むためのアクション
    def result
    end

end