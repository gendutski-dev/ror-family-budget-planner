# Family Budgeter

![Logo](public/logo.png)

An intelligent, simple, and modern family budget planning application built with **Ruby on Rails 8+** and **MySQL**. It streamlines household expense tracking with automated AI-assisted receipt scanning, smart item catalog matching, and personalized financial insights.

## Requirements

Make sure the following dependencies are installed:

- Ruby 3.4.3+
- Rails 8.0+
- MySQL 8.0+

### Ruby on Rails Installation

Make sure Ruby and Ruby on Rails are installed before setting up this application.

For installation instructions, refer to the official [Ruby on Rails Installation Guide](https://guides.rubyonrails.org/install_ruby_on_rails.html).

## Getting Started

### 1. Clone the Repository

```bash
git clone <repository-url>
cd ror-family-budgeter
```

### 2. Install Dependencies

Install Ruby dependencies:

```bash
bundle install
```

### 3. Configure Rails Credentials

This application uses Rails Encrypted Credentials to securely store sensitive configuration, including:

- `secret_key_base`
- Gemini API credentials
- Database connection settings
- Application currency settings

Rails Credentials encrypt configuration values and store them in encrypted files. The encryption key is kept separately and should never be committed to version control.

#### 3.1. Create or Edit Credentials

Rails automatically provides a credentials management command.

Run:

```bash
bin/rails credentials:edit
```

If this is the first time, Rails will generate the following files:

```text
config/
├── credentials.yml.enc
└── master.key
```

The `credentials.yml.enc` file contains encrypted configuration, while `master.key` is used to decrypt it.

To edit credentials using Visual Studio Code:

```bash
EDITOR="code --wait" bin/rails credentials:edit
```

You can also inspect the decrypted configuration without editing:

```bash
bin/rails credentials:show
```

#### 3.2. Configure Application Credentials

Add the following configuration to your credentials file:

```yaml
# Used as the base secret for all MessageVerifiers in Rails,
# including the one protecting cookies.
secret_key_base: YOUR_SECRET_KEY_BASE

# AI Vision & Recommendation API
llm:
  gemini:
    api_key: YOUR_GEMINI_API_KEY
    model: gemini-3.6-flash

app:
  # Currency and delimiter
  currency:
    used: rupiah
    symbol: "Rp. "
    delimiter: "."
    comma_separator: ","

# Database Configuration (MySQL)
database:
  # If you want to use mysql, change this adapter value with msyql2
  adapter: sqlite3

  mysql:
    host: 127.0.0.1
    port: 3306
    username: YOUR_DATABASE_USERNAME
    password: YOUR_DATABASE_PASSWORD

# SMTP email configuration
smtp:
  address: smtp.gmail.com
  port: 465
  domain: gmail.com
  username: YOUR_SMTP_USERNAME
  password: YOUR_SMTP_PASSWORD
  authentication: plain
  encryption: ssl
  sender: YOUR_SENDER_EMAIL_ADDRESS
```

Replace the placeholder values with your actual configuration.

**Generating `secret_key_base`:**

You can generate a secure random secret using:

```bash
bin/rails secret
```

Copy the generated value into `secret_key_base`.

**Gemini API Key:**

Get your API key from [Google AI Studio](https://aistudio.google.com/apikey).

#### 3.3. Credentials Security

**Important:** Never commit `config/master.key` to Git.

Rails normally adds this file to `.gitignore` automatically.

For production deployment, set the `RAILS_MASTER_KEY` environment variable with the contents of your master key:

```bash
export RAILS_MASTER_KEY=YOUR_MASTER_KEY
```

Alternatively, configure `RAILS_MASTER_KEY` directly in your production environment.

The encrypted credentials file (`config/credentials.yml.enc`) can safely be committed to the repository because it cannot be decrypted without the master key.

### 4. SMTP Email Configuration

This application uses **Rails Action Mailer** with configurable SMTP settings. SMTP credentials are stored securely using Rails Encrypted Credentials, while the SMTP configuration is centralized in `config/initializers/smtp.rb`.

#### Step A: Configure SMTP Credentials

Open Rails credentials:

```bash
EDITOR="code --wait" bin/rails credentials:edit
```

Add the following configuration:

```yaml
smtp:
  address: smtp.gmail.com
  port: 465
  domain: gmail.com
  username: your-email@gmail.com
  password: your-app-password
  authentication: plain
  encryption: ssl
  sender: your-email@gmail.com
```

**Configuration options:**

| Key              | Description                                                  |
| ---------------- | ------------------------------------------------------------ |
| `address`        | SMTP server hostname                                         |
| `port`           | SMTP server port                                             |
| `domain`         | SMTP HELO/EHLO domain                                        |
| `username`       | SMTP authentication username                                 |
| `password`       | SMTP authentication password                                 |
| `authentication` | SMTP authentication method (`plain`, `login`, or `cram_md5`) |
| `encryption`     | Connection encryption (`ssl`, `starttls`)                    |
| `sender`         | Default sender email address                                 |

For Gmail, use a Google App Password instead of your regular Google account password. App Passwords require 2-Step Verification.

Reference: https://myaccount.google.com/apppasswords

#### Step B: SMTP Provider Examples

**Gmail (SSL / Port 465)**

```yaml
smtp:
  address: smtp.gmail.com
  port: 465
  domain: gmail.com
  username: your-email@gmail.com
  password: your-app-password
  authentication: plain
  encryption: ssl
  sender: your-email@gmail.com
```

**Custom SMTP (STARTTLS / Port 587)**

```yaml
smtp:
  address: smtp.example.com
  port: 587
  domain: example.com
  username: your-email@example.com
  password: your-smtp-password
  authentication: plain
  encryption: starttls
  sender: your-email@example.com
```

#### Step C: Test Email Delivery

Start the Rails console:

```bash
bin/rails console
```

Send a test email:

```ruby
ActionMailer::Base.mail(
  from: Rails.application.credentials.dig(:smtp, :sender),
  to: "recipient@example.com",
  subject: "SMTP Test",
  body: "Hello from Rails!"
).deliver_now
```

If the SMTP configuration is correct, Rails should report successful mail delivery.

For additional information, see the official Rails documentation:

https://guides.rubyonrails.org/action_mailer_basics.html

### 5. Configure Database

Family Budgeter supports two database adapters:

- **SQLite** (default) — No additional configuration required.
- **MySQL** (optional) — Requires MySQL credentials and the `mysql2` gem.

#### Option A: Use SQLite (Default)

SQLite is the default database, so no additional configuration is required.

If you want to exclude the MySQL adapter and **avoid installing its dependencies**, run:

```bash
bundle config set --local without "mysql"
bundle install
```

#### Option B: Use MySQL

**1. Make sure MySQL is running and create the database:**

```sql
CREATE DATABASE family_budgeter;
```

**2. Configure Rails Credentials**

Edit your credentials:

```bash
bin/rails credentials:edit
```

Add the following configuration:

```yaml
database:
  adapter: mysql2

  mysql:
    host: 127.0.0.1
    port: 3306
    username: YOUR_DATABASE_USERNAME
    password: YOUR_DATABASE_PASSWORD
```

**3. Install the MySQL adapter**

If you previously excluded the MySQL group, remove that Bundler configuration:

```bash
bundle config unset --local without
```

Then install the dependencies:

```bash
bundle install
```

Your application is now configured to use MySQL.

#### Switching Between SQLite and MySQL

You can switch database adapters at any time by updating Rails Credentials.

- To use SQLite, remove the MySQL database configuration or change `database.adapter` to `sqlite3`.
- To use MySQL, set `database.adapter` to `mysql2` and configure the connection credentials.

Make sure the corresponding database adapter gem is installed before switching.

### 6. Create database and run migration

```bash
bin/rails db:create
bin/rails db:migrate
```

### 7. Start the Development Server

Run:

```bash
bin/dev
```

Alternatively:

```bash
bin/rails server
```

Open your browser:

```text
http://localhost:3000
```

## Project Configuration

The application currently uses the following configuration:

| Configuration       | Value                   |
| ------------------- | ----------------------- |
| Framework           | Ruby on Rails           |
| Database            | MySQL                   |
| Database Name       | family_budgeter         |
| AI Provider         | Google Gemini           |
| AI Model            | gemini-3.6-flash        |
| Currency            | Indonesian Rupiah (IDR) |
| Currency Symbol     | Rp.                     |
| Decimal Delimiter   | `,`                     |
| Thousands Delimiter | `.`                     |

## Security Notes

- Never commit `config/master.key` or any other credentials encryption key.
- Never expose API keys in source code.
- Use Rails Credentials for sensitive application configuration.
- Configure `RAILS_MASTER_KEY` securely in production.
- Do not share decrypted credentials in logs, screenshots, or public repositories.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
