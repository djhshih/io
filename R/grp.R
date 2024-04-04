#' @method qread grp
#' @export
qread.grp <- function(file, type, ...) {
	read.table(file, skip=2)[,1]
}

#' @method qwrite grp
#' @export
qwrite.grp <- function(x, file, type, ...) {
	stop("Not implemented")
}
