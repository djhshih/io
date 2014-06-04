#' @export
qread.rds <- function(file, type, ...) {
	base::readRDS(file, ...)
}

#' @export
qwrite.rds <- function(x, file, type, ...) {
	base::saveRDS(x, file, ...)
}
