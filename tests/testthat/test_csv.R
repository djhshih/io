context("CSV");

test_that("CSV file (in standard format) is not changed after read-write", {
	#t1 <- NULL;
	t2 <- character();

	#ans <- readLines("data/test.csv");
	#c1 <- textConnection("t1", "wt");	
	#writeLines(ans, c1);
	#close(c1);

	t1 <- readLines("data/test.csv");

	x <- qread("data/test.csv");
	c2 <- textConnection("t2", "wt", local=TRUE);
	qwrite(x, c2, type="csv");
	close(c2);

	expect_equal(t1, t2);

});
