#' @method qread parquet
#' @export
qread.parquet <- function(file, type, ...) {
	.check_package("arrow");

	base::read_parquet(file, ...)
}

#' @method qwrite parquet
#' @export
qwrite.parquet <- function(x, file, type, ...) {
	.check_package("arrow");

	base::write_parquet(x, file, ...)
}

qread.pq <- qread.parquet;

qwrite.pq <- qwrite.parquet;

