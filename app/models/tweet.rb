class Tweet < ApplicationRecord
    has_one_attached :picture

    has_many :tweet_tag_relations, dependent: :destroy
    has_many :tags, through: :tweet_tag_relations, dependent: :destroy
    has_many :comments, dependent: :destroy
    has_many :register_tags, dependent: :destroy
    has_many :tags, through: :register_tags
end
