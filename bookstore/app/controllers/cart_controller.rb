class CartController < ApplicationController
  include CartHelper

  def show
    @cart_items = cart_items_with_books
  end
end
