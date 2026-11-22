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
  host: 127.0.0.1
  port: 3306
  username: YOUR_DATABASE_USERNAME
  password: YOUR_DATABASE_PASSWORD
  name: family_budgeter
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

### 4. Configure MySQL Database

Make sure MySQL is running and the database exists.

Create the database:

```sql
CREATE DATABASE family_budgeter;
```

Configure `config/database.yml` to read the connection settings from Rails Credentials.

Example:

```yaml
default: &default
  adapter: mysql2
  encoding: utf8mb4
  pool: <%= ENV.fetch("RAILS_MAX_THREADS", 5) %>
  host: <%= Rails.application.credentials.dig(:database, :host) %>
  port: <%= Rails.application.credentials.dig(:database, :port) %>
  username: <%= Rails.application.credentials.dig(:database, :username) %>
  password: <%= Rails.application.credentials.dig(:database, :password) %>

development:
  <<: *default
  database: <%= Rails.application.credentials.dig(:database, :name) %>

test:
  <<: *default
  database: <%= "#{Rails.application.credentials.dig(:database, :name)}_test" %>

production:
  <<: *default
  database: <%= Rails.application.credentials.dig(:database, :name) %>
```

Install the MySQL adapter if it is not already present in your Gemfile:

```ruby
gem "mysql2", "~> 0.5"
```

Then run:

```bash
bundle install
bin/rails db:create
bin/rails db:migrate
```

### 5. Start the Development Server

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
