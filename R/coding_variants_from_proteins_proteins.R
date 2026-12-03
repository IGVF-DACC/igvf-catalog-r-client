#' Create a new CodingVariantsFromProteinsProteins
#'
#' @description
#' CodingVariantsFromProteinsProteins Class
#'
#' @docType class
#' @title CodingVariantsFromProteinsProteins
#' @description CodingVariantsFromProteinsProteins Class
#' @format An \code{R6Class} generator object
#' @field _id  character
#' @field coding_variant  \link{CodingVariantsFromProteinsProteinsCodingVariant}
#' @field proteins_proteins  \link{CodingVariantsFromProteinsProteinsProteinsProteins}
#' @field consensus_score  numeric
#' @field wt_consensus_score  numeric
#' @field log2FC  numeric
#' @field molecular_function  character
#' @field method  character
#' @field label  character
#' @field class  character
#' @field source  character
#' @field source_url  character
#' @field name  character
#' @field inverse_name  character
#' @field files_filesets  character
#' @field preferred_assay_titles  list(character) [optional]
#' @importFrom R6 R6Class
#' @importFrom jsonlite fromJSON toJSON
#' @export
CodingVariantsFromProteinsProteins <- R6::R6Class(
  "CodingVariantsFromProteinsProteins",
  public = list(
    `_id` = NULL,
    `coding_variant` = NULL,
    `proteins_proteins` = NULL,
    `consensus_score` = NULL,
    `wt_consensus_score` = NULL,
    `log2FC` = NULL,
    `molecular_function` = NULL,
    `method` = NULL,
    `label` = NULL,
    `class` = NULL,
    `source` = NULL,
    `source_url` = NULL,
    `name` = NULL,
    `inverse_name` = NULL,
    `files_filesets` = NULL,
    `preferred_assay_titles` = NULL,

    #' @description
    #' Initialize a new CodingVariantsFromProteinsProteins class.
    #'
    #' @param _id _id
    #' @param coding_variant coding_variant
    #' @param proteins_proteins proteins_proteins
    #' @param consensus_score consensus_score
    #' @param wt_consensus_score wt_consensus_score
    #' @param log2FC log2FC
    #' @param molecular_function molecular_function
    #' @param method method
    #' @param label label
    #' @param class class
    #' @param source source
    #' @param source_url source_url
    #' @param name name
    #' @param inverse_name inverse_name
    #' @param files_filesets files_filesets
    #' @param preferred_assay_titles preferred_assay_titles
    #' @param ... Other optional arguments.
    initialize = function(`_id`, `coding_variant`, `proteins_proteins`, `consensus_score`, `wt_consensus_score`, `log2FC`, `molecular_function`, `method`, `label`, `class`, `source`, `source_url`, `name`, `inverse_name`, `files_filesets`, `preferred_assay_titles` = NULL, ...) {
      if (!missing(`_id`)) {
        if (!(is.character(`_id`) && length(`_id`) == 1)) {
          stop(paste("Error! Invalid data for `_id`. Must be a string:", `_id`))
        }
        self$`_id` <- `_id`
      }
      if (!missing(`coding_variant`)) {
        stopifnot(R6::is.R6(`coding_variant`))
        self$`coding_variant` <- `coding_variant`
      }
      if (!missing(`proteins_proteins`)) {
        stopifnot(R6::is.R6(`proteins_proteins`))
        self$`proteins_proteins` <- `proteins_proteins`
      }
      if (!missing(`consensus_score`)) {
        self$`consensus_score` <- `consensus_score`
      }
      if (!missing(`wt_consensus_score`)) {
        self$`wt_consensus_score` <- `wt_consensus_score`
      }
      if (!missing(`log2FC`)) {
        self$`log2FC` <- `log2FC`
      }
      if (!missing(`molecular_function`)) {
        if (!(is.character(`molecular_function`) && length(`molecular_function`) == 1)) {
          stop(paste("Error! Invalid data for `molecular_function`. Must be a string:", `molecular_function`))
        }
        self$`molecular_function` <- `molecular_function`
      }
      if (!missing(`method`)) {
        if (!(is.character(`method`) && length(`method`) == 1)) {
          stop(paste("Error! Invalid data for `method`. Must be a string:", `method`))
        }
        self$`method` <- `method`
      }
      if (!missing(`label`)) {
        if (!(is.character(`label`) && length(`label`) == 1)) {
          stop(paste("Error! Invalid data for `label`. Must be a string:", `label`))
        }
        self$`label` <- `label`
      }
      if (!missing(`class`)) {
        if (!(is.character(`class`) && length(`class`) == 1)) {
          stop(paste("Error! Invalid data for `class`. Must be a string:", `class`))
        }
        self$`class` <- `class`
      }
      if (!missing(`source`)) {
        if (!(is.character(`source`) && length(`source`) == 1)) {
          stop(paste("Error! Invalid data for `source`. Must be a string:", `source`))
        }
        self$`source` <- `source`
      }
      if (!missing(`source_url`)) {
        if (!(is.character(`source_url`) && length(`source_url`) == 1)) {
          stop(paste("Error! Invalid data for `source_url`. Must be a string:", `source_url`))
        }
        self$`source_url` <- `source_url`
      }
      if (!missing(`name`)) {
        if (!(is.character(`name`) && length(`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", `name`))
        }
        self$`name` <- `name`
      }
      if (!missing(`inverse_name`)) {
        if (!(is.character(`inverse_name`) && length(`inverse_name`) == 1)) {
          stop(paste("Error! Invalid data for `inverse_name`. Must be a string:", `inverse_name`))
        }
        self$`inverse_name` <- `inverse_name`
      }
      if (!missing(`files_filesets`)) {
        if (!(is.character(`files_filesets`) && length(`files_filesets`) == 1)) {
          stop(paste("Error! Invalid data for `files_filesets`. Must be a string:", `files_filesets`))
        }
        self$`files_filesets` <- `files_filesets`
      }
      if (!is.null(`preferred_assay_titles`)) {
        stopifnot(is.vector(`preferred_assay_titles`), length(`preferred_assay_titles`) != 0)
        sapply(`preferred_assay_titles`, function(x) stopifnot(is.character(x)))
        self$`preferred_assay_titles` <- `preferred_assay_titles`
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
    #' @return CodingVariantsFromProteinsProteins as a base R list.
    #' @examples
    #' # convert array of CodingVariantsFromProteinsProteins (x) to a data frame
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
    #' Convert CodingVariantsFromProteinsProteins to a base R type
    #'
    #' @return A base R type, e.g. a list or numeric/character array.
    toSimpleType = function() {
      CodingVariantsFromProteinsProteinsObject <- list()
      if (!is.null(self$`_id`)) {
        CodingVariantsFromProteinsProteinsObject[["_id"]] <-
          self$`_id`
      }
      if (!is.null(self$`coding_variant`)) {
        CodingVariantsFromProteinsProteinsObject[["coding_variant"]] <-
          self$`coding_variant`$toSimpleType()
      }
      if (!is.null(self$`proteins_proteins`)) {
        CodingVariantsFromProteinsProteinsObject[["proteins_proteins"]] <-
          self$`proteins_proteins`$toSimpleType()
      }
      if (!is.null(self$`consensus_score`)) {
        CodingVariantsFromProteinsProteinsObject[["consensus_score"]] <-
          self$`consensus_score`
      }
      if (!is.null(self$`wt_consensus_score`)) {
        CodingVariantsFromProteinsProteinsObject[["wt_consensus_score"]] <-
          self$`wt_consensus_score`
      }
      if (!is.null(self$`log2FC`)) {
        CodingVariantsFromProteinsProteinsObject[["log2FC"]] <-
          self$`log2FC`
      }
      if (!is.null(self$`molecular_function`)) {
        CodingVariantsFromProteinsProteinsObject[["molecular_function"]] <-
          self$`molecular_function`
      }
      if (!is.null(self$`method`)) {
        CodingVariantsFromProteinsProteinsObject[["method"]] <-
          self$`method`
      }
      if (!is.null(self$`label`)) {
        CodingVariantsFromProteinsProteinsObject[["label"]] <-
          self$`label`
      }
      if (!is.null(self$`class`)) {
        CodingVariantsFromProteinsProteinsObject[["class"]] <-
          self$`class`
      }
      if (!is.null(self$`source`)) {
        CodingVariantsFromProteinsProteinsObject[["source"]] <-
          self$`source`
      }
      if (!is.null(self$`source_url`)) {
        CodingVariantsFromProteinsProteinsObject[["source_url"]] <-
          self$`source_url`
      }
      if (!is.null(self$`name`)) {
        CodingVariantsFromProteinsProteinsObject[["name"]] <-
          self$`name`
      }
      if (!is.null(self$`inverse_name`)) {
        CodingVariantsFromProteinsProteinsObject[["inverse_name"]] <-
          self$`inverse_name`
      }
      if (!is.null(self$`files_filesets`)) {
        CodingVariantsFromProteinsProteinsObject[["files_filesets"]] <-
          self$`files_filesets`
      }
      if (!is.null(self$`preferred_assay_titles`)) {
        CodingVariantsFromProteinsProteinsObject[["preferred_assay_titles"]] <-
          self$`preferred_assay_titles`
      }
      return(CodingVariantsFromProteinsProteinsObject)
    },

    #' @description
    #' Deserialize JSON string into an instance of CodingVariantsFromProteinsProteins
    #'
    #' @param input_json the JSON input
    #' @return the instance of CodingVariantsFromProteinsProteins
    fromJSON = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      if (!is.null(this_object$`_id`)) {
        self$`_id` <- this_object$`_id`
      }
      if (!is.null(this_object$`coding_variant`)) {
        `coding_variant_object` <- CodingVariantsFromProteinsProteinsCodingVariant$new()
        `coding_variant_object`$fromJSON(jsonlite::toJSON(this_object$`coding_variant`, auto_unbox = TRUE, digits = NA))
        self$`coding_variant` <- `coding_variant_object`
      }
      if (!is.null(this_object$`proteins_proteins`)) {
        `proteins_proteins_object` <- CodingVariantsFromProteinsProteinsProteinsProteins$new()
        `proteins_proteins_object`$fromJSON(jsonlite::toJSON(this_object$`proteins_proteins`, auto_unbox = TRUE, digits = NA))
        self$`proteins_proteins` <- `proteins_proteins_object`
      }
      if (!is.null(this_object$`consensus_score`)) {
        self$`consensus_score` <- this_object$`consensus_score`
      }
      if (!is.null(this_object$`wt_consensus_score`)) {
        self$`wt_consensus_score` <- this_object$`wt_consensus_score`
      }
      if (!is.null(this_object$`log2FC`)) {
        self$`log2FC` <- this_object$`log2FC`
      }
      if (!is.null(this_object$`molecular_function`)) {
        self$`molecular_function` <- this_object$`molecular_function`
      }
      if (!is.null(this_object$`method`)) {
        self$`method` <- this_object$`method`
      }
      if (!is.null(this_object$`label`)) {
        self$`label` <- this_object$`label`
      }
      if (!is.null(this_object$`class`)) {
        self$`class` <- this_object$`class`
      }
      if (!is.null(this_object$`source`)) {
        self$`source` <- this_object$`source`
      }
      if (!is.null(this_object$`source_url`)) {
        self$`source_url` <- this_object$`source_url`
      }
      if (!is.null(this_object$`name`)) {
        self$`name` <- this_object$`name`
      }
      if (!is.null(this_object$`inverse_name`)) {
        self$`inverse_name` <- this_object$`inverse_name`
      }
      if (!is.null(this_object$`files_filesets`)) {
        self$`files_filesets` <- this_object$`files_filesets`
      }
      if (!is.null(this_object$`preferred_assay_titles`)) {
        self$`preferred_assay_titles` <- ApiClient$new()$deserializeObj(this_object$`preferred_assay_titles`, "array[character]", loadNamespace("igvfcatalogclient"))
      }
      self
    },

    #' @description
    #' To JSON String
    #' 
    #' @param ... Parameters passed to `jsonlite::toJSON`
    #' @return CodingVariantsFromProteinsProteins in JSON format
    toJSONString = function(...) {
      simple <- self$toSimpleType()
      json <- jsonlite::toJSON(simple, auto_unbox = TRUE, digits = NA, ...)
      return(as.character(jsonlite::minify(json)))
    },

    #' @description
    #' Deserialize JSON string into an instance of CodingVariantsFromProteinsProteins
    #'
    #' @param input_json the JSON input
    #' @return the instance of CodingVariantsFromProteinsProteins
    fromJSONString = function(input_json) {
      this_object <- jsonlite::fromJSON(input_json)
      self$`_id` <- this_object$`_id`
      self$`coding_variant` <- CodingVariantsFromProteinsProteinsCodingVariant$new()$fromJSON(jsonlite::toJSON(this_object$`coding_variant`, auto_unbox = TRUE, digits = NA))
      self$`proteins_proteins` <- CodingVariantsFromProteinsProteinsProteinsProteins$new()$fromJSON(jsonlite::toJSON(this_object$`proteins_proteins`, auto_unbox = TRUE, digits = NA))
      self$`consensus_score` <- this_object$`consensus_score`
      self$`wt_consensus_score` <- this_object$`wt_consensus_score`
      self$`log2FC` <- this_object$`log2FC`
      self$`molecular_function` <- this_object$`molecular_function`
      self$`method` <- this_object$`method`
      self$`label` <- this_object$`label`
      self$`class` <- this_object$`class`
      self$`source` <- this_object$`source`
      self$`source_url` <- this_object$`source_url`
      self$`name` <- this_object$`name`
      self$`inverse_name` <- this_object$`inverse_name`
      self$`files_filesets` <- this_object$`files_filesets`
      self$`preferred_assay_titles` <- ApiClient$new()$deserializeObj(this_object$`preferred_assay_titles`, "array[character]", loadNamespace("igvfcatalogclient"))
      self
    },

    #' @description
    #' Validate JSON input with respect to CodingVariantsFromProteinsProteins and throw an exception if invalid
    #'
    #' @param input the JSON input
    validateJSON = function(input) {
      input_json <- jsonlite::fromJSON(input)
      # check the required field `_id`
      if (!is.null(input_json$`_id`)) {
        if (!(is.character(input_json$`_id`) && length(input_json$`_id`) == 1)) {
          stop(paste("Error! Invalid data for `_id`. Must be a string:", input_json$`_id`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `_id` is missing."))
      }
      # check the required field `coding_variant`
      if (!is.null(input_json$`coding_variant`)) {
        stopifnot(R6::is.R6(input_json$`coding_variant`))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `coding_variant` is missing."))
      }
      # check the required field `proteins_proteins`
      if (!is.null(input_json$`proteins_proteins`)) {
        stopifnot(R6::is.R6(input_json$`proteins_proteins`))
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `proteins_proteins` is missing."))
      }
      # check the required field `consensus_score`
      if (!is.null(input_json$`consensus_score`)) {
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `consensus_score` is missing."))
      }
      # check the required field `wt_consensus_score`
      if (!is.null(input_json$`wt_consensus_score`)) {
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `wt_consensus_score` is missing."))
      }
      # check the required field `log2FC`
      if (!is.null(input_json$`log2FC`)) {
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `log2FC` is missing."))
      }
      # check the required field `molecular_function`
      if (!is.null(input_json$`molecular_function`)) {
        if (!(is.character(input_json$`molecular_function`) && length(input_json$`molecular_function`) == 1)) {
          stop(paste("Error! Invalid data for `molecular_function`. Must be a string:", input_json$`molecular_function`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `molecular_function` is missing."))
      }
      # check the required field `method`
      if (!is.null(input_json$`method`)) {
        if (!(is.character(input_json$`method`) && length(input_json$`method`) == 1)) {
          stop(paste("Error! Invalid data for `method`. Must be a string:", input_json$`method`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `method` is missing."))
      }
      # check the required field `label`
      if (!is.null(input_json$`label`)) {
        if (!(is.character(input_json$`label`) && length(input_json$`label`) == 1)) {
          stop(paste("Error! Invalid data for `label`. Must be a string:", input_json$`label`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `label` is missing."))
      }
      # check the required field `class`
      if (!is.null(input_json$`class`)) {
        if (!(is.character(input_json$`class`) && length(input_json$`class`) == 1)) {
          stop(paste("Error! Invalid data for `class`. Must be a string:", input_json$`class`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `class` is missing."))
      }
      # check the required field `source`
      if (!is.null(input_json$`source`)) {
        if (!(is.character(input_json$`source`) && length(input_json$`source`) == 1)) {
          stop(paste("Error! Invalid data for `source`. Must be a string:", input_json$`source`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `source` is missing."))
      }
      # check the required field `source_url`
      if (!is.null(input_json$`source_url`)) {
        if (!(is.character(input_json$`source_url`) && length(input_json$`source_url`) == 1)) {
          stop(paste("Error! Invalid data for `source_url`. Must be a string:", input_json$`source_url`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `source_url` is missing."))
      }
      # check the required field `name`
      if (!is.null(input_json$`name`)) {
        if (!(is.character(input_json$`name`) && length(input_json$`name`) == 1)) {
          stop(paste("Error! Invalid data for `name`. Must be a string:", input_json$`name`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `name` is missing."))
      }
      # check the required field `inverse_name`
      if (!is.null(input_json$`inverse_name`)) {
        if (!(is.character(input_json$`inverse_name`) && length(input_json$`inverse_name`) == 1)) {
          stop(paste("Error! Invalid data for `inverse_name`. Must be a string:", input_json$`inverse_name`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `inverse_name` is missing."))
      }
      # check the required field `files_filesets`
      if (!is.null(input_json$`files_filesets`)) {
        if (!(is.character(input_json$`files_filesets`) && length(input_json$`files_filesets`) == 1)) {
          stop(paste("Error! Invalid data for `files_filesets`. Must be a string:", input_json$`files_filesets`))
        }
      } else {
        stop(paste("The JSON input `", input, "` is invalid for CodingVariantsFromProteinsProteins: the required field `files_filesets` is missing."))
      }
    },

    #' @description
    #' To string (JSON format)
    #'
    #' @return String representation of CodingVariantsFromProteinsProteins
    toString = function() {
      self$toJSONString()
    },

    #' @description
    #' Return true if the values in all fields are valid.
    #'
    #' @return true if the values in all fields are valid.
    isValid = function() {
      # check if the required `_id` is null
      if (is.null(self$`_id`)) {
        return(FALSE)
      }

      # check if the required `coding_variant` is null
      if (is.null(self$`coding_variant`)) {
        return(FALSE)
      }

      # check if the required `proteins_proteins` is null
      if (is.null(self$`proteins_proteins`)) {
        return(FALSE)
      }

      # check if the required `consensus_score` is null
      if (is.null(self$`consensus_score`)) {
        return(FALSE)
      }

      # check if the required `wt_consensus_score` is null
      if (is.null(self$`wt_consensus_score`)) {
        return(FALSE)
      }

      # check if the required `log2FC` is null
      if (is.null(self$`log2FC`)) {
        return(FALSE)
      }

      # check if the required `molecular_function` is null
      if (is.null(self$`molecular_function`)) {
        return(FALSE)
      }

      # check if the required `method` is null
      if (is.null(self$`method`)) {
        return(FALSE)
      }

      # check if the required `label` is null
      if (is.null(self$`label`)) {
        return(FALSE)
      }

      # check if the required `class` is null
      if (is.null(self$`class`)) {
        return(FALSE)
      }

      # check if the required `source` is null
      if (is.null(self$`source`)) {
        return(FALSE)
      }

      # check if the required `source_url` is null
      if (is.null(self$`source_url`)) {
        return(FALSE)
      }

      # check if the required `name` is null
      if (is.null(self$`name`)) {
        return(FALSE)
      }

      # check if the required `inverse_name` is null
      if (is.null(self$`inverse_name`)) {
        return(FALSE)
      }

      # check if the required `files_filesets` is null
      if (is.null(self$`files_filesets`)) {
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
      # check if the required `_id` is null
      if (is.null(self$`_id`)) {
        invalid_fields["_id"] <- "Non-nullable required field `_id` cannot be null."
      }

      # check if the required `coding_variant` is null
      if (is.null(self$`coding_variant`)) {
        invalid_fields["coding_variant"] <- "Non-nullable required field `coding_variant` cannot be null."
      }

      # check if the required `proteins_proteins` is null
      if (is.null(self$`proteins_proteins`)) {
        invalid_fields["proteins_proteins"] <- "Non-nullable required field `proteins_proteins` cannot be null."
      }

      # check if the required `consensus_score` is null
      if (is.null(self$`consensus_score`)) {
        invalid_fields["consensus_score"] <- "Non-nullable required field `consensus_score` cannot be null."
      }

      # check if the required `wt_consensus_score` is null
      if (is.null(self$`wt_consensus_score`)) {
        invalid_fields["wt_consensus_score"] <- "Non-nullable required field `wt_consensus_score` cannot be null."
      }

      # check if the required `log2FC` is null
      if (is.null(self$`log2FC`)) {
        invalid_fields["log2FC"] <- "Non-nullable required field `log2FC` cannot be null."
      }

      # check if the required `molecular_function` is null
      if (is.null(self$`molecular_function`)) {
        invalid_fields["molecular_function"] <- "Non-nullable required field `molecular_function` cannot be null."
      }

      # check if the required `method` is null
      if (is.null(self$`method`)) {
        invalid_fields["method"] <- "Non-nullable required field `method` cannot be null."
      }

      # check if the required `label` is null
      if (is.null(self$`label`)) {
        invalid_fields["label"] <- "Non-nullable required field `label` cannot be null."
      }

      # check if the required `class` is null
      if (is.null(self$`class`)) {
        invalid_fields["class"] <- "Non-nullable required field `class` cannot be null."
      }

      # check if the required `source` is null
      if (is.null(self$`source`)) {
        invalid_fields["source"] <- "Non-nullable required field `source` cannot be null."
      }

      # check if the required `source_url` is null
      if (is.null(self$`source_url`)) {
        invalid_fields["source_url"] <- "Non-nullable required field `source_url` cannot be null."
      }

      # check if the required `name` is null
      if (is.null(self$`name`)) {
        invalid_fields["name"] <- "Non-nullable required field `name` cannot be null."
      }

      # check if the required `inverse_name` is null
      if (is.null(self$`inverse_name`)) {
        invalid_fields["inverse_name"] <- "Non-nullable required field `inverse_name` cannot be null."
      }

      # check if the required `files_filesets` is null
      if (is.null(self$`files_filesets`)) {
        invalid_fields["files_filesets"] <- "Non-nullable required field `files_filesets` cannot be null."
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
# CodingVariantsFromProteinsProteins$unlock()
#
## Below is an example to define the print function
# CodingVariantsFromProteinsProteins$set("public", "print", function(...) {
#   print(jsonlite::prettify(self$toJSONString()))
#   invisible(self)
# })
## Uncomment below to lock the class to prevent modifications to the method or field
# CodingVariantsFromProteinsProteins$lock()

