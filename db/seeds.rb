require "io/console"

puts "Seeding Family Budget Planner data..."

# Interactive or default user setup
if $stdin.tty?
  puts "\n=============================================="
  puts "User / Family Account Settings     "
  puts "=============================================="
  print "Full Name [Firman Family]: "
  input_name = $stdin.gets.to_s.chomp.strip
  user_name  = input_name.presence || "Firman Family"

  print "Email [family@budget.test]: "
  input_email = $stdin.gets.to_s.chomp.strip
  user_email  = input_email.presence || "family@budget.test"

  print "Password (not shown) [Password@123]: "
  input_password = $stdin.noecho(&:gets).to_s.chomp.strip
  puts "" # newline after hidden input
  user_password  = input_password.presence || "Password@123"
  puts "----------------------------------------------\n"
else
  user_name     = "Firman Family"
  user_email    = "family@budget.test"
  user_password = "Password@123"
end

# Create or Update User
default_user          = User.find_or_initialize_by(email: user_email)
default_user.name     = user_name
default_user.password = user_password
default_user.save!
