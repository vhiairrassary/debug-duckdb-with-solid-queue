class DebugJob < ApplicationJob
  def perform
    DuckDB::Database.open do |db|
      db.connect do |conn|
        p conn.query('SELECT 1').to_a
        p conn.query('SELECT 2').to_a

        conn.query("CREATE SECRET s3_secret (TYPE S3, KEY_ID 'abc', SECRET 'def')")
      end
    end
  end
end
