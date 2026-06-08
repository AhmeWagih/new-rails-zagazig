# Clear existing data to prevent duplicates on multiple runs
puts "Clearing existing data..."
PostEditor.destroy_all
Post.destroy_all
Editor.destroy_all
User.destroy_all

puts "Creating Users..."
ahmed = User.create!(name: "Ahmed Wagih", email: "ahmed@example.com")
bob = User.create!(name: "Bob Smith", email: "bob@example.com")
clara = User.create!(name: "Clara Davis", email: "clara@example.com")

puts "Creating Programming Posts..."
post1 = Post.create!(title: "Getting Started with Ruby", body: "Ruby is a dynamic, open-source programming language with a focus on simplicity and productivity.", creator: ahmed)
post2 = Post.create!(title: "Demystifying Object-Oriented Design", body: "Principles like SOLID and design patterns make object-oriented programming scalable.", creator: ahmed)
post3 = Post.create!(title: "Concurrency in Modern Languages", body: "An overview of threads, fibers, and async/await across Ruby, Go, and JavaScript.", creator: ahmed)
post4 = Post.create!(title: "Introduction to Data Structures", body: "Graphs, trees, stacks, and queues are fundamental to efficient programming.", creator: ahmed)

puts "Creating Editors..."
david = Editor.create!(name: "David Miller", email: "david@example.com")
emma = Editor.create!(name: "Emma Wilson", email: "emma@example.com")
frank = Editor.create!(name: "Frank Thomas", email: "frank@example.com")

puts "Assigning Editors to Posts (Many-to-Many)..."
# post1 edited by david and emma
PostEditor.create!(post: post1, editor: david)
PostEditor.create!(post: post1, editor: emma)

# post2 edited by emma and frank
PostEditor.create!(post: post2, editor: emma)
PostEditor.create!(post: post2, editor: frank)

# post3 edited by david
PostEditor.create!(post: post3, editor: david)

# post4 edited by frank
PostEditor.create!(post: post4, editor: frank)

puts "Seeding completed successfully! Created:"
puts " - #{User.count} Users"
puts " - #{Post.count} Posts"
puts " - #{Editor.count} Editors"
puts " - #{PostEditor.count} Post-Editor relationships"
