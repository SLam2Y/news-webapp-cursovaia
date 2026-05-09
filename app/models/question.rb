class Question < ApplicationRecord
  
  
  belongs_to :user, required: true
end

