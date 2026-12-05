library(tree3d)

trees <- get_tree_data()
stopifnot(nrow(trees) > 0L, identical(get_tree_data("palm")$name, "palm"))
flat <- get_crown_file("palm", "low")
solid <- get_crown_file("oval", "low", solid = TRUE)
trunk <- get_trunk_file()
stopifnot(
  all(file.exists(c(flat, solid, trunk))), flat != solid,
  all(file.info(c(flat, solid, trunk))$size > 0L),
  inherits(try(get_crown_file("palm", solid = TRUE), silent = TRUE), "try-error")
)

mesh <- tree_mesh("oval", resolution = "low", tree_height = 4,
                  position = c(2, 0, 1), angle = 15)
stopifnot(length(mesh$shapes) >= 2L, all(vapply(mesh$shapes, is.list, logical(1))))
