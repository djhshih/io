#' @export
qread.hdf5 <- function(file, type, name="data", ...) {
	require(rhdf5);

	h5read(file, name, ...)	
}

#' @export
qwrite.h5 <- qwrite.hdf5 <- function(x, file, type, name="data", ...) {
	require(rhdf5);

	if (is.character(file) && !file.exists(file)) {
		h5createFile(file);
	}

	h5write(x, file, name, ...)	
}

#' @export
qread.h5 <- qread.hdf5;

#' @export
qwrite.h5 <- qwrite.hdf5;
