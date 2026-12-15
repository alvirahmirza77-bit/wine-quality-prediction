#DATA PREPROCESSING

wine<-read.csv("data/winequality-red.csv", sep=";")

head(wine)
dim(wine)
names(wine)
str(wine)
summary(wine)
if (interactive()) View(wine)

#CHECKING FOR MISSING VALUES

colSums(is.na(wine))
sum(is.na(wine))
sum(duplicated(wine))
head(wine[duplicated(wine),])

#CLEANING THE DATASET


library(dplyr)

wine_clean<-wine%>%
  mutate(
    quality_category=if_else(
      quality>=7,
      "Higher Quality",
      "Lower Quality"
    )
  )

head(wine_clean)
table(wine_clean$quality_category)

write.csv(
  wine_clean,
  "data/wine_clean.csv",
  row.names=FALSE
)
dim(wine_clean)

#STATISTICAL ANALYSIS

quality_stats<-wine_clean%>%
  group_by(quality)%>%
  summarise(
    count=n(),
    avg_alcohol=mean(alcohol),
    avg_volatile_acidity=mean(volatile.acidity),
    avg_fixed_acidity=mean(fixed.acidity),
    avg_citric_acid=mean(citric.acid),
    avg_sulphates=mean(sulphates),
    avg_density=mean(density),
    avg_pH=mean(pH),
    .groups="drop"
  )
print(quality_stats)

#DESCRIPTIVE STATISTICS

mean(wine_clean$alcohol)
median(wine_clean$alcohol)
sd(wine_clean$alcohol)
min(wine_clean$alcohol)
max(wine_clean$alcohol)

descriptive_stats<-wine_clean%>%
  summarise(
    across(
      where(is.numeric),
      list(
        Mean=mean,
        Median=median,
        SD=sd,
        Minimum=min,
        Maximum=max
      )
    )
  )
print(descriptive_stats)

write.csv(
  quality_stats,
  "results/quality_statistics.csv",
  row.names=FALSE
)
write.csv(
  descriptive_stats,
  "results/descriptive_statistics.csv",
  row.names=FALSE
)

#WINES WITH ALCOHOL GREATER THAN 12%

high_alcohol_wines<-wine_clean %>%
  filter(alcohol>12)

head(high_alcohol_wines)

#SPECIFIC CHEMICAL PROPERTIES
selected_properties<-wine_clean %>%
  select(
    alcohol,
    volatile.acidity,
    sulphates,
    density,
    quality
  )
head(selected_properties)

#HIGHEST RATED WINES

highest_rated_wines<-wine_clean %>%
  arrange(desc(quality))

head(highest_rated_wines)

#WINES WITH HIGH ALCOHOL AND HIGH QUALITY

high_quality_alcohol<-wine_clean %>%
  filter(
    quality>=7,
    alcohol>12
  ) %>%
  select(
    alcohol,
    volatile.acidity,
    sulphates,
    quality
  ) %>%
arrange(desc(quality), desc(alcohol))

head(high_quality_alcohol)

#COMPARING HIGH & LOW QUALITY WINES

category_stats<-wine_clean %>%
  group_by(quality_category) %>%
  summarise(
    number_of_wines= n(),
    average_alcohol= mean(alcohol),
    average_volatile_acidicty= mean(volatile.acidity),
    average_sulphates= mean(sulphates),
    average_density= mean(density),
    average_pH= mean(pH),
    .groups="drop"
  )
print(category_stats)

write.csv(
  category_stats,
  "results/category_comparison.csv",
  row.names=FALSE
)

#DATA VISUALIZATION USING GGPLOT2

library(ggplot2)


#ALCOHOL VS WINE QUALITY

plot1<-ggplot(
  wine_clean,
  aes(x=alcohol, y=quality)
  ) +
  geom_jitter(
    color="pink",
    alpha=0.35,
    width=0,
    height=0.15
  ) +
  geom_smooth(
    method="lm",
    se=FALSE,
    color="deeppink"
  )+
  labs(
    title="Alcohol Content vs Wine Quality",
    x="Alcohol Content (%)",
    y=
      "Wine Quality Rating"
  ) +
  labs(
    title="Alcohol Content vs Wine Quality",
    x= "Alcohol Content (%)",
    y= "Wine Quality Rating"
  )+
  theme_minimal()

print(plot1)

ggsave(
  "visualizations/alcohol_vs_quality.png",
  plot=plot1,
  width=8,
  height=5,
  dpi=300
)

plot2<-ggplot(
  wine_clean,
  aes(x=volatile.acidity, y=quality)
) +
  geom_jitter(
    color="steelblue",
    alpha=0.35,
    width=0,
    height=0.15
  ) +
  geom_smooth(
    method="lm",
    se=FALSE,
    color="skyblue"
  ) +
  labs(
    title="Volatile Acidity vs Wine Quality",
    x= "Volatile Acidity",
    y="Wine Quality Rating"
  )+
  theme_minimal()

print(plot2)

ggsave(
  "visualizations/volatile_acidity_vs_quality.png",
  plot=plot2,
  width=8,
  height=5,
  dpi=300
)

#BOX PLOT 1: ALCOHOL VS QUALITY CATEGORY

plot3<- ggplot(
  wine_clean,
  aes(
    x=quality_category,
    y=alcohol,
    fill=quality_category
  )
) +
  geom_boxplot() +
  labs(
    title="Alcohol Content by Wine Quality Category",
    x= "Wine Quality Category", 
    y="Alcohol Content(%)"
  )+
  theme_minimal()+
  theme(legend.position="none")

print(plot3)

ggsave(
  "visualizations/alcohol_boxplot.png",
  plot=plot3,
  width=8,
  height=5,
  dpi=300
)

#BOX PLOT 2: VOLATILE ACIDITY VS QUALITY CATEGORY

plot4<-ggplot(
  wine_clean,
  aes(
    x=quality_category,
    y=volatile.acidity,
    fill= quality_category
  )
)+
  geom_boxplot()+
  labs(
    title="Volatile Acidity by Quality Category",
    x="Wine Quality Category",
    y="Volatile Acidity"
  ) +
  theme_minimal()+
  theme(legend.position="none")

print(plot4)

ggsave(
  "visualizations/volatile_acidity_boxplot.png",
  plot=plot4,
  width=8,
  height=5,
  dpi=300
)
 





