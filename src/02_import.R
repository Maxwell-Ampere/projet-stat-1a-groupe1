bucket_name <- "donnees-insee"
file_path <- "diffusion/GEOGRAPHIE/2019/COG_COMMUNE.csv"

communes <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)

bucket_name2 <- "id3276" # mon identifiant Onyxia
file_path2 <- "diffusion/projet/input/loto_201911.zip" # là où on a mis les données sur Onyxia en début de TD

loto_raw <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path2,
  bucket = bucket_name2,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)