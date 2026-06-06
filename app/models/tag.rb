class Tag < ApplicationRecord
    validates :name, presence: true
    has_many :tweet_tag_relations, dependent: :destroy
    has_many :tweets, through: :tweet_tag_relations, dependent: :destroy
    has_many :register_tags, dependent: :destroy
    has_many :registers, through: :register_tags
end
