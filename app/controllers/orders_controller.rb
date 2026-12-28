class OrdersController < ApplicationController
  before_action :authenticate_user!

  def index
    @orders = current_user.orders.includes(order_items: :item).order(created_at: :desc)
  end

  def new
    item_ids = selected_item_ids
    @items = Item.where(id: item_ids)

    if item_ids.empty? || @items.length != item_ids.length
      redirect_to root_path, alert: "商品を選択してください。"
      return
    end

    @order = Order.new
  end

  def create
    item_ids = selected_item_ids
    @items = Item.where(id: item_ids)

    if item_ids.empty? || @items.length != item_ids.length
      redirect_to root_path, alert: "商品を選択してください。"
      return
    end

    @order = current_user.orders.build(order_params)

    begin
      Order.transaction do
        @order.save!

        @items.each do |item|
          @order.order_items.create!(item: item)
        end
      end

      redirect_to order_path(@order), notice: "ご注文を受け付けました。"

    rescue ActiveRecord::RecordInvalid
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @order = current_user.orders.includes(order_items: :item).find(params[:id])
  end

  private

  def selected_item_ids
    Array(params[:item_ids]).reject(&:blank?).map(&:to_i).uniq
  end

  def order_params
    params.require(:order).permit(:request)
  end
end