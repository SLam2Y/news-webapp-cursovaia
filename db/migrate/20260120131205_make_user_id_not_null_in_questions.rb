class MakeUserIdNotNullInQuestions < ActiveRecord::Migration[8.1]
  def change
    change_column_null :questions, :user_id, false
  end
end
