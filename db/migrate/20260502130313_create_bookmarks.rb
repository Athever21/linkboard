class CreateBookmarks < ActiveRecord::Migration[7.2]
  def change
    create_table :bookmarks do |t|
      t.references :user, null: false, foreign_key: true
      t.string :url, null: false
      t.string :title
      t.text :description
      t.string :favicon_url
      t.string :og_image_url
      t.integer :status

      t.timestamps
    end
  end
end
