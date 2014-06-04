#' @export
qread.tsv <- function(file, type, check.names=FALSE, ...) {
	read.table(file, header=TRUE, sep="\t", check.names=check.names, ...)
}

#' @export
qwrite.tsv <- function(x, file, type, quote=FALSE, ...) {
	write.table(x, file,
		quote=quote, sep="\t", row.names=FALSE, col.names=TRUE, ...)
}
