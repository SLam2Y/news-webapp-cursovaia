class AddFieldsToQuestions < ActiveRecord::Migration[8.1]
  def change
    add_column :questions, :difficulty, :integer
    add_column :questions, :score, :float
    add_column :questions, :active, :boolean
    add_column :questions, :code, :string
  end
end
