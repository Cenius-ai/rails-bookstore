## 1. Prerequisites

- **Ruby 3.3.11** (see `.ruby-version`)
- **Bundler** (`gem install bundler`)
- **SQLite3** (typically included; the app uses the `sqlite3` gem)
- **Docker** (optional, if using the provided `Dockerfile`)

## 2. Get the Code

Clone or download the project files to your local machine.

## 3. Install Dependencies

```bash
bundle install
```

## 4. Environment Variables

Copy the example environment file and edit it with your values:

```bash
cp .env.example .env
```

Edit `.env` and set `SECRET_KEY_BASE`. You can generate a secret with:

```bash
bin/rails secret
```

For local development, the default `SECRET_KEY_BASE` in `.env.example` may suffice.

## 5. Database Setup

Run the database migrations to create the schema:

```bash
bin/rails db:migrate
```

(Optional) Load sample authors and books:

```bash
bin/rails db:seed
```

## 6. Development Server

Start the Puma web server:

```bash
bin/rails server
```

Access the application at `http://localhost:3000`.

## 7. Running Tests

```bash
bin/rails test
```

## 8. Production Build

Precompile assets for production:

```bash
RAILS_ENV=production bin/rails assets:precompile
```

Set the environment variable `SECRET_KEY_BASE` before running the production server.

## 9. Docker (Alternative)

A production-ready `Dockerfile` is provided. Build and run the container:

```bash
docker build -t bookstore .
docker run -d -p 80:80 -e RAILS_MASTER_KEY=<value> --name bookstore bookstore
```

Replace `<value>` with the contents of `config/master.key`.

## 10. Troubleshooting

- **Database connection issues**: Ensure SQLite3 is installed and the `db/` directory is writable. Check `config/database.yml` for configuration.
- **Missing gems**: Run `bundle install` again and verify your Gemfile.lock is up to date.
- **Port conflict**: If port 3000 is already in use, specify a different port with `bin/rails server -p 3001`.
- **Docker build issues**: Verify you have Ruby 3.3.11 and the correct base image. The Dockerfile expects the `RUBY_VERSION` argument.