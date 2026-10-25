class CurriculumTerm < ApplicationRecord
  belongs_to :term
  belongs_to :curriculum
end
