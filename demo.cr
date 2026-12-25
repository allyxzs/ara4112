# Command-line demo for ARA 4112 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4112"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4112.summary(lang)
puts Ara4112.privacy_note(lang)
puts
puts "== Ideas =="
Ara4112::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4112.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4112.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4112.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4112::Task.new("venue", true), Ara4112::Task.new("cake")]
guests = [Ara4112::Guest.new("Ana", 1, true), Ara4112::Guest.new("Bob", 1)]
moments = [Ara4112::Moment.new("19:00", "arrival"), Ara4112::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4112.tasks_done(tasks)}/#{tasks.size} (#{Ara4112.progress(Ara4112.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4112.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4112.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4112.budget_share(195.5, guests.size)}"
puts Ara4112.retrospective(moments, lang)
puts Ara4112.welcome("Allyson", lang)
