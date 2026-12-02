#' Create a new CollectionEndpoints
#'
#' @description
#' CollectionEndpoints Class
#'
#' @docType class
#' @title CollectionEndpoints
#' @description CollectionEndpoints Class
#' @format An \code{R6Class} generator object
#' @field collection  character
#' @field type  character
#' @field endpoints  list(character)
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CollectionEndpoints <- R6::R6Class(
  "CollectionEndpoints",
  public = list(
    `collection` = NULL,
    `type` = NULL,
    `endpoints` = NULL,

    #' @description
    #' Initialize a new CollectionEndpoints class.
    #'
    #' @param collection collection
    #' @param type type
    #' @param endpoints endpoints
    #' @param ... Other optional arguments.
    initialize = function(`collection`, `type`, `endpoints`, ...) {
      if (!missing(`collection`)) {
        if (!(is.character(`collection`) && length(`collection`) == 1)) {
          stop(paste("Error! Invalid data for `collection`. Must be a string:", `collection`))
        }
        self$`collection` <- `collection`
      }
      if (!missing(`type`)) {
        if (!(`type` %in% c("node", "edge"))) {
          stop(paste("Error! \"", `type`, "\" cannot be assigned to `type`. Must be \"node\", \"edge\".", sep = ""))
        }
        if (!(is.character(`type`) && length(`type`) == 1)) {
          stop(paste("Error! Invalid data for `type`. Must be a string:", `type`))
        }
        self$`type` <- `type`
      }
      if (!missing(`endpoints`)) {
        stopifnot(is.vector(`endpoints`), length(`endpoints`) != 0)
        sapply(`endpoints`, function(x) stopifnot(is.character(x)))
        self$`endpoints` <- `endpoints`
      }
    },

    #' @description
    #' Convert to an R object. This method is deprecated. Use `toSimpleType()` instead.
    toJSON = function() {
      .Deprecated(new = "toSimpleType", msg = "Use the '$toSimpleType()' method instead since that is more clearly named. Use '$toJSONString()' to get a JSON string")
      return(self$toSimpleType())
    },

    #' @description
    #' Convert to a List
    #'
    #' Convert the R6 object to a list to work more easily with other tooling.
    #'
    #' @return CollectionEndpoints as a base R list.
    #' @examples
    #' # convert array of CollectionEndpoints (x) to a data frame
    #' \dontrun{
    #' library(purrr)
    #' library(tibble)
    #' df <- x |> map(\(y)y$toList()) |> map(as_tibble) |> list_rbind()
    #' df
    #' }
    toList = function() {
      return(self$toSimpleType())
    },

    #' @description
    #' Convert CollectionEndpoints to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CollectionEndpointsObject <- list()
      if (!is.null(self$`collection`)) {
        CollectionEndpointsObject[["collection"]] <-
          self$`collection`
      }
      if (!is.null(self$`type`)) {
        CollectionEndpointsObject[["type"]] <-
          self$`type`
      }
      if (!is.null(self$`endpoints`)) {
        CollectionEndpointsObject[["endpoints"]] <-
          self$`endpoints`
      }
      return(CollectionEndpointsObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionEndpoints
    #'
    #' @param input_json the JSON input
    #' @return the instance of CollectionEndpoints
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`collection`)) {
        self$`collection` <- this_object$`collection`
      }
      if (!is.null(this_object$`type`)) {
        if (!is.null(this_object$`type`) && !(this_object$`type` %in% c("node", "edge"))) {
          stop(paste("Error! \"", this_object$`type`, "\" cannot be assigned to `type`. Must be \"node\", \"edge\".", sep = ""))
        }
        self$`type` <- this_object$`type`
      }
      if (!is.null(this_object$`endpoints`)) {
        self$`endpoints` <- ApiClient$new()$deserializeObj(this_object$`endpoints`, "array[character]", loadNamespace("igvfcatalogclient"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CollectionEndpoints in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CollectionEndpoints
    #'
    #' @param input_json the JSON input
    #' @return the instance of CollectionEndpoints
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`collection` <- this_object$`collection`
      if (!is.null(this_object$`type`) && !(this_object$`type` %in% c("node", "edge"))) {
        stop(paste("Error! \"", this_object$`type`, "\" cannot be assigned to `type`. Must be \"node\", \"edge\".", sep = ""))
      }
      self$`type` <- this_object$`type`
      self$`endpoints` <- ApiClient$new()$deserializeObj(this_object$`endpoints`, "array[character]", loadNamespace("igvfcatalogclient"))
      self
    },

    #' @description
    #' Validate JSON input with respect to CollectionEndpoints and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `collection`
      if (!is.null(input_json$`collection`)) {
        if (!(is.character(input_json$`collection`) && length(input_json$`collection`) == 1)) {
          stop(paste("Error! Invalid data for `collection`. Must be a string:", input_json$`collection`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CollectionEndpoints: the required field `collection` is missing."))
      }
      # check the required field `type`
      if (!is.null(input_json$`type`)) {
        if (!(is.character(input_json$`type`) && length(input_json$`type`) == 1)) {
          stop(paste("Error! Invalid data for `type`. Must be a string:", input_json$`type`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CollectionEndpoints: the required field `type` is missing."))
      }
      # check the required field `endpoints`
      if (!is.null(input_json$`endpoints`)) {
        stopifnot(is.vector(input_json$`endpoints`), length(input_json$`endpoints`) != 0)
        tmp <- sapply(input_json$`endpoints`, function(x) stopifnot(is.character(x)))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CollectionEndpoints: the required field `endpoints` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CollectionEndpoints
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `collection` is null
      if (is.null(self$`collection`)) {
        return(FALSE)
      }

      # check if the required `type` is null
      if (is.null(self$`type`)) {
        return(FALSE)
      }

      # check if the required `endpoints` is null
      if (is.null(self$`endpoints`)) {
        return(FALSE)
      }

      TRUE
    },

    #' @description
    #' Return a list of invalid fields (if any).
    #'
    #' @return A list of invalid fields (if any).
    getInvalidFields = function() {
      invalid_fields <- list()
      # check if the required `collection` is null
      if (is.null(self$`collection`)) {
        invalid_fields["collection"] <- "Non-nullable required field `collection` cannot be null."
      }

      # check if the required `type` is null
      if (is.null(self$`type`)) {
        invalid_fields["type"] <- "Non-nullable required field `type` cannot be null."
      }

      # check if the required `endpoints` is null
      if (is.null(self$`endpoints`)) {
        invalid_fields["endpoints"] <- "Non-nullable required field `endpoints` cannot be null."
      }

      invalid_fields
    },

    #' @description
    #' Print the object
    print = function() {
      print(jsonlite::prettify(self$toJSONString()))
      invisible(self)
    }
  ),
  # Lock the class to prevent modifications to the method or field
  lock_class = TRUE
)
## Uncomment below to unlock the class to allow modifications of the method or field
# CollectionEndpoints$unlock()
#
## Below is an example to define the print function
# CollectionEndpoints$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CollectionEndpoints$lock()

