# MySQL development data -> PostgreSQL development data
# Reads from MySQL and writes to PostgreSQL.
# Aborts if the PostgreSQL destination tables are not empty.

require "mysql2"

mysql = Mysql2::Client.new(
  host: "db",
  username: "root",
  password: ENV.fetch("MYSQL_ROOT_PASSWORD"),
  database: "myapp_development",
  symbolize_keys: true
)

begin
  tables = {
    terms: Term,
    tags: Tag,
    tag_terms: TagTerm
  }

  tables.each do |table_name, model|
    destination_count = model.count
    unless destination_count.zero?
      raise "#{table_name} is not empty (#{destination_count} rows); stopping."
    end
  end

  terms = mysql.query("SELECT * FROM terms").to_a
  tags = mysql.query("SELECT * FROM tags").to_a
  tag_terms = mysql.query("SELECT * FROM tag_terms").to_a

  puts "Source counts: terms=#{terms.size}, tags=#{tags.size}, tag_terms=#{tag_terms.size}"

  ActiveRecord::Base.transaction do
    Term.insert_all!(terms) unless terms.empty?
    Tag.insert_all!(tags) unless tags.empty?
    TagTerm.insert_all!(tag_terms) unless tag_terms.empty?

    connection = ActiveRecord::Base.connection

    %w[terms tags tag_terms].each do |table_name|
      connection.execute(<<~SQL)
        SELECT setval(
          pg_get_serial_sequence('#{table_name}', 'id'),
          COALESCE((SELECT MAX(id) FROM #{table_name}), 1),
          EXISTS (SELECT 1 FROM #{table_name})
        )
      SQL
    end
  end

  puts "Destination counts: terms=#{Term.count}, tags=#{Tag.count}, tag_terms=#{TagTerm.count}"
ensure
  mysql.close
end
