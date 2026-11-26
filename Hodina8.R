znamka <- 67


if (znamka >= 90) {
  vysledek <- 1
} else if (znamka >= 75) {
  vysledek <- 2
} else if (znamka >= 60) {
  vysledek <- 3
} else {
  vysledek <- 4
}

vysledek




a <- c(TRUE, FALSE, TRUE)
b <- c(TRUE, TRUE, FALSE)
a & b # TRUE FALSE FALSE



TRUE && FALSE
a && b

vec <- c(15, 24)
if (a && b){
  print("dospele")
}else{
  print("dite")
}




x <- NULL
if (length(x) > 0 &x < 5) print("ok")


x <- NULL
if (length(x) > 0 && x < 5) print("ok")


vek <- c(15, 22, 67, 8, 40)
ifelse(vek >= 18, "dospělý", "dítě")




switch(den,
       po = "pondělí", 
       ut = "úterý",
       st = "středa",
       "neznámý den") 




typ <- "prumer"
switch(typ,
       prumer = mean(mtcars$mpg),
       median = median(mtcars$mpg),
       sd = sd(mtcars$mpg),
       "neznamy typ")



mesta <- c("Praha", "Brno", "Ostrava")

for (m in mesta){
  cat("mesto", m, "\n")
}



seq_along(mesta)

for (i in seq_along(mesta)){
  cat(i, mesta[i], "\n")
}


prazdne <- character(0)

1:length(prazdne)

seq_along(prazdne)

for (i in 1: length(prazdne)) {
  print(i)
}
  
  
i <- 1
while (i <= 5) {
  print(i)
  i <- i + 1
}


repeat{
  i <- i + 1
  if (i == 0) break
}


for (i in 1:10) {
  if (i %% 2 == 0) next 
  if (i > 7) break
  cat(i, "")
}


fro(i in 1:3){
  for(j in 1:4) {
    cat(i*j, "")
  }
  cat("\n")
}



trzby <- c(12.5, 48.0, 3.2, 27.9, 55.1, 18.4, 33.0, 9.8)

trzby(mean(rrzby))

trzby > mean(trzby) # logický vektor
sum(trzby > mean(trzby)) # kolik jich je (TRUE se sčítá jako 1)
trzby[trzby > mean(trzby)] # výběr podle podmínky
which(trzby > mean(trzby)) # jejich pozice
cumsum(trzby) # kumulativní součet
round(trzby, 1) # zaokrouhlení každého prvku





n <- 5000000
system.time({ v <- c(); for (i in 1:n) v <- c(v, i^2) })      ## elapsed 2.11 <- rostoucí vektor


system.time({ v <- numeric(n); for (i in 1:n) v[i] <- i^2 })      ## elapsed 0.01 <- PŘEDALOKACE


system.time( v <- (1:n)^2 )   ## elapsed 0.00 <- vektorově, bez cyklu

