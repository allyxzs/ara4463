# Command-line demo for ARA 4463 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4463"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4463.summary(lang)
puts Ara4463.privacy_note(lang)
puts
puts "== Ideas =="
Ara4463::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4463.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4463.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4463.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4463::Task.new("venue", true), Ara4463::Task.new("cake")]
guests = [Ara4463::Guest.new("Ana", 1, true), Ara4463::Guest.new("Bob", 1)]
moments = [Ara4463::Moment.new("19:00", "arrival"), Ara4463::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4463.tasks_done(tasks)}/#{tasks.size} (#{Ara4463.progress(Ara4463.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4463.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4463.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4463.budget_share(195.5, guests.size)}"
puts Ara4463.retrospective(moments, lang)
puts Ara4463.welcome("Allyson", lang)
