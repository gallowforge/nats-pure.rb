# Prints the counts and the failed examples of an RSpec JSON report.
require "json"

ARGV.each do |path|
  unless File.size?(path)
    puts "#{path}: no report"
    next
  end
  report = JSON.parse(File.read(path))
  s = report["summary"]
  puts "#{File.basename(path)}: examples #{s["example_count"]}, failures #{s["failure_count"]}, pending #{s["pending_count"]}, outside examples #{s["errors_outside_of_examples_count"]}"
  failed = report["examples"].select { |e| e["status"] == "failed" }
  failed.group_by { |e| e["file_path"] }.each do |file, list|
    puts "  #{file}: #{list.size} failed"
    list.each do |e|
      ex = e["exception"] || {}
      puts "    #{e["file_path"]}:#{e["line_number"]} #{e["full_description"]}"
      puts "      #{ex["class"]}: #{ex["message"].to_s.lines.first.to_s.strip[0, 300]}"
    end
  end
end
