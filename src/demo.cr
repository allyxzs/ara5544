# Command-line demo for ARA 5544 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5544"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5544.summary(lang)
puts Ara5544.privacy_note(lang)
puts
puts "== Ideas =="
Ara5544::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5544.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5544.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5544.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5544::Task.new("venue", true), Ara5544::Task.new("cake")]
guests = [Ara5544::Guest.new("Ana", 1, true), Ara5544::Guest.new("Bob", 1)]
moments = [Ara5544::Moment.new("19:00", "arrival"), Ara5544::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5544.tasks_done(tasks)}/#{tasks.size} (#{Ara5544.progress(Ara5544.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5544.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5544.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5544.budget_share(195.5, guests.size)}"
puts Ara5544.retrospective(moments, lang)
puts Ara5544.welcome("Allyson", lang)
