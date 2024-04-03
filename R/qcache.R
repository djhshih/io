#' Cached data
#'
#' If the data does not already exist as a file,
#' evaluate an expression to generate the data and save it to file.
#'
#' @param expr   expression for generating data
#' @param file   filename
#' @param cache  whether to cache the result
#' @param mkpath   whether to create parent directories
#'                 (if they do not already exists)
#' @param verbose whether to output message
#' @export
#' @return a data object (object type depends on the expression
#' @import filenamer
#'
#' @examples
#' \dontrun{
#'
#' qcache(
#'   {
#'     data(cars)
#'     with(cars, dist / speed)
#'   },
#'   file = "times.vtr"
#' )
#'
#' }
qcache <- function(expr, file, cache=getOption("cache"), mkpath=TRUE, verbose=TRUE) {
	if (is.null(cache)) cache <- TRUE;
	filename <- file;

	# Convert filenamer::filename to character
	if (is.filename(file)) file <- as.character(file, simplify=TRUE);

	if (cache && file.exists(file)) {
		x <- qread(file);
		if (verbose) {
			message("Using cached data from ", as.character(filename));
		}
	} else {
		x <- eval(substitute(expr), parent.frame(), parent.frame());
		qwrite(x, filename);
	}

	x
}
