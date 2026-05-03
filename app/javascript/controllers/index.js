// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "controllers/application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
import PollController  from "./poll_controller"

eagerLoadControllersFrom("controllers", application)
application.register("poll", PollController)
application.register("search", SearchController)
