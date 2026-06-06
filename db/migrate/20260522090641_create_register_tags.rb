class CreateRegisterTags < ActiveRecord::Migration[7.2]
  def change
    create_table :register_tags do |t|
      t.references :tweet, null: false, foreign_key: true
      t.references :tag, null: false, foreign_key: true

      t.timestamps
    end
  end
end
