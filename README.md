# README #

`io` is an R package for reading and writing files in a unified way.
A number of file and data types and be read using `qread` and written using
`qwrite`.

### Dependencies ###

* R (>= 3.0)
* roxygen2 (>= 4.0, for building only)

### Build ###

Clone the repository, build the documentation with roxygen2, then install.

    $ git clone https://bitbucket.org/dshih/io.git
    $ cd filename
    $ R

    R> library(roxygen2);
    R> roxygenize();
    R> quit();

    $ R CMD INSTALL .

### Usage ###

See `?io`.

