class CreateTweets < ActiveRecord::Migration[7.1]
  def change
    create_table :tweets do |t|
      t.string :name
      t.text :about
      t.integer :price
      t.integer :time
      t.string :tobacco

      t.timestamps
    end
  end
end
