puts '~> Create users and groups'

User.create!(email: "admin@example.com", role: :admin)
5.times do |n|
  User.create!(email: "creator#{n}@example.com", role: :creator)
  User.create!(email: "customer#{n}@example.com", role: :customer)
end

puts "~> Users seeded."
