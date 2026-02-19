class AddTitleToContacts < ActiveRecord::Migration[8.1]
  def change
    add_column :contacts, :title, :string
  end
end
