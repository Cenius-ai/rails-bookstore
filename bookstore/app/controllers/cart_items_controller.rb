class CartItemsController < ApplicationController
  include CartHelper

  def create
    book_id = params[:book_id].to_i
    book = Book.find_by(id: book_id)

    unless book
      redirect_to books_path, alert: "Book not found." and return
    end

    add_to_cart(book_id)
    redirect_to cart_path, notice: "#{book.title} added to your cart."
  rescue ActiveRecord::RecordNotFound
    redirect_to books_path, alert: "Book not found."
  end

  def destroy
    book_id = params[:book_id].to_i
    remove_from_cart(book_id)
    redirect_to cart_path, notice: "Item removed from your cart."
  end
end
