# Command-line demo for ARA 5441 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5441"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5441.summary(lang)
puts Ara5441.privacy_note(lang)
puts
puts "== Ideas =="
Ara5441::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5441.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5441.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5441.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5441::Task.new("venue", true), Ara5441::Task.new("cake")]
guests = [Ara5441::Guest.new("Ana", 1, true), Ara5441::Guest.new("Bob", 1)]
moments = [Ara5441::Moment.new("19:00", "arrival"), Ara5441::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5441.tasks_done(tasks)}/#{tasks.size} (#{Ara5441.progress(Ara5441.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5441.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5441.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5441.budget_share(195.5, guests.size)}"
puts Ara5441.retrospective(moments, lang)
puts Ara5441.welcome("Allyson", lang)
