class TopController < ApplicationController
    def index
    end

    def start_quiz
        session[:question_number] = 1
        session[:asked_ids] = []
        #session:[correct_id] = 
        #session:[choices_ids] =
        redirect_to quizzes_path
    end
end