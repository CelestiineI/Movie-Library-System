1.	Overview: 
This project involved the data cleaning, exploration, and visualization of the data using Python and R scripts; development was carried out in Jupyter Notebook and RStudio. The objectives were to enhance data readability, handle missing values, and prepare the dataset for effective visualization.

2.	Perquisites:  Python and RStudio installed

3.	Instructions: 
    (i)	On Jupyter (script): Current file path is described below, kindly take the described actions:
    •	file_path= r"C:\Users\HP\Downloads\Netflix_shows_movies.csv"
    •	Replace “C:\Users\HP\Downloads\Netflix_shows_movies.csv” with your prevailing file path 
    (ii)	On RStudio (script): Current file is loaded into the environment with code block below, kindly take actions described below.
    •	Affected block: df <- read.csv("C:/Users/HP/Downloads/Netflix_shows_movies.csv", stringsAsFactors = FALSE)
    •	Replace "C:/Users/HP/Downloads/Netflix_shows_movies.csv" with your prevailing file path

4.	Dataset Cleaning
Actions Taken in Excel (improved version of file attached in the package):
S/N	Action	Objective
    i)	  Re-sized column widths (auto)	Enhance readability and manual review
    ii)	  Wrapped text in all columns	Improve visibility of long text entries
    iii)	Centered and bolded title row	Enhance clarity and focus
    iv)	  Changed title row to Title Case (first letter in upper case) using =PROPER(cell)	Standardize header formatting
    v)	  Used Go To Special → Blanks to highlight missing values	Highlight cells with missing values (yellow fill, 0 added temporarily)

5.	Dataset Cleaning and Preparation Using Python (Pandas)
Initial Check for Missing Values:
import pandas as pd

# Load dataset
df = pd.read_csv('netflix_dataset.csv')

# Check missing values
print(df.isnull().sum())

Output from df.isnull().sum() and Action Taken:
Column	Missing Values	Action
Show_Id	          =>0	No action required
Type	0	          =>No action required
Title	0	          =>No action required
Director	1969	  =>Impute "Unknown"
Cast	570	        =>Impute "Unknown"
Country	476	      =>Impute "Unknown"
Date_Added	11	  =>Impute "Unknown"
Release_Year 0	  =>No action required
Rating	10	      =>Impute "Unknown"
Duration	0	      =>No action required
Listed_In	0	      =>No action required
Description	0	    =>No action required

Fill Missing Values with "Unknown":
df.fillna("Unknown", inplace=True)

6.	Data Cleaning and Preparation using R:
# Load packages
library(ggplot2)
library(dplyr)
library(tidyr)

# Load dataset
df <- read.csv("netflix_dataset.csv")

# Separate multi-genre entries
df_clean <- df %>%
  filter(Listed_In != "Unknown") %>%
  separate_rows(Listed_In, sep = ",\s*")

Create a Horizontal Bar Chart of Top 10 Genres with Increasing Color Intensity:

# Count and order genres
top_genres <- df_clean %>%
  count(Listed_In, sort = TRUE) %>%
  top_n(10, n)

# Plot
ggplot(top_genres, aes(x = reorder(Listed_In, n), y = n, fill = n)) +
  geom_bar(stat = "identity") +
  coord_flip() +
  labs(title = "Top 10 Netflix Genres",
       x = "Genre", y = "Number of Titles") +
  scale_fill_gradient(low = "#87CEEB", high = "#003366") +
  theme_minimal()

7.	Summary of Tools Used:
Tool	          =>Purpose
Excel	          =>Initial formatting and visual inspection
Python (Pandas)	=>Automated detection and imputation of missing values 
matplotlib 	    =>For creating standard plots
seaborn	        =>For enhanced statistical data visualization
R (ggplot2)	    =>Genre-based data transformation and bar chart visualization
R (dplyr)	      =>Data wrangling and filtering
R (tidyr)	      =>Splitting and reshaping genre data
R (stringr)	    =>Text parsing (e.g. separating genres by commas)


