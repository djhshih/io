#' Data input
#'
#' This function reads a file in a specified format.
#'
#' If \code{type} is \code{NULL}, the file type is inferred from 
#' the file extension.
#' See \code{\link{qread_types}} for supported file or data types.
#' 
#' @param file  filename (character or \code{filename::filename}),
#'              a readable text-mode connection (for some types),
#'              or path to existing directory
#' @param type  data or file type
#' @param ...   other arguments passed to the underlying function
#' @return a data object (type depends on the underlying function)
#' @export
#'
qread <- function(file, type=NULL, ...) {
	if (is.null(type)) {
		type <- .infer_filetype(file);
	}

	# Create a stub variable with the appropriate type
	z <- NA;
	class(z) <- type;

	UseMethod("qread", z)
}

#' Data output
#'
#' This function writes an object to file in a specified format.
#'
#' If \code{type} is \code{NULL}, the file type is inferred from 
#' the file extension. If \code{type} is \code{NA} or if the file extension is
#' unavailable or unknown, \code{type} is inferred from \code{class(x)}.
#' See \code{\link{qwrite_types}} for supported file or data types.
#' 
#' @param x     data object to write
#' @param file  filename (character or \code{filename::filename}),
#'              a readable text-mode connection (for some types),
#'              or path to existing directory
#' @param type  data or file type
#' @param ...   other arguments passed to the underlying function
#' @return a data object (object type depends on the underlying function)
#' @export
#'
qwrite <- function(x, file, type=NULL, ...) {
	if (is.null(type)) {
		type <- .infer_filetype(file);
	}

	# Create a stub variable with the appropriate type
	# prioritize the class of the object to be written
	z <- NA;
	if (is.null(type) || is.na(type)) {
		class(z) <- class(x);
	} else {
		# use specified/inferred type, with `class(x)` as fallback
		# this allows one to write object in its native text format while
		# using a generic extension (e.g. txt)
		class(z) <- c(type, class(x));
	}

	UseMethod("qwrite", z)
}

#' Supported input data or file types
#'
#' This function returns the supported input data or file types.
#'
#' @export
#'
qread_types <- function() {
	sub("^qread\\.", "", as.character(methods(qread)))
}

#' Supported output data or file types
#'
#' This function returns the supported output data or file types.
#'
#' @export
#'
qwrite_types <- function() {
	sub("^qwrite\\.", "", as.character(methods(qwrite)))
}

#' @export
qread.default <- function(file, type, ...) {
	.qio_error(file, type)
}

#' @export
qwrite.default <- function(x, file, type, ...) {
	.qio_error(file, type)
}

.qio_error <- function(file, type) {
	if (missing(type)) {
		stop("File type is not specified and could not be inferred from file: ",
			as.character(file));
	} else {
		stop(sprintf("File type `%s` is not supported", type));
	}
}

.infer_filetype <- function(filename) {
	type <- NULL;
	if (inherits(filename, "filename")) {
		if (!is.null(filename$ext)) {
			type <- filename$ext[length(filename$ext)];
		}
	} else if (is.character(filename)) {
		# Strip possible leading periods
		path <- sub("^\\.+", "", filename);
		# Determine type from file extension
		parts <- strsplit(path, ".", fixed=TRUE)[[1]];
		if (length(parts) > 1) {
			type <- parts[length(parts)];
		} else {
			# filename has no period: assume it points to a directory
			type <- "directory";
		}
	}

	if (is.null(type)) NULL else tolower(type)
}
