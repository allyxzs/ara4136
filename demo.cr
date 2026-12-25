# Command-line demo for ARA 4136 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4136"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4136.summary(lang)
puts Ara4136.privacy_note(lang)
puts
puts "== Ideas =="
Ara4136::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4136.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4136.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4136.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4136::Task.new("venue", true), Ara4136::Task.new("cake")]
guests = [Ara4136::Guest.new("Ana", 1, true), Ara4136::Guest.new("Bob", 1)]
moments = [Ara4136::Moment.new("19:00", "arrival"), Ara4136::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4136.tasks_done(tasks)}/#{tasks.size} (#{Ara4136.progress(Ara4136.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4136.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4136.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4136.budget_share(195.5, guests.size)}"
puts Ara4136.retrospective(moments, lang)
puts Ara4136.welcome("Allyson", lang)
