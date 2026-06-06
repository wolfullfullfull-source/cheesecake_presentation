class CreateTweets < ActiveRecord::Migration[7.2]
  def change
    create_table :tweets do |t|
      t.string :name
      t.string :shop
      t.string :address
      t.text :about
      t.string :image

      t.timestamps
    end
  end
end
