# Command-line demo for ARA 4022 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4022"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4022.summary(lang)
puts Ara4022.privacy_note(lang)
puts
puts "== Ideas =="
Ara4022::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4022.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4022.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4022.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4022::Task.new("venue", true), Ara4022::Task.new("cake")]
guests = [Ara4022::Guest.new("Ana", 1, true), Ara4022::Guest.new("Bob", 1)]
moments = [Ara4022::Moment.new("19:00", "arrival"), Ara4022::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4022.tasks_done(tasks)}/#{tasks.size} (#{Ara4022.progress(Ara4022.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4022.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4022.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4022.budget_share(195.5, guests.size)}"
puts Ara4022.retrospective(moments, lang)
puts Ara4022.welcome("Allyson", lang)
