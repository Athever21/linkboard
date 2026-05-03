class Collection < ApplicationRecord
  belongs_to :user

  has_many :bookmarks, dependent: :nullify

  validates :name, presence: true
  validates :name, uniqueness: { scope: :user_id, message: "already exists" }

  scope :alphabetical, -> { order(name: :asc) }
end
