require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "should save user with valid attributes" do
    user = User.new(
      name:                  "Firman D",
      email:                 "firman-test@example.com",
      password:              "Password123!",
      password_confirmation: "Password123!"
    )

    assert user.save
  end

  test "should accept valid email" do
    user = User.new(
      name:                  "Firman D",
      email:                 "firman.test@example.com",
      password:              "Password123!",
      password_confirmation: "Password123!"
    )

    assert user.valid?
    assert_empty user.errors[:email]
  end

  test "should reject invalid email" do
    invalid_emails = [
      "invalid",
      "firman@",
      "@example.com",
      "firman example.com"
    ]

    invalid_emails.each do |email|
      user = User.new(
        name:  "Firman D",
        email: email,
      )

      assert_not user.valid?
      assert_includes user.errors[:email], "is invalid"
    end
  end

  test "should reject mismatched password confirmation" do
    user = User.new(
      name:                  "Firman D",
      email:                 "firman.test@example.com",
      password:              "Password123!",
      password_confirmation: "password123!"
    )

    assert_not user.valid?
    assert_includes user.errors[:password_confirmation], "doesn't match Password"
  end

  test "should accept strong password" do
    user = User.new(
      name:                  "Firman D",
      email:                 "firman.test@example.com",
      password:              "Secure123!",
      password_confirmation: "Secure123!"
    )

    assert user.valid?
  end

  test "should reject a password shorter than 8 characters" do
    user = User.new(
      name:                  "Firman D",
      email:                 "firman.test@example.com",
      password:              "Ab1!",
      password_confirmation: "Ab1!"
    )

    assert_not user.valid?
    assert_includes user.errors[:password], "is too short (minimum is 8 characters)"
  end

  test "should reject a password without a number" do
    user = User.new(
      name:                  "Firman D",
      email:                 "firman-test@example.com",
      password:              "SecurePass!",
      password_confirmation: "SecurePass!"
    )

    assert_not user.valid?
  end

  test "should reject a password without a symbol" do
    user = User.new(
      name:                  "Firman D",
      email:                 "firman-test@example.com",
      password:              "Secure123",
      password_confirmation: "Secure123"
    )

    assert_not user.valid?
  end

  test "should authenticate with correct password" do
    user = User.create!(
      name:                  "Firman D",
      email:                 "correct@example.com",
      password:              "BelajarRails123!",
      password_confirmation: "BelajarRails123!"
    )

    assert_equal user, user.authenticate("BelajarRails123!")
  end

  test "should normalize email to lowercase" do
    user = User.create!(
      name:                  "Firman D",
      email:                 "  FIRMAN@EXAMPLE.COM  ",
      password:              "BelajarRails123!",
      password_confirmation: "BelajarRails123!"
    )

    assert_equal "firman@example.com", user.email
  end

  test "should reject duplicate email" do
    User.create!(
      name:                  "Duplciator",
      email:                 "duplicate@example.com",
      password:              "BelajarRails123!",
      password_confirmation: "BelajarRails123!"
    )

    duplicate = User.new(
      name:                  "Duplciator",
      email:                 "DUPLICATE@example.com",
      password:              "BelajarRails123!",
      password_confirmation: "BelajarRails123!"
    )

    assert_not duplicate.valid?
    assert_includes duplicate.errors[:email], "has already been taken"
  end
end
