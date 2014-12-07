.infer_file_type <- function(filename) {
	type <- NULL;
	if (!inherits(filename, "filename")) {
		filename <- as.filename(filename);
	}
	if (!is.null(filename$ext)) {
		type <- filename$ext[length(filename$ext)];
	} else {
		# filename has no period: assume it points to a directory
		type <- "directory";
	}
	# `type` may remain NULL if extension is not available
	# or filename actually points to an open connection

	if (is.null(type)) NULL else tolower(type)
}

.is_compressed_file <- function(filename) {
	if (!inherits(filename, "filename")) {
		filename <- as.filename(filename);
	}
	ext <- filename$ext[length(filename$ext)];
	if (ext == "gz" || ext == "bz" || ext == "xz") {
		TRUE
	} else {
		FALSE
	}
}
