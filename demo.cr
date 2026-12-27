# Command-line demo for ARA 5248 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5248"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5248.summary(lang)
puts Ara5248.privacy_note(lang)
puts
puts "== Ideas =="
Ara5248::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5248.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5248.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5248.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5248::Task.new("venue", true), Ara5248::Task.new("cake")]
guests = [Ara5248::Guest.new("Ana", 1, true), Ara5248::Guest.new("Bob", 1)]
moments = [Ara5248::Moment.new("19:00", "arrival"), Ara5248::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5248.tasks_done(tasks)}/#{tasks.size} (#{Ara5248.progress(Ara5248.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5248.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5248.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5248.budget_share(195.5, guests.size)}"
puts Ara5248.retrospective(moments, lang)
puts Ara5248.welcome("Allyson", lang)
