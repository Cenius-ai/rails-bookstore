class CheckoutController < ApplicationController
  include CartHelper

  def new
    @cart_items = cart_items_with_books

    if @cart_items.empty?
      redirect_to cart_path, alert: "Your cart is empty." and return
    end

    @order = Order.new
  end

  def create
    @cart_items = cart_items_with_books

    if @cart_items.empty?
      redirect_to cart_path, alert: "Your cart is empty." and return
    end

    @order = Order.new(order_params)
    @order.status = "pending"

    ActiveRecord::Base.transaction do
      @order.save!

      @cart_items.each do |item|
        @order.order_items.create!(
          book_id: item[:book].id,
          quantity: item[:quantity],
          price: item[:book].price
        )
      end
    end

    # Store the order ID in the session so only this session can view it
    session[:last_order_id] = @order.id

    clear_cart
    redirect_to checkout_confirmation_path(order_id: @order.id),
                notice: "Thank you for your order! Your order has been placed."
  rescue ActiveRecord::RecordInvalid => e
    flash.now[:alert] = "Please correct the errors below."
    render :new
  end

  def confirmation
    order_id = params[:order_id].to_i

    # Verify the requesting session owns this order
    unless session[:last_order_id].present? && session[:last_order_id] == order_id
      redirect_to books_path, alert: "Order not found." and return
    end

    @order = Order.includes(order_items: :book).find(order_id)
  rescue ActiveRecord::RecordNotFound
    redirect_to books_path, alert: "Order not found."
  end

  private

  def order_params
    params.require(:order).permit(:customer_name, :email, :address)
  end
end
