puts "Loading seeds..."

Dir[Rails.root.join("db/seeds/*.seeds.rb")].sort.each do |seed_file|
  puts "Running #{File.basename(seed_file)}"
  load seed_file
end

puts "Done seeding!"
