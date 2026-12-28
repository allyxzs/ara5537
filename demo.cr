# Command-line demo for ARA 5537 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5537"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5537.summary(lang)
puts Ara5537.privacy_note(lang)
puts
puts "== Ideas =="
Ara5537::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5537.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5537.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5537.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5537::Task.new("venue", true), Ara5537::Task.new("cake")]
guests = [Ara5537::Guest.new("Ana", 1, true), Ara5537::Guest.new("Bob", 1)]
moments = [Ara5537::Moment.new("19:00", "arrival"), Ara5537::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5537.tasks_done(tasks)}/#{tasks.size} (#{Ara5537.progress(Ara5537.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5537.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5537.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5537.budget_share(195.5, guests.size)}"
puts Ara5537.retrospective(moments, lang)
puts Ara5537.welcome("Allyson", lang)
