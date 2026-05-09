class QuestionsController < ApplicationController
  before_action :authenticate_user! # Must be logged in!
  before_action :set_question, only: [:show, :edit, :update, :destroy]
  before_action :authorize_author, only: [:edit, :update, :destroy]

  # GET /questions
  def index
    @questions = Question.all
  end

  # GET /questions/1
  def show
  end

  # GET /questions/new
  def new
    @question = Question.new
  end

  # GET /questions/1/edit
  def edit
  end

  # POST /questions
  def create
    @question = current_user.questions.build(question_params)

    if @question.save
      redirect_to @question, notice: "Question was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /questions/1
  def update
    if @question.update(question_params)
      redirect_to @question, notice: "Question was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /questions/1
  def destroy
    @question.destroy!
    redirect_to questions_path, notice: "Question was successfully destroyed.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_question
      @question = Question.find(params.expect(:id))
    end

  def authorize_author
    # Redirect if the current_user is not the owner
    unless @question.user == current_user || current_user.admin?
      redirect_to questions_path, alert: "You are not authorized to edit this question."
    end
  end

    # Only allow a list of trusted parameters through.
    def question_params
      params.expect(question: [ :title, :body, :views_count ])
    end
end
