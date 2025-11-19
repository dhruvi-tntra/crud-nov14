class Post < ApplicationRecord
  validates :name, presence: true
  validates :details, presence: true
end
