names(df)
str(df)
summary(df)
dim(df)

#categorical not important 
df$player_image<-NULL
df$logo<-NULL
df$X<-NULL

colMeans(is.na(df)) * 100 #weight is 83% na and height is 80.29
df$weight.kg.<- NULL
df$height.cm.<- NULL


#اhow can i calculate any statistics if minutes played and alot of things are not founded for 182 player
colSums(is.na(df))
names(df)[colSums(is.na(df)) == 1]#this is included  too in the 182 playes
df[is.na(df$id_player), ]
names(df)[colSums(is.na(df)) == 182]
# i want to display those players
df[is.na(df$minutes_played),
   c("player_name", "field_position", "team")]

table(df$minutes_played, useNA = "ifany")
table(df$matches_appearance, useNA = "ifany")
for (col in names(df)) {
  if (sum(is.na(df[[col]])) == 182) {
    print(col)
    print(all(is.na(df[[col]]) == is.na(df$matches_appearance)))
  }
}

df <- df[!is.na(df$matches_appearance), ]


table(df$position)
sum(df$position=="UNKNOWN") #alot of positions are UNKNOWN 
table(df$field_position)# field position is just more general than position 
sum(is.na(df$field_position))

df$position <- NULL

sum(duplicated(df)) # no duplicated data