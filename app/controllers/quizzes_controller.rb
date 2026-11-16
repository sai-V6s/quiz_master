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
    unless session[:answered] == true#回答済みフラグがon(true)でないならば↓を実行
        session[:results] ||= [] #回答結果を格納する配列が未作成の場合のみ、空配列で初期化する
        @correct = params[:answer_id].to_i == session[:correct_id] # セッションに保存していた正解と回答のIDを比較
        @term = Term.find(session[:correct_id])#問題文も表示させなおす必要があるため、セッションのidからレコードを特定している
        @choices = session[:choices_ids].map {|choice| Term.find(choice)}#セッションに保存されたIDからmapメソッドでDBを探索して問題順通りにそれぞれのTermを取得しています。
        @question_number = session[:question_number]

        #結果画面に正解不正解、選択肢、解答を表示させるために各情報を配列に詰めている
        session[:results]<<{
            correct_id:session[:correct_id], #正解となる選択肢のID
            answer_id:params[:answer_id].to_i, #ユーザーが選んだ回答のID
            correct:@correct, #正解/不正解の結果
            choices_ids:session[:choices_ids]
        }

        session[:answered] = true#回答済みフラグをonにする
        render :index
    else#もし回答済みフラグがonなのにリクエストがあった場合現在表示している画面をそのまま再表示させる処理分岐
        result = session[:results][session[:question_number] - 1]#resultに現在の問題情報(正解不正解、選択肢、解答)を格納している
        @correct = result["correct"]#↑でresultに保存したcorrectの情報を@correctに格納している
        @term = Term.find(result["correct_id"])#↑でresultに保存してあるcorrect_idを用いてdbを探索して用語を抽出している
        @choices = result["choices_ids"].map{|choice| Term.find(choice)}#↑でresultに保存している4つの選択肢のidを用いてdbを探索、抽出して配列として再構築している
        @question_number = session[:question_number]#セッションの設問番号を格納している。

        render :index
    end
    end

#次の問題に進むアクション
    def next
        session[:answered] = false#次の問題に進むため、回答済みフラグをoffにする
        session[:question_number] += 1 #セッションに保存されている問題番号をインクリメント
        @question_number = session[:question_number] #インクリメントした値をインスタンス変数に格納
        
        redirect_to quizzes_path#次の出題ページに遷移する
    end

#結果画面に進むためのアクション
    def result
        @choices_term = []
        @results = session[:results] #answerアクションで生成したセッションを変数に格納
        @correct_count = @results.count{|result|result["correct"] == true}#正答数をカウントする変数にcorrectのtrueの数の値を格納
        @results.each do |result|#各設問を抽出、設問のchoice_id部分だけを抽出、idを使用してDBを探索して結果を配列に格納
            choices = result["choices_ids"].map do |choice_id|
                Term.find(choice_id)
            end
        @choices_term << choices#各設問のidの探索結果を配列に格納
        end
    end

#プレビュー用アクション
def result_preview
    # プレビュー用にDBから用語を4件取得
    term_ids = Term.order(:id).limit(4).pluck(:id)

    # 用語が4件未満の場合は確認できないため、エラーにする
    raise "プレビューにはTermが4件以上必要です" if term_ids.length < 4

    # 表示確認用の仮データを10問分作成
    @results = 10.times.map do |index|
        choices_ids = term_ids.rotate(index % term_ids.length)

        {
            "choices_ids" => choices_ids,
            "correct" => index.even?,
            "correct_id" => choices_ids[index % choices_ids.length]
        }
    end

    # 正答数を集計
    @correct_count = @results.count { |result| result["correct"] == true }

    # choices_idsに対応するTermを取得
    terms_by_id = Term.includes(:curriculums, :tags)
                      .where(id: @results.flat_map { |result| result["choices_ids"] })
                      .index_by(&:id)

    # 結果画面で使用する配列を作成
    @choices_term = @results.map do |result|
        result["choices_ids"].map { |id| terms_by_id.fetch(id) }
    end

    # 既存のresult.html.erbを表示
    render :result
end

end