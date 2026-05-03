class Bookmark < ApplicationRecord
  belongs_to :user
  belongs_to :collection, optional: true

  has_many :taggings, dependent: :destroy
  has_many :tags, through: :taggings

  enum :status, { pending: 0, done: 1 }, default: :pending

  validates :url, presence: true
  validates :url, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]), message: "must be a valid URL" }

  scope :recent, -> { order(created_at: :desc) }
  scope :uncollected, -> { where(collection_id: nil) }
  scope :tagged_with, ->(tag_name) {
    joins(:tags).where(tags: { name: tag_name.downcase })
  }

  def tag_list
    tags.map(&:name).join(", ")
  end

  def tag_list=(tag_string)
    # split "ruby, rails, docker" into ["ruby", "rails", "docker"]
    tag_names = tag_string.to_s.split(",").map(&:strip).map(&:downcase).reject(&:empty?)

    # find or create each tag
    new_tags = tag_names.map do |name|
      Tag.find_or_create_by(name: name)
    end

    # replace all tags on this bookmark
    self.tags = new_tags
  end
end
