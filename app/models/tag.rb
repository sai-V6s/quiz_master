class Tag < ApplicationRecord
    has_many :tag_terms
    has_many :terms, through: :tag_terms
end
