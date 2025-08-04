#Load the file
df <- read.csv("C:/Users/HP/Downloads/Netflix_shows_movies.csv", stringsAsFactors = FALSE)  

#Preview dataset 
head(df$Listed_In)

#Load required libraries
library(dplyr)
library(tidyr)
library(ggplot2)
library(stringr)

#Drop rows with missing values
df_genres<-df %>%
  filter(!is.na(Listed_In))

#Separate each genre into its own row for accurate visualization
df_genres <- df_genres %>%
  mutate(Genre = str_split(Listed_In, ",\\s*")) %>%
  unnest(Genre)

#Count the 10 most frequent genres
top_genres <- df_genres %>%
  count(Genre, sort = TRUE) %>%
  slice_head(n = 10)

# Plot using ggplot2
ggplot(top_genres, aes(x = reorder(Genre, n), y = n, fill = n)) +
  geom_col() +
  coord_flip() +  # Horizontal bars
  scale_fill_gradient(low = "lightblue", high = "darkblue") +  # Gradient fill
  labs(title = "Top 10 Most Watched Genres",
       x = "Genre",
       y = "Number of Titles") +
  theme_minimal() +
  theme(legend.position = "none")
