class BookmarksController < ApplicationController
  before_action :set_bookmark, only: [:destroy]

  def index
    @collections = current_user.collections.alphabetical
    @bookmarks = current_user.bookmarks

    if params[:collection_id].present?
      @bookmarks = @bookmarks.where(collection_id: params[:collection_id])
    end

    if params[:tag].present?
      @bookmarks = @bookmarks.tagged_with(params[:tag])
    end

    @bookmarks = @bookmarks.recent

    @tags = Tag.joins(:taggings => :bookmark)
              .where(bookmarks: { user_id: current_user.id })
              .distinct
              .pluck(:name)
              .sort

    @bookmark = current_user.bookmarks.build
  end

  def create
    @bookmark = current_user.bookmarks.build(bookmark_params)
    @bookmark.tag_list = params.dig(:bookmark, :tag_list)

    if @bookmark.save
      FetchMetadataJob.perform_later(@bookmark.id)
      
      # redirect back to collection if we came from one
      if @bookmark.collection_id.present?
        redirect_to collection_path(@bookmark.collection_id), notice: "Bookmark added"
      else
        redirect_to bookmarks_path, notice: "Bookmark added"
      end
    else
      @bookmarks = current_user.bookmarks.recent
      @collections = current_user.collections.alphabetical
      @tags = []
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    @bookmark.destroy
    redirect_to bookmarks_path, notice: "Bookmark removed!"
  end

  def pending_count
    count = current_user.bookmarks.where(status: :pending).count
    render json: { count: count }
  end

  private

  def set_bookmark
    @bookmark = current_user.bookmarks.find(params[:id])
  end

  def bookmark_params
    params.require(:bookmark).permit(:url, :title, :tag_list, :collection_id)
  end
end