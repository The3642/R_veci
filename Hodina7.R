paste("a", "b")
paste0("a","b")

paste("a", "b", sep = "")

mesta <- c("Praha", "Brno", "Ostrava")
paste("Město:", mesta)
ab <- paste("Mesta:" , mesta, sep = ";")
ab


paste(mesta, collapse = "_ABCD") 



nchar("statistika") 
length("statistika") 

length(mesta)

nchar(mesta)


substr("statisika", start = 3, stop = 5)

substring("statisitka", first = 4)
substring("statisitka", first = 4, last = 5)




abc <- "statisitka"

substr(abc, start = 1, stop = 3) <- "ABC"
abc


trimws("           Praha          ")


toupper("skero")
tolower("SKERO")

abc_list <- strsplit("a;b;c", split = ";")

abc_list[[1]][2]

paste(rev(strsplit("Praha", "")[[1]]), colapse = "")




cesta <- "~/Downloads"
fraze <- readLines(file.path(cesta, "fraze.txt"),
                   encoding = "UTF-8")

text <- readLines(file.path(cesta, "kontakty.txt"),
                  encoding = "UTF-8")



grepl("data", fraze) 
grep("data", fraze) # 
grep("data", fraze, value = TRUE) 
grep("data", fraze, value = TRUE, ignore.case = TRUE)


sub(x = "banan", pattern = "a", replacement = "Y")
gsub(x = "banan", pattern = "a", replacement = "Y")



trims("Praha a Brno")

gsub(" ", "", "Praha a Brno")

as.numeric(gsub(" ", "", "1 250 000"))


fraze[startswith(fraze, "The")]

fraze[! endsWith(fraze, ".")]



test <- c("kocka", "kocour", "kos", "kolo")
grepl("koc",test,  value = TRUE)

grep("a$", test, value = TRUE)
grep("^k.s$", test , value = TRUE)

grep("kocka|kolo", test)


grepl("[aeiou]", test)

grep("[a-z]", test) # písmeno a-z

grep("[^aeiou]$", test) # NEkončí samohláskou

cat("\\d") 

cat("\\d", "a", "tel 603 123 456")


grep("^\\d{5}$", c("11000","1100"))

