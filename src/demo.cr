# Command-line demo for ARA 5304 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5304"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5304.summary(lang)
puts Ara5304.privacy_note(lang)
puts
puts "== Ideas =="
Ara5304::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5304.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5304.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5304.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5304::Task.new("venue", true), Ara5304::Task.new("cake")]
guests = [Ara5304::Guest.new("Ana", 1, true), Ara5304::Guest.new("Bob", 1)]
moments = [Ara5304::Moment.new("19:00", "arrival"), Ara5304::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5304.tasks_done(tasks)}/#{tasks.size} (#{Ara5304.progress(Ara5304.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5304.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5304.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5304.budget_share(195.5, guests.size)}"
puts Ara5304.retrospective(moments, lang)
puts Ara5304.welcome("Allyson", lang)
