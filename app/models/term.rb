class Term < ApplicationRecord
    has_many :curriculum_terms
    has_many :curriculums, through: :curriculum_terms
    has_many :tag_terms
    has_many :tags, through: :tag_terms
end
