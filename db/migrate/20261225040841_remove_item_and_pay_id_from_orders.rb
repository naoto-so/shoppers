class RemoveItemAndPayIdFromOrders < ActiveRecord::Migration[6.0]
  def change
    remove_reference :orders, :item, foreign_key: true
    remove_column :orders, :pay_id, :integer
  end
end
