class Term < ApplicationRecord
    has_many :curriculum_terms
    has_many :curriculums, through: :curriculum_terms
end
