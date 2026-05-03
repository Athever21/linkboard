class FetchMetadataJob < ApplicationJob
  queue_as :default

  def perform(bookmark_id)
    bookmark = Bookmark.find_by(id: bookmark_id)

    return unless bookmark

    response = HTTParty.get(bookmark.url, {
      timeout: 10,
      follow_redirects: true,
      headers: {
        "User-Agent" => "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36"
      }
    })

    return unless response.success?

    doc = Nokogiri::HTML(response.body)

    title = extract_title(doc)
    description = extract_description(doc)
    og_image = extract_og_image(doc)
    favicon = extract_favicon(doc, bookmark.url)

    bookmark.update(
      title: title,
      description: description,
      og_image_url: og_image,
      favicon_url: favicon,
      status: :done
    )

    Turbo::StreamsChannel.broadcast_replace_to(
      "bookmark_#{bookmark.id}",
      target: "bookmark_#{bookmark.id}",
      partial: "bookmarks/bookmark",
      locals: { bookmark: bookmark }
    )
  end

  private 

  def extract_title(doc)
    og_title = doc.at('meta[property="og:title"]')&.attr("content")
    return og_title if og_title.present?

    doc.at("title")&.text&.strip
  end

  def extract_description(doc)
    og_desc = doc.at('meta[property="og:description"]')&.attr("content")
    return og_desc if og_desc.present?

    doc.at('meta[name="description"]')&.attr("content")
  end

  def extract_og_image(doc)
    doc.at('meta[property="og:image"]')&.attr("content")
  end

  def extract_favicon(doc, url)
    favicon = doc.at('link[rel="icon"]')&.attr("href") ||
              doc.at('link[rel="shortcut icon"]')&.attr("href")

    return nil unless favicon

    # favicon might be a relative URL like /favicon.ico
    # we need to make it absolute
    if favicon.start_with?("http")
      favicon
    else
      uri = URI.parse(url)
      "#{uri.scheme}://#{uri.host}#{favicon}"
    end
  end
end
