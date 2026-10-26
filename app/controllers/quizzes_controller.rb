class QuizzesController < ApplicationController
    def index
        @term = Term.first
        choices = Term.where.not(id: @term.id).to_a.sample(3)
        @choices = ([@term] + choices).shuffle
    end
end