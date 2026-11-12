# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
#↓curriculumsテーブルの読み込み
# require 'csv'

# CSV.foreach(Rails.root.join('db', 'curriculums.csv'), headers: true) do |row|
# Curriculum.create!(
# curriculum_name: row['curriculum_name'],
# task_name: row['task_name'],
# course: row['course']
# )
# end
#↓termsテーブルの読み込み
# require 'csv'

# CSV.foreach(Rails.root.join('db', 'terms.csv'), headers: true) do |row|
# Term.create!(
# term: row['term'],
# description: row['description'],
# )
# end
#↓tagテーブルの読み込み
# require 'csv'

# CSV.foreach(Rails.root.join('db', 'tags.csv'), headers: true) do |row|
# Tag.create!(
# name: row['name'],
# )
# end
#↓curriculuとtermの中間テーブルの読み込み
# require 'csv'

# CSV.foreach(Rails.root.join('db', 'curriculmterms.csv'), headers: true) do |row|
# CurriculumTerm.create!(
# term_id: row['term_id'],
# curriculum_id: row['curriculum_id']
# )
# end
#↓tagとtermの中間テーブルの読み込み
# require 'csv'

# CSV.foreach(Rails.root.join('db', 'tagterm.csv'), headers: true) do |row|
# TagTerm.create!(
# term_id: row['term_id'],
# tag_id: row['tag_id']
# )
# end
