class CollectionsController < ApplicationController
  before_action :set_collection, only: [:destroy]

  def index
    @collections = current_user.collections.alphabetical
  end

  # def show
  #   @bookmarks = @collection.bookmarks.recent
  #   @collections = current_user.collections.alphabetical
  #   @current_collection = @collection
  #   @tags = Tag.joins(:taggings => :bookmark)
  #             .where(bookmarks: { collection_id: @collection.id })
  #             .distinct
  #             .pluck(:name)
  #             .sort
  #   @bookmark = current_user.bookmarks.build(collection: @collection)
  #   render "bookmarks/index"
  # end

  def create
    @collection = current_user.collections.build(collection_params)

    if @collection.save
      redirect_to collection_path(@collection), notice: "Collection created"
    else
      @collections = current_user.collections.alphabetical
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    @collection.destroy
    redirect_to collections_path, notice: "Collection deleted"
  end

  private

  def set_collection
    @collection = current_user.collections.find(params[:id])
  end

  def collection_params
    params.require(:collection).permit(:name)
  end
end