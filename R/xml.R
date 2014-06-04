#' @export
qread.xml <- function(file, type, ...) {
	require(XML);
	xmlParse(file, ...)
}

#' @export
qwrite.xml <- function(x, file, type, ...) {
	require(XML);
	saveXML(x, file, ...)
}
