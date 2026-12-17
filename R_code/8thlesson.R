# pipeline operat??r?? %>%

library(dplyr)
data("mtcars")

# group_by ve summarize fonksiyonlar?? kullan??larak yapt??????m??z hesaplamay?? hat??rlayal??m.

head(mtcars)
mt2 <- group_by(mtcars, cyl)
mt2

summarise(mt2, disp = mean(disp), mpg = sd(mpg), qsec = sd(qsec))

# Buradaki summarise ile ortaya ????kan i??lem asl??nda kendinden ??nce yap??lan i??lemin ????kt??s??n?? girdi olarak kullan??r.
# Kendinden ??nceki ????kt?? da ondan ??nceki bir i??lemin ????kt??s??n??n kullan??larak yap??lan bir i??lemin ????kt??s??n?? 
# girdi olarak kullan??l??r. Bu ??ekilde ard??????k i??lemler yap??l??r ve her yeni i??leme ge??meden ??nce bir nesne tan??mlamas??
# yap??lmas?? gereklidir. ????lemler dizisini devam ettirmek isteseydik, ??rnek olarak

sm <- summarise(mt2, disp = mean(disp), mpg = sd(mpg), qsec = var(qsec))
colMeans(sm)
smm <- colMeans(sm)
sum(smm)
smt <- sum(smm)
sqrt(smt)

# pipline operat??r?? tam olarak bu noktada, ard??????k ??ekilde i??lemlerin her defas??nda nesne tan??mlamas?? yap??lmadan, 
# i??lemler aras??na sadece %>% operat??r??n?? ekleyerek yapmam??za olanak sa??lar.
mtcars %>% group_by(cyl) %>% summarise(disp = mean(disp), mpg = sd(mpg), qsec = sd(qsec)) %>% 
colMeans() %>% sum() %>% sqrt()

# 1den 100e kadar olan say??lar?? al??p 10x10 matrise ??evirip, sat??r toplamlar??n?? al??p bu de??erleri birbiri ile ??arp??p 
# toplad??ktan sonra sonucun karek??k??n?? alma i??i pipline ile yap??m??

1:100 %>% matrix(, nrow=10, ncol=10, byrow=T) %>% rowSums() %>% prod() %>% sqrt()

x <- 1:100
x
dim(x) <- c(10,10)
x

# bind_rows ve bind_cols fonksiyonlar?? birden fazla verinin s??ras?? ile sat??r ya da s??t??n olarak birle??tirir.

data("USArrests")
head(USArrests)
y <- transmute(USArrests, A=Murder/UrbanPop*100, B=Assault/UrbanPop*100)
head(y)

#mutate(USArrests, A=Murder/UrbanPop*100, B=Assault/UrbanPop*100)
bind_rows(USArrests, y)
bind_cols(USArrests, y)

bind_cols(USArrests, USArrests %>% transmute(A=Murder/UrbanPop*100, B=Assault/UrbanPop*100))

a <- sample(LETTERS[1:5], 20, replace=T)
b <- sample(1:5, 20, replace=T)
c <- sample(LETTERS[1:5], 20, replace=T)
veri <- data.frame(v1 = a, v2 = b, v3 = c)
veri

# distinct() fonksiyonuyla tekrar etmeyen sat??rlar elde edilebilir
distinct(veri)
v1 <- data.frame(ID = 1:5, isim = c("Ahmet", "Mehmet", "Ay??e", "Fatma", "Ali"))
v2 <- data.frame(ID = 3:7, yas = c(15, 22, 17, 24, 30))

# inner_join(), left_join(), right_join(), full_join() ile bu tablolar belirli yap??larda birle??tirilebilir.

# sadece e??le??en kay??tlar
inner_join(v1, v2, by = "ID")

# ilk tablodaki t??m kay??tlar ile ikinci tablodaki e??le??en kay??tlar
left_join(v1, v2, by = "ID")

# ikinci tablodaki t??m kay??tlar ile ilk tablodaki e??le??en kay??tlar
right_join(v1, v2, by = "ID")

# t??m kay??tlar i??in
full_join(v1, v2, by = "ID")

# filter_at(), select_at(), mutate_at() fonksiyonlar?? ile birden fazla s??tunu belirli kriterlere g??re 
# filtreleme, se??me ve d??n????t??rme i??lemleri yap??labilir.
veri <- data.frame(Isim = c("A","B","C","D","E"),
                   Yas1 = c(14,16,22,18,17),
                   Yas2 = c(25,19,17,16,22))
veri

# ????erisinde Yas ifadesi ge??en de??i??kenleri se??me
veri %>% select_at(vars(starts_with("Yas")))
# select_at(veri, vars(starts_with("Yas")))

# Herhangi bir ya?? de??i??keni baz??nda 22den b??y??k olanlar?? filtrelemek istersek
veri %>% filter_at(vars(contains("Yas")), any_vars(. > 22))
# filter_at(veri, vars(contains("Yas")), any_vars(. > 22))

# Ya?? ile ba??layan de??i??kenlerin de??erlerini 2 ile ??arpma
veri %>% mutate_at(vars(contains("Yas")), funs(.*2))
