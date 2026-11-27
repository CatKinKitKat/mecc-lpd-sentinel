#!/usr/bin/env ruby
# SQLite fallback when the sqlite3 CLI is not installed.
require "sqlite3"
require "fileutils"

root = File.expand_path("..", __dir__)
db_path = File.join(root, "data", "sentinel.sqlite3")
schema_path = File.join(root, "db", "schema.sql")
action = ARGV[0] || "init"

FileUtils.mkdir_p(File.dirname(db_path))
File.delete(db_path) if action == "reset" && File.exist?(db_path)

db = SQLite3::Database.new(db_path)
db.execute_batch(File.read(schema_path))
puts "DB ready: #{db_path}"
