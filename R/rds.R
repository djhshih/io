#' @method qread rds
#' @export
qread.rds <- function(file, type, ...) {
	base::readRDS(file, ...)
}

#' Write to RDS file
#'
#' @method qwrite rds
#' @param x     data object to write
#' @param file  filename (character or \code{filenamer::filename}),
#'              a readable text-mode connection (for some types),
#'              or path to existing directory
#' @param type  data or file type
#' @param deref whether to deference data links in DelayedMatrix
#' @param ...   other arguments passed to \code{saveRDS}
#' @export
qwrite.rds <- function(x, file, type, deref=TRUE, ...) {

	if (deref) {
		# SummarizedExperiment (e.g. SingleCellExperiment)
		# can save the assay as a DelayedMatrix;
		# therefore, we need to convert it to dgCMatrix before saving to disk
		if (is(x, "SummarizedExperiment")) {
			.check_package("SummarizedExperiment")
			if (is(SummarizedExperiment::assay(x), "DelayedMatrix")) {
				SummarizedExperiment::assay(x) <- as(SummarizedExperiment::assay(x), "dgCMatrix");
			}
		}
	}

	base::saveRDS(x, file, ...)
}
