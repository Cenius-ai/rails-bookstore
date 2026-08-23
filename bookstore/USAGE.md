## Using the Bookstore

Start the server with `bin/rails server` and open a browser to `http://localhost:3000`.

### Browsing Books

Navigate to `/books` to see the catalog of all available books.

Each book title is a link to its detail page, e.g., `/books/1`, where you can see more information such as author, description, and price.

### Managing the Cart

On a book's detail page, you can add it to your cart. The cart is accessible at `/cart` and shows all selected items, quantities, and a total. You can update quantities or remove items from the cart using the provided forms.

### Checkout

From the cart, proceed to `/checkout/new` to enter shipping and payment details. Submitting the form will create an order and display a confirmation page (`/checkout/confirmation`) with an order summary.

### Curl Examples

If you prefer to interact via command line, you can fetch the HTML pages:

```bash
# List all books
curl http://localhost:3000/books

# View book 1
curl http://localhost:3000/books/1

# View cart
curl http://localhost:3000/cart

# Checkout page
curl http://localhost:3000/checkout/new
```

Note: Cart manipulation (adding/removing items) requires form submissions and sessions; use a browser for full functionality.