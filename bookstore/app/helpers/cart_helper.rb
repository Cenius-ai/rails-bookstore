module CartHelper
  def cart
    session[:cart] ||= {}
  end

  def add_to_cart(book_id)
    cart[book_id.to_s] = (cart[book_id.to_s] || 0) + 1
  end

  def remove_from_cart(book_id)
    cart.delete(book_id.to_s)
  end

  def clear_cart
    session[:cart] = {}
  end

  def cart_items_with_books
    return [] if cart.empty?

    book_ids = cart.keys.map(&:to_i)
    books = Book.includes(:authors).where(id: book_ids).index_by(&:id)

    cart.map do |book_id_str, quantity|
      book = books[book_id_str.to_i]
      next unless book

      { book: book, quantity: quantity }
    end.compact
  end

  def cart_total(cart_items)
    cart_items.sum { |item| item[:book].price * item[:quantity] }
  end

  def cart_count
    cart.values.sum
  end
end
