#' @export
qread.numeric <- qread.character <- qread.vector <- function(
	file, type, column=1, ...
) {
	read.table(file, header=FALSE, ...)[,column]
}

#' @export
qwrite.numeric <- qwrite.character <- qwrite.vector <- function(
	x, file, type, column=1, ...
) {
	# Select column of matrix or data.frame if x is either of these types
	if (!is.null(ncol(x))) {
		x <- x[,column];
	}
	# Verify that x is now a vector
	if (!is.vector(x)) {
		stop("`x` must be a vector, matrix, data.frame, or a column-subsettable data type")
	}
	write.table(x, file, quote=FALSE, row.names=FALSE, col.names=FALSE)
}

#' @export
qread.vtr <- function(file, type, ...) {
	qread.vector(file)
}

#' @export
qwrite.vtr <- function(x, file, type, ...) {
	qwrite.vector(x, file)
}

#' @export
qread.numeric <- qread.vector;

#' @export
qwrite.numeric <- qwrite.vector;

#' @export
qread.integer <- qread.vector;

#' @export
qwrite.integer <- qwrite.vector;

#' @export
qread.single <- qread.vector;

#' @export
qwrite.single <- qwrite.vector;

#' @export
qread.double <- qread.vector;

#' @export
qwrite.double <- qwrite.vector;

#' @export
qread.character <- qread.vector;

#' @export
qwrite.character <- qwrite.vector;

