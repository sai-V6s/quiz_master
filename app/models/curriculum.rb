class Curriculum < ApplicationRecord
    has_many :curriculum_terms
    has_many :terms, through: :curriculum_terms
end
