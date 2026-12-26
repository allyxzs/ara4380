# Command-line demo for ARA 4380 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4380"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4380.summary(lang)
puts Ara4380.privacy_note(lang)
puts
puts "== Ideas =="
Ara4380::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4380.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4380.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4380.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4380::Task.new("venue", true), Ara4380::Task.new("cake")]
guests = [Ara4380::Guest.new("Ana", 1, true), Ara4380::Guest.new("Bob", 1)]
moments = [Ara4380::Moment.new("19:00", "arrival"), Ara4380::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4380.tasks_done(tasks)}/#{tasks.size} (#{Ara4380.progress(Ara4380.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4380.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4380.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4380.budget_share(195.5, guests.size)}"
puts Ara4380.retrospective(moments, lang)
puts Ara4380.welcome("Allyson", lang)
