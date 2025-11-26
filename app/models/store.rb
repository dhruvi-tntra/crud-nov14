class Store < ApplicationRecord
  validates :name, :description, presence: true
end
