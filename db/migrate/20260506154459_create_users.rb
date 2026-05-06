# Explanation
# :users -> : to define a symbol, a lightweight, immutable object in ruby that is often used as a key in a hash
# do |t| ... end : a block is a piece of code that can be passed to a method
# t -> a local variable that represents the table

# Column Types
# t.string  :name      
# t.text    :bio        
# t.integer :age
# t.float   :price
# t.decimal :amount, precision: 10, scale: 2 -> use this for money not float
# t.boolean :active
# t.date    :birthday
# t.datetime :published_at

# Constraints
# t.string :email, null: false
# t.integer :age, default: 0

# Indexes
# -> Speeds up Queries and Prevents Duplicates (if unique)
# add_index :users, :email
# add_index :users, :email, unique: true
# add_index :users, [:first_name, :last_name]

# Enums
# t.integer :role, default: 0
# enum role: [ :admin, :user ]

# References
# t.references :user, foreign_key: true

# Modifying Columns
# add_column :users, :phone, :string
# remove_column :users, :phone
# rename_column :users, :name, :full_name

# Changing Columns
# change_column :users, :age, :bigint
# change_column_null :users, :email, false
# change_column_default :users, :active, true

class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email, null: false

      t.timestamps
    end

    add_index :users, :email
  end
end
