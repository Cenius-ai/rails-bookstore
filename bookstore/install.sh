#!/usr/bin/env bash
set -euo pipefail

echo "============================================"
echo "  Boundless — Independent Bookstore Setup"
echo "============================================"
echo ""

cd "$(dirname "$0")"

# 1. Install Ruby dependencies
echo "→ Installing dependencies..."
bundle install --quiet
echo "  ✓ Dependencies installed"

# 2. Create database and run migrations
echo "→ Setting up database..."
ruby bin/rails db:prepare
echo "  ✓ Database ready"

# 3. Seed sample data
echo "→ Seeding sample books and authors..."
ruby bin/rails db:seed
echo "  ✓ Seed complete"

# 4. Build Tailwind CSS
echo "→ Compiling assets..."
ruby bin/rails tailwindcss:build
echo "  ✓ Assets compiled"

echo ""
echo "============================================"
echo "  Setup complete."
echo "  Start the server with:"
echo "    bundle exec rails server -b 0.0.0.0 -p 3000"
echo "============================================"
