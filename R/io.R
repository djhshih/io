#' A unified framework for input-output operations in R
#'
#' \code{io} provides \code{\link{qread}} for reading in data of various types
#' and \code{\link{qwrite}} for writing data to files of various types.
#' Input or output file types can be inferred from filename extensions or
#' specified explicity.
#' 
#' See \code{\link{qread_types}} and \code{\link{qwrite_types}} for a list of
#' supported data or file types.
#'
#' Both \code{\link{qread}} and \code{\link{qwrite}} can be readily extended
#' to support additional types by defining specific S3 methods.
#'
#' @docType package
#' @name io
NULL
