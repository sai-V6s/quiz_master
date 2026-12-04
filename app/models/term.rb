class Term < ApplicationRecord
    has_many :tag_terms
    has_many :tags, through: :tag_terms
end
