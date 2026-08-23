# Rails Bookstore

A server-rendered bookstore built with Ruby on Rails (ERB). Browse books, view details, add to cart, manage items, and complete a checkout. Includes seed data with sample authors and books. Styled with Tailwind CSS.

## Features

- **Book Catalog**: list all books (`/books`)
- **Book Detail**: view individual book information (`/books/:id`)
- **Cart**: manage added books (`/cart`)
- **Checkout**: complete a purchase (`/checkout/new`, confirmation page)

## Tech Stack

- Ruby 3.3.11 (`.ruby-version`)
- Rails ~> 8.1.3 (`Gemfile`)
- SQLite3 >= 2.1
- Puma web server
- Tailwind CSS ~> 4.6
- Propshaft asset pipeline
- Importmap JavaScript
- SolidCache & SolidQueue for caching and background jobs

## Project Layout

```
app/
├── controllers/
│   ├── books_controller.rb
│   ├── cart_controller.rb
│   ├── cart_items_controller.rb
│   ├── checkout_controller.rb
│   └── ...
├── models/
│   ├── book.rb
│   ├── author.rb
│   ├── authorship.rb
│   ├── order.rb
│   └── order_item.rb
├── views/
│   ├── books/
│   │   ├── index.html.erb
│   │   └── show.html.erb
│   ├── cart/
│   │   └── show.html.erb
│   └── checkout/
│       ├── new.html.erb
│       └── confirmation.html.erb
│   └── layouts/
│       └── application.html.erb
├── assets/
│   ├── stylesheets/
│   └── tailwind/
├── javascript/
config/
├── routes.rb
├── database.yml
└── environments/
db/
├── migrate/           # database migrations
├── schema.rb
└── seeds.rb           # sample data
Gemfile                # Ruby dependency manifest
Dockerfile             # container build instructions
bin/rails              # Rails CLI
```

## Quick Start

See [INSTALL.md](INSTALL.md) for setup instructions and [USAGE.md](USAGE.md) for a tour of the application.

## Environment Variables

- `SECRET_KEY_BASE` – required for production; use `.env.example` as a template.

## License

Not specified.