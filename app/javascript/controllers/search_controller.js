import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  // targets are named DOM elements this controller can reference
  // like doing document.querySelector inside the controller's scope
  static targets = ["input", "card", "empty", "count"]

  // runs every time the input value changes
  filter() {
    const query = this.inputTarget.value.toLowerCase().trim()
    let visibleCount = 0

    this.cardTargets.forEach(card => {
      // read the searchable text we stored in a data attribute
      const searchable = card.dataset.searchable.toLowerCase()
      const matches = query === "" || searchable.includes(query)

      // show or hide — same as element.style.display
      card.hidden = !matches

      if (matches) visibleCount++
    })

    // show empty state if nothing matches
    if (this.hasEmptyTarget) {
      this.emptyTarget.hidden = visibleCount > 0
    }

    // update result count
    if (this.hasCountTarget) {
      this.countTarget.textContent = query === ""
        ? ""
        : `${visibleCount} result${visibleCount === 1 ? "" : "s"}`
    }
  }

  // clear the search input and show everything
  clear() {
    this.inputTarget.value = ""
    this.filter()
  }
}