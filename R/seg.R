#' @method qread seg
#' @export
qread.seg <- function(file, type, ...) {
	header <- scan(file, character(), nlines=1, comment.char="#", quiet=TRUE);
	# assume first four columns are:
	# name (character), chromosome (character), start (integer), end (integer)
	read.table(file, sep="\t", header=TRUE,
		colClasses=c("character", "character", "integer", "integer",
			rep("numeric", length(header)-4)), ...)
}

#' @method qwrite seg
#' @export
qwrite.seg <- function(x, file, type, ...) {
	if (!is.data.frame(x)) {
		stop("x must be a data.frame");
	}
	write.table(x, file, sep="\t", row.names=FALSE, col.names=TRUE,
		quote=FALSE, na="")
}
