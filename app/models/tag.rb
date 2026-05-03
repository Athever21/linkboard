class Tag < ApplicationRecord
  validates :name, presence: true, uniqueness: { case_sensetive: false }

  before_save :downcase_name

  has_many :taggings, dependent: :destroy
  has_many :bookmarks, through: :taggings

  private 

  def downcase_name
    self.name = name.downcase.strip
  end
end
