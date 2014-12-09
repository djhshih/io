context("CSV");

test_that("CSV read-write", {

	t1 <- readLines("data/test.csv");
	t2 <- character();

	x <- qread("data/test.csv");
	c2 <- textConnection("t2", "wt", local=TRUE);
	# type has to be specified since c2 is a connection (no file extension!)
	qwrite(x, c2, type="csv");
	close(c2);

	expect_equal(t1, t2);

});
