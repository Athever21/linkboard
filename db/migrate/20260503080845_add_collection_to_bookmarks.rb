class AddCollectionToBookmarks < ActiveRecord::Migration[7.2]
  def change
    add_reference :bookmarks, :collection, null: true, foreign_key: true
  end
end
