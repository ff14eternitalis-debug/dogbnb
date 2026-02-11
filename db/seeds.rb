require 'faker'

# Clean database
puts "Cleaning database..."
Stroll.destroy_all
Dog.destroy_all
Dogsitter.destroy_all
City.destroy_all

# Cities
puts "Creating cities..."
5.times do
  City.create!(city_name: Faker::Address.city)
end
puts "#{City.count} cities created"

# Dogsitters
puts "Creating dogsitters..."
10.times do
  Dogsitter.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    city: City.all.sample
  )
end
puts "#{Dogsitter.count} dogsitters created"

# Dogs
puts "Creating dogs..."
10.times do
  Dog.create!(
    name: Faker::Creature::Dog.name,
    breed: Faker::Creature::Dog.breed,
    city: City.all.sample
  )
end
puts "#{Dog.count} dogs created"

# Strolls
puts "Creating strolls..."
15.times do
  Stroll.create!(
    date: Faker::Date.between(from: 1.month.ago, to: 1.month.from_now),
    dogsitter: Dogsitter.all.sample,
    dog: Dog.all.sample
  )
end
puts "#{Stroll.count} strolls created"

puts "Seed done!"
