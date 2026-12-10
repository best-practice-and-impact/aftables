#' Insert 'create_aftable' template
#'
#' Insert at the cursor a template for \code{\link{create_aftable}} from the
#' 'aftables' package, pre-filled with demo data.
#'
#' @return Empty list. Function is used for side effect.
#'
#' @export
at_template_aftable <- function() {
  rstudioapi::insertText(string_create_aftable())
}

#' Insert full 'aftables' template workflow
#'
#' Insert at the cursor (a) demo templates for cover, contents and notes
#' tables, and (b) a call to \code{\link{create_aftable}} pre-filled with
#' demo data.
#'
#' @return Empty list. Function is used for side effect.
#'
#' @export
at_template_workflow <- function() {
  rstudioapi::insertText(
    paste0(
      "# Prepare tables of information",
      "\n\n",
      string_tables(),
      "\n\n",
      "# Optionally, apply helper functions as needed",
      "\n\n",
      string_helper_functions(),
      "\n\n",
      "# Create new aftable",
      "\n\n",
      string_create_aftable(),
      "\n\n",
      "# Generate workbook from aftable",
      "\n\n",
      "my_wb <- aftables::generate_workbook(",
      "\n  my_aftable,",
      '\n  author = "Example author",',
      '\n  title = "Example workbook",',
      '\n  keywords = c("keyword1", "keyword2", "keyword3")',
      "\n)",
      "\n\n",
      "# Create output",
      "\n\n",
      "openxlsx2::wb_open(my_wb)  # open temp copy",
      "\n\n",
      'openxlsx2::wb_save(my_wb, "example.xlsx")  # change save location'
    )
  )
}

#' A String Containing Code to Prepare Tables for an 'aftables' Object
#' @noRd
string_tables <- function() {
  'cover_list <- list(
  "Section 1" = c("First row of Section 1.", "Second row of Section 1."),
  "Section 2" = "The only row of Section 2.",
  "Section 3" = c(
    "[Website](https://best-practice-and-impact.github.io/aftables/)",
    "[Email address](mailto:fake.address@aftables.com)"
  )
)

contents_df <- data.frame(
  "Sheet name" = c("Notes", "Table 1", "Table 2"),
  "Sheet title" = c(
    "Notes used in this workbook",
    "First Example Sheet",
    "Second Example Sheet"
  ),
  check.names = FALSE
)

notes_df <- data.frame(
  "Note number" = paste("[note ", 1:2, "]"),
  "Note text" = c("First note.", "Second note."),
  check.names = FALSE
)

table_1_df <- data.frame(
  Date = 2001:2010,
  Category = LETTERS[1:10],
  Numeric = 1:10,
  "Numeric suppressed" = c(1:4, "[c]", 6:9, "[x]"),
  "Numeric thousands" = abs(round(rnorm(10), 4) * 1e5),
  "Numeric decimal" = abs(round(rnorm(10), 5)),
  "Long name that means that the column width needs to be widened" = 1:10,
  Notes = c("[note 1]", rep(NA_character_, 4), "[note 2]", rep(NA_character_, 4)),
  check.names = FALSE
)

table_2_df <- data.frame(Category = LETTERS[1:10], Numeric = 1:10)'
}

#' A String Containing Code with examples of helper functions
#' @noRd

string_helper_functions <- function() {
  '# set left alignment, overriding default right alignment of numbers
# also shrink column width to 10, overriding default width of 16
table_1_df <-
  column_formatter(
    table = table_1_df,
    columns = "Numeric",
    alignment = "left",
    width = 10
  )

# remove thousand separators from a numeric column containing calendar years
table_1_df <-
  number_formatter(
    table = table_1_df,
    columns = "Date",
    thousand_separators = FALSE
  )

# limit the number of decimal places to 2 for high precision numbers
table_1_df <-
  number_formatter(
    table = table_1_df,
    columns = "Numeric decimal",
    decimal_places = 2
  )

# Helper function changes to column widths, column alignments, and number
# formatting are not applied to the data tables in R. They will only be visible
# when opening the spreadsheet created by the aftables::generate_workbook()
# function.'
}

#' A String Containing Code to Generate an 'aftables' Object
#' @noRd
string_create_aftable <- function() {
  'my_aftable <-
  aftables::create_aftable(
    tab_titles = c("Cover", "Contents", "Notes", "Table_1", "Table_2"),
    sheet_types = c("cover", "contents", "notes", "tables", "tables"),
    sheet_titles = c(
      "The \'aftables\' Demo Workbook",
      "Table of contents",
      "Notes",
      "Table 1: First Example Sheet",
      "Table 2: Second Example Sheet"
    ),
    blank_cells = c(
      rep(NA_character_, 3),
      "Blank cells indicate that there\'s no note in that row.",
      NA_character_
    ),
    custom_rows = list(
      NA_character_,
      "A custom row in the Contents sheet.",
      NA_character_,
      c(
        "First custom row for Table 1.",
        "A second custom row [with a hyperlink.](https://best-practice-and-impact.github.io/aftables/)"
      ),
      "A custom row for Table 2"
    ),
    sources = list(
      NA_character_,
      NA_character_,
      NA_character_,
      c(
        "[The Source Material, 2024](https://best-practice-and-impact.github.io/aftables/)",
        "[A second source, 2026](https://github.com/best-practice-and-impact/aftables)"
      ),
     "The Source Material, 2024."
  ),
    tables = list(cover_list, contents_df, notes_df, table_1_df, table_2_df)
  )'
}
