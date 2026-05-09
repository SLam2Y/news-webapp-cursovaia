class HomeController < ApplicationController
  def index
    @question_count = Question.count
    @questions = Question.all
  end
end
