#' Data input
#'
#' This function reads a file in a specified format.
#'
#' If \code{type} is \code{NULL}, the file type is inferred from 
#' the file extension.
#' See \code{\link{qread_types}} for supported file or data types.
#' 
#' @param file  filename (character or \code{filename::filename})
#'              (for some types, a readable text-mode connection is
#'              also accepted)
#' @param type  data or file type
#' @param ...   other arguments passed to the underyling function
#' @return a data object (type depends on the underyling function)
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
#' the file extension. If \code{type} is \code{NA} or if no file extension is
#' available, \code{type} is inferred from \code{class(x)}.
#' See \code{\link{qwrite_types}} for supported file or data types.
#' 
#' @param x     data object to write
#' @param file  filename (character or \code{filename::filename})
#'              (for some types, a writable text-mode connection is
#'              also accepted)
#' @param type  data or file type
#' @param ...   other arguments passed to the underyling function
#' @return a data object (object type depends on the underyling function)
#' @export
#'
qwrite <- function(x, file, type=NULL, ...) {
	if (is.null(type)) {
		type <- .infer_filetype(file);
	}

	# Create a stub variable with the appropriate type
	# prioritize the class of the object to be written
	z <- NA;
	if (is.na(type) || is.null(type)) {
		class(z) <- class(x);
	} else {
		class(z) <- type;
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
	stop("File type is not specified and could not be inferred")
}

#' @export
qwrite.default <- function(x, file, type, ...) {
	stop("File type is not specified and could not be inferred")
}

.infer_filetype <- function(filename) {
	type <- NULL;
	if (inherits(filename, "filenamename")) {
		if (!is.null(filename$ext)) {
			type <- filename$ext;
		}
	} else if (is.character(filename)) {
		# Determine type from file extension
		parts <- strsplit(filename, ".", fixed=TRUE)[[1]];
		if (length(parts) > 1) {
			type <- parts[length(parts)];
		}
	}
	if (is.null(type)) NULL else tolower(type)
}
