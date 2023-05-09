#' @method qread rds
#' @export
qread.rds <- function(file, type, ...) {
	base::readRDS(file, ...)
}

#' @method qwrite rds
#' @export
qwrite.rds <- function(x, file, type, serialize=TRUE, ...) {

	if (serialize) {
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
