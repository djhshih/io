#' @method qread rds
#' @export
qread.rds <- function(file, type, ...) {
	base::readRDS(file, ...)
}

#' @method qwrite rds
#' @param deref  whether to deference data links in DelayedMatrix
#' @export
qwrite.rds <- function(x, file, type, deref=TRUE, ...) {

	if (deref) {
		# SummarizedExperiment (e.g. SingleCellExperiment)
		# can save the assay as a DelayedMatrix;
		# therefore, we need to convert it to dgCMatrix before saving to disk
		if (is(x, "SummarizedExperiment")) {
			.check_package("SummarizedExperiment")
			if (is(assay(x), "DelayedMatrix")) {
				assay(x) <- as(assay(x), "dgCMatrix");
			}
		}
	}

	base::saveRDS(x, file, ...)
}
