loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)

loto$jour_de_tirage <- stringr::str_trim(loto$jour_de_tirage)

loto <- loto[,!names(loto) %in% c("date_de_forclusion", "numero_7", "devise", "...50", "nombre_de_codes_gagnants", "rapport_codes_gagnants", "codes_gagnants", "boule_1_second_tirage", "boule_2_second_tirage", "boule_3_second_tirage", "boule_4_second_tirage", "boule_5_second_tirage", "promotion_second_tirage", "combinaison_gagnant_second_tirage_en_ordre_croissant", "nombre_de_gagnant_au_rang_1_second_tirage", "rapport_du_rang1_second_tirage", "nombre_de_gagnant_au_rang_2_second_tirage", "rapport_du_rang2_second_tirage", "nombre_de_gagnant_au_rang_3_second_tirage", "rapport_du_rang3_second_tirage", "nombre_de_gagnant_au_rang_4_second_tirage", "rapport_du_rang4_second_tirage")]

aws.s3::s3write_using(
  loto,
  FUN = readr::write_csv,
  object = "projet-stat-1a-groupe1/src/loto.csv",
  bucket = "id3276",
  opts = list("region" = "")
)

numeros <- loto |>
  tidyr::pivot_longer(
    cols = starts_with("boule_"),
    values_to = "numero"
  ) |>
  group_by(numero) |>
  summarise(
    nombre_sorties = n(),
    derniere_sortie = max(date_de_tirage)
  )

numeros |>
  arrange(derniere_sortie)