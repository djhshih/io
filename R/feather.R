#' @method qread feather
#' @export
qread.feather <- function(file, type, ...) {
	.check_package("arrow");

	base::read_feather(file, ...)
}

#' @method qwrite feather
#' @export
qwrite.feather <- function(x, file, type, ...) {
	.check_package("arrow");

	base::write_feather(x, file, ...)
}

qread.fr <- qread.feather;

qwrite.fr <- qwrite.feather;

