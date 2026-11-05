class TopController < ApplicationController
    def index
    end

#出題前にセッションをクリアするアクション
    def start_quiz
        session[:question_number] = 1#問題番号の初期化
        session[:asked_ids] = []#出題された問題のIDを初期化
        session[:answered] = false#現在の問題に回答済みかどうかを管理するフラグをoffにする

        session.delete(:results)#すべての回答結果を初期化する
        session.delete(:correct_id)#出題された正解となるレコードのIDを初期化
        session.delete(:choices_ids)#出題時に提示されるすべての選択肢のIDを初期化

        if params[:mode] == "reverse"#用語→説明のモードの場合、設問の表示ページを切り替える
            redirect_to reverses_path
        else
            redirect_to quizzes_path
        end
    end
end