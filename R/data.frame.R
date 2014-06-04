
#' @export
qread.data.frame <- function(
	file, type, header=TRUE, sep="\t", check.names=TRUE, row.names=1, ...
) {
	read.table(file,
		header=header, sep=sep, check.names=check.names, row.names=row.names, ...)
}

#' @export
qwrite.data.frame <- function(
	x, file, type, quote=TRUE, sep="\t", row.names=TRUE, col.names=NA, ...
) {
	write.table(x, file,
		quote=quote, sep=sep, row.names=row.names, col.names=col.names, ...)
}

#' @export
qread.dfm <- function(file, type, ...) {
	qread.data.frame(file)
}

#' @export
qwrite.dfm <- function(x, file, type, ...) {
	qwrite.data.frame(x, file)
}

