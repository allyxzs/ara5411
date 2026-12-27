# Command-line demo for ARA 5411 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5411"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5411.summary(lang)
puts Ara5411.privacy_note(lang)
puts
puts "== Ideas =="
Ara5411::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5411.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5411.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5411.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5411::Task.new("venue", true), Ara5411::Task.new("cake")]
guests = [Ara5411::Guest.new("Ana", 1, true), Ara5411::Guest.new("Bob", 1)]
moments = [Ara5411::Moment.new("19:00", "arrival"), Ara5411::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5411.tasks_done(tasks)}/#{tasks.size} (#{Ara5411.progress(Ara5411.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5411.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5411.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5411.budget_share(195.5, guests.size)}"
puts Ara5411.retrospective(moments, lang)
puts Ara5411.welcome("Allyson", lang)
