class BooksController < ApplicationController
  def index
    @books = Book.includes(:authors).order(created_at: :desc)
  end

  def show
    @book = Book.includes(:authors).find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to books_path, alert: "Book not found."
  end
end
