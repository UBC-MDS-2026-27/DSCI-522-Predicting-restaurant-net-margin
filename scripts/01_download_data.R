
# 01_download_data.R
#
# Purpose:
# Download the Global Food Delivery Restaurant Market 2026
# dataset from Kaggle and save the original CSV file.
#
# Arguments:
# --url: URL of the Kaggle dataset ZIP file.
# --output: Destination path for the downloaded CSV file.
# --overwrite: Optional; replace the file if it exists.

"Usage:
  01_download_data.R --url=<url> --output=<file> [--overwrite]

Options:
  --url=<url>      URL of the Kaggle dataset ZIP archive.
  --output=<file>  Output path for the raw CSV file.
  --overwrite      Overwrite the existing output file.
" -> doc

# Parse command-line arguments
args <- docopt::docopt(doc)

url <- args$url
output_file <- args$output

# Create the output directory if necessary
dir.create(
  dirname(output_file),
  recursive = TRUE,
  showWarnings = FALSE
)

# Skip downloading if the file already exists
if (file.exists(output_file) && !args$overwrite) {
  
  message("File already exists: ", output_file)
  message("Use --overwrite to download it again.")
  
} else {
  
  # Create temporary locations for the download
  zip_file <- tempfile(fileext = ".zip")
  extract_dir <- tempfile(pattern = "kaggle_")
  
  dir.create(extract_dir)
  
  # Download the ZIP file
  message("Downloading dataset from Kaggle...")
  
  download.file(
    url = url,
    destfile = zip_file,
    mode = "wb"
  )
  
  # Extract the downloaded archive
  unzip(zip_file, exdir = extract_dir)
  
  # Find the expected CSV file
  csv_files <- list.files(
    extract_dir,
    pattern = "\\.csv$",
    recursive = TRUE,
    full.names = TRUE,
    ignore.case = TRUE
  )
  
  matching_files <- csv_files[
    basename(csv_files) == basename(output_file)
  ]
  
  if (length(matching_files) != 1) {
    stop("Expected CSV file not found in downloaded archive.")
  }
  
  # Save the original CSV to the requested location
  copied <- file.copy(
    from = matching_files[1],
    to = output_file,
    overwrite = TRUE
  )
  
  if (!copied) {
    stop("Failed to save the CSV file.")
  }
  
  # Remove temporary files
  unlink(zip_file)
  unlink(extract_dir, recursive = TRUE)
  
  message("Dataset successfully saved to: ", output_file)
}

