#' Initialize a plot device
#'
#' This funtion initializes a device for plotting to screen, a file, or both.
#'
#' To send the plot to screen, set \code{options(plot.device=NA)}.
#' Optionally, to print the plot on screen to a file, specify \code{file}.
#' The parameter \code{file} will be stored in the global option
#' \code{plot.file}, which will be used by \code{\link{end_plot}}.
#' 
#' To send the plot directly to a file, set global option \code{plot.device}
#' to a printing device.
#'
#' If \code{plot.device} is \code{NULL}, the correct printing device will be
#' inferred from the file extension.
#'
#' By default, all plots are sent to screen.
#' Graphical parameters including \code{width}, \code{height}, \code{res},
#' \code{units} are obtained from the global option \code{getOption("plot")}.
#'
#' @param file   filename
#' @param width  plot width [default: 5]
#' @param height  plot height [default: 5]
#' @param aspect.ratio  ratio of width to height
#' @param units  unit of plot dimension [default: "in"]
#' @param res    bitmap resolution, used only by bitmap formats [default: 300]
#' @param ...    other arguments passed to the plot device function
#' @export
#' @seealso \code{\link{end_plot}}
#'
#' @examples
#' \dontrun{
#' # Set device to pdf
#' # NB  Extensions of plot file name may need to be updated to reflect
#' #     file format
#' options(plot.device=pdf)
#'
#' # Plot to screen, then print to file (display will not be closed)
#' options(plot.device=NA)
#' init_plot("plot.png")
#' plot(1:10)
#' end_plot()
#'
#' # Plot directly to file (format is inferred)
#' options(plot.device=NULL)
#' init_plot("plot.pdf")
#' plot(1:10)
#' end_plot()
#' }
#'
init_plot <- function(
	file=NULL, width=NULL, height=NULL,
	aspect.ratio=NULL, units=NULL, res=NULL,
	...
) {

	# Set options
	device <- getOption("plot.device");
	opts <- getOption("plot");
	if (is.null(res)) res <- opts$res;
	if (is.null(units)) units <- opts$units;

	# Set dimensions
	if (is.null(aspect.ratio)) {
		# use default dimensions if not specified
		if (is.null(width)) width <- opts$width;
		if (is.null(height)) height <- opts$height;
	} else {
		# use one dimension and aspect ratio to complet specification
		if (is.null(height)) {
			if (is.null(width)) width <- opts$width;
			height <- width / aspect.ratio;
		} else if (is.null(width)) {
			if (is.null(height)) height <- opts$height;
			width <- height * aspect.ratio;
		}
	}

	# Convert filename::filename to character
	if (inherits(file, "filename")) file <- as.character(file);


	# Set up device
	if (is.null(device)) {
		# infer device from file extension
		if (!is.null(file)) {
			device <- .infer_device_type(.infer_file_type(file));
		} else {
			# no file is available: plot to screen instead
			device <- NA;
		}
	} else if (is.character(device)) {
		# device is refered to by character string
		device <- .infer_device_type(device);
	}

	if (is.function(device)) {
		if (
			# vector formats
			identical(device, pdf) ||
			identical(device, postscript) ||
			identical(device, cairo_pdf) ||
			identical(device, cairo_ps) ||
			identical(device, svg)
		) {
			# set oneflie=FALSE to facilitate embedded base plot in grid
			device(width=width, height=height, file=file, onefile=FALSE, ...);

		} else if (
			# bitmap formats
			identical(device, png) ||
			identical(device, jpeg) ||
			identical(device, bmp) ||
			identical(device, tiff)
		) {
			device(width=width, height=height, filename=file,
				units=units, res=res, ...);

		} else {
			# Assume device plots to screen (no file name will be passed)
			device(width=width, height=height, ...);
		}

		# Set plot.file to NULL to prevent dev.print
		options(plot.file=NULL);

	} else if (is.na(device)) {
		# Use default device (i.e. screen)
		dev.new(width=width, height=height, ...);
		# Store file in global option (possibly required for dev.print later)
		options(plot.file=file);

	} else {
		stop("Unknown plot output device type")
	}
}

#' Finalize a plot device
#' 
#' This function finalizes a plot device.
#'
#' If the plot was sent to screen, no action is taken if no \code{file}
#' was specified when \code{\link{init_plot}} was called or when
#' \code{end_plot} is called now. If \code{file} is available, the plot
#' will be printed to file and also remain on screen.
#'
#' If the plot was sent to a file, the device will be closed.
#'
#' @param ...   other arguments passed to \code{\link{dev.print}}
#' @export
#' @seealso \code{\link{init_plot}}
#'
end_plot <- function(...) {
	file <- getOption("plot.file");
	device <- getOption("plot.device");
	if (is.null(device) || is.function(device) || is.character(device)) {
		# Assume plot was sent to a file: close device
		# NB  Do not set plot.device option to a screen device!
		dev.off();
	} else if (is.na(device)) {
		# plot was possibly sent to screen
		if (!is.null(file)) {
			# plot.print is specified: print to file
			# infer file and device type from file extension
			dev.print(.infer_device_type(.infer_file_type(file)), file, ...);
		}
		# otherwise, leave device open and do nothing
	} else {
		stop("Unknown plot output device type")
	}

	invisible()
}

.infer_device_type <- function(name) {
	# standardize type names, as necessary
	name <- tolower(name);
	device.type <- switch(name,
		jpg = "jpeg",
		ps = "postscript",
		name
	);
	if (device.type %in%
		c(
			"pdf", "postscript", "cairo_pdf", "cairo_ps", "svg",
			"png", "jpeg", "bmp", "tiff"
		)
	) {
		# device type one of the known devices
		return( get(device.type) )
	} else {
		stop("Could not infer plot output device type")
	}
}
