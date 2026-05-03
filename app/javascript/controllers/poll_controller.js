import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    interval: { type: Number, default: 3000 },  // poll every 3 seconds
    url: String                                   // endpoint to hit
  }

  connect() {
    // connect() fires when the element enters the DOM
    // same as element appearing on the page
    this.startPolling()
  }

  disconnect() {
    // disconnect() fires when the element leaves the DOM
    // always clean up intervals — same rule as in vanilla JS
    this.stopPolling()
  }

  startPolling() {
    this.timer = setInterval(() => {
      this.poll()
    }, this.intervalValue)
  }

  stopPolling() {
    if (this.timer) {
      clearInterval(this.timer)
    }
  }

  async poll() {
    const response = await fetch(this.urlValue, {
      headers: { Accept: "application/json" }
    })
    const data = await response.json()

    if (data.count === 0) {
      // no more pending bookmarks — reload the page to show final state
      this.stopPolling()
      window.location.reload()
    }
  }
}