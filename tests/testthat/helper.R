# read an input file, write it to a temporary file
# and test that the files are the same;
# write a data object to file, read it back in
# and test that the data objects are the same
test_read_write_read <- function(infile) {

	ext <- as.filename(infile)$ext;

	outfile <- tempfile("test-out", fileext=paste(".", ext, sep=""));

	# read-write-read cycle
	x <- qread(infile);
	qwrite(x, outfile);
	y <- qread(outfile);

	inlines <- readLines(infile);

	test_that("read-and-write does not change file", {
		outlines <- readLines(outfile);
		expect_equal(inlines, outlines);
	});

	test_that("write-and-read chain does not change data", {
		expect_equal(x, y);
	});

	test_that("read from text connection does not change context", {
		conn <- textConnection(inlines, "rt");
		z <- qread(conn, type=ext);
		close(conn);
		expect_equal(x, z);
	});

	test_that("write to text connection does not change content", {
		textlines <- character();
		conn <- textConnection("textlines", "wt", local=TRUE);
		# type has to be specified since c2 is a connection (no file extension!)
		qwrite(x, conn, type=ext);
		close(conn);
		expect_equal(inlines, textlines);
	});
}
