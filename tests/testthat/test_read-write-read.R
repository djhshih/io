# Do a read-write-read cycle tests on all test files

files <- list.files("data", pattern="test", full.names=TRUE);

## test for HDF5 file locking, disable if needed
if(!rhdf5::h5testFileLocking( tempdir() )) 
  rhdf5::h5disableFileLocking()

for (f in files) {
	fn <- as.filename(f);
	context(toupper(fn$ext));
	test_read_write_read(f);
}
