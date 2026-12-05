# =============================================================
# Is Pop Music Getting Sadder?
# Emotional tone (valence) of ~28,000 Spotify songs, 1960–2019
#
# Author: Celal
# Data: TidyTuesday 2020-01-21 (Spotify API via spotifyr)
# =============================================================

# Packages ----------------------------------------------------
# Install once:
# install.packages(c("tidyverse", "effectsize"))

library(tidyverse)
library(effectsize)


# 1. Load data ------------------------------------------------
url <- "https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2020/2020-01-21/spotify_songs.csv"
songs <- read_csv(url)

glimpse(songs)              # 32,833 rows, 23 variables
summary(songs$valence)      # valence: 0 = sad, 1 = happy


# 2. Clean ----------------------------------------------------
# Many songs appear in several playlists -> count each song once.
# Release dates are sometimes "2019-06-14", sometimes just "2019" -> extract the year.
songs_clean <- songs %>%
  distinct(track_id, .keep_all = TRUE) %>%
  mutate(
    year   = as.numeric(str_sub(track_album_release_date, 1, 4)),
    decade = floor(year / 10) * 10
  )

nrow(songs_clean)            # 28,356 songs
count(songs_clean, decade)   # 1950s: only 3 songs, 2020s: only Jan 2020

# Keep only complete decades with enough songs
songs_analysis <- songs_clean %>%
  filter(year >= 1960, year <= 2019)   # 27,727 songs


# 3. Mood by decade -------------------------------------------
mood <- songs_analysis %>%
  group_by(decade) %>%
  summarise(
    n       = n(),
    valence = mean(valence),
    energy  = mean(energy)
  )

mood


# 4. Statistics: 2000s vs. 2010s ------------------------------
comparison <- songs_analysis %>%
  filter(decade %in% c(2000, 2010))

t.test(valence ~ decade, data = comparison)
cohens_d(valence ~ decade, data = comparison)   # d ≈ 0.56, medium effect

# Robustness check: is it just a shift in genres?
# -> No, valence drops in all six genres.
songs_analysis %>%
  group_by(decade, playlist_genre) %>%
  summarise(valence = mean(valence), .groups = "drop") %>%
  pivot_wider(names_from = playlist_genre, values_from = valence)


# 5. Chart ----------------------------------------------------
chart <- mood %>%
  pivot_longer(c(valence, energy), names_to = "feature", values_to = "value") %>%
  ggplot(aes(x = decade, y = value, color = feature)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 3) +
  scale_y_continuous(limits = c(0, 1)) +
  scale_x_continuous(breaks = seq(1960, 2010, 10),
                     labels = paste0(seq(1960, 2010, 10), "s")) +
  scale_color_manual(
    values = c(energy = "grey60", valence = "steelblue"),
    labels = c(energy = "Energy", valence = "Valence (happiness)")
  ) +
  labs(
    title    = "Pop music: still energetic, but less happy",
    subtitle = "Average scores of 27,727 Spotify songs by release decade",
    x = NULL, y = NULL, color = NULL,
    caption  = "Data: Spotify API via TidyTuesday (2020) | Analysis: Celal"
  ) +
  theme_minimal(base_size = 14) +
  theme(legend.position = "top")

chart
ggsave("pop_music_mood.png", chart, width = 8, height = 6, dpi = 300)
