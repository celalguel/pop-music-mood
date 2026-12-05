# Is Pop Music Getting Sadder? 🎵

A small data analysis in R: How has the emotional tone of popular music changed between 1960 and 2019?

chart
ggsave("pop_music_mood.png", chart, width = 8, height = 6, dpi = 300)


## Research question

Spotify assigns every track a **valence** score (how positive it sounds, 0 = sad, 1 = happy) and an **energy** score (how intense and activating it is). These map closely onto the two core dimensions of emotion in Russell's circumplex model (1980): valence and arousal.

Question: Are songs getting sadder over the decades, and if so, are they also getting calmer?

## Data

- [Spotify dataset from TidyTuesday](https://github.com/rfordatascience/tidytuesday/tree/main/data/2020/2020-01-21) (January 2020), collected via the Spotify API
- 32,833 rows; **28,356 unique songs** after removing duplicates
- Analysed: **27,727 songs** released 1960–2019 (the 1950s had only 3 songs, the 2020s only January 2020)

## Results

| Decade | Songs | Valence | Energy |
|---|---|---|---|
| 1960s | 132 | 0.62 | 0.59 |
| 1970s | 783 | 0.61 | 0.64 |
| 1980s | 1,090 | 0.63 | 0.70 |
| 1990s | 2,081 | 0.60 | 0.67 |
| 2000s | 3,807 | 0.60 | 0.71 |
| 2010s | 19,834 | 0.47 | 0.70 |

- Valence drops from **0.60 (2000s) to 0.47 (2010s)**; Welch t-test p < .001, Cohen's d ≈ 0.56 (medium effect).
- **Energy stays the same**: songs are not getting calmer, they are energetic but less happy.
- The decline appears in **all six genres** (EDM, Latin, Pop, R&B, Rap, Rock), so it is not just a shift in genre mix.

## Limitations

- **Survivorship bias:** The songs come from current Spotify playlists, so older songs are mostly classics that people still listen to today. The data describe what we *now* listen to from each era, not necessarily all music of that time.
- Very unequal samples: over 70 % of the analysed songs are from the 2010s.
- Valence is an algorithmic score by Spotify, not a measured emotion of listeners.

## Related research

The finding is consistent with earlier work:
- Interiano et al. (2018), *Royal Society Open Science*: in 500,000 UK songs (1985–2015), "happiness" declines while "sadness" rises.
- Brand, Acerbi & Mesoudi (2023), *Evolutionary Human Sciences*: over 50 years, song lyrics contain more negative and fewer positive emotion words.

## Reproduce

1. Install R and RStudio
2. Open and run `analysis.R` (data are loaded directly from the web)

Packages: `tidyverse`, `effectsize`

