# ==========================================
# 11 KASIM - SAYFA 1 (5029.jpg)
# ==========================================

# data.frame yapisi
a <- sample(50:100, 100, replace = T)
b <- sample(c("Elbise", "Ayakkabi", "Saat", "Spor"),
            100, replace = T)
c <- sample(c("Sari", "Siyah", "Kirmizi", "Beyaz", "Mavi"),
            100, replace = TRUE)

data <- data.frame(a,b,c)
head(data)
class(data)

colnames(data) <- c("Fiyat", "Kategori", "Renk")
head(data)

# Bu veri setinden kategori kolonunu nasil secerim?
dim(data)
data[,2]
str(data)
data$Kategori

# attach() ve detach() fonksiyonlari
Renk # Renk nesnesi bulunmadi hatasi uretir.
attach(data)
Renk
Kategori
Fiyat
# attach() fonksiyonu, bir data.frame yapisinin kolonlarini tanimli
# hale getirir.


# ==========================================
# 11 KASIM - SAYFA 2 (5030.jpg)
# ==========================================

# Bu islemi geri almak icin detach() kullanilir.
detach(data)
Renk
colMeans(data) # hata uretir.

# data nesnesinden Elbise iceren tum satirlari gormek istersem
data[data$Kategori == "Elbise",]

# data nesnesinden Beyaz urunlere ait bilgileri filtrelemek istersen
data[data$Renk == "Beyaz",]

# data nesinden sadece Beyaz Ayakkabi olan urunleri filtrele-
# mek istersen
data[data$Kategori == "Ayakkabi" & data$Renk == "Beyaz",]

# data nesnesinden Rengi beyaz olarak satilan Ayakkabilar-
# dan fiyati 90 TL'den buyuk olanlari filtreleme istersen
data[data$Kategori == "Ayakkabi" & data$Renk == "Beyaz" & data$Fiyat > 90,]

# data nesnesinden Ayakkabi disinda satilan urunleri listele
data[data$Kategori != "Ayakkabi",]

# data nesnesinden Ayakkabi ve Spor kategorilerinden secmek icin
data[data$Kategori == "Ayakkabi" | data$Kategori == "Spor",]
data[data$Kategori %in% c("Ayakkabi", "Spor"),]

# data nesnesinden Ayakkabi ve Spor disinda satilan urunleri listele
data[!data$Kategori %in% c("Ayakkabi", "Spor"),]
# ==========================================
# SAYFA 3 (5031.jpg)
# ==========================================

# Mantiksal operatorler TRUE ya da False olarak doner
# == esittir
# != esit degildir
# > buyuktur
# >= buyuk esittir
# < kucuktur
# <= kucuk esittir
# %in% icerir
# !abc %in% icermeyen
# & ve (kesisim)
# | veya (birlesim)

# print ile kiyaslayinca cat daha etkin kullanabilen bir yazdirma
# fonksiyonu
x=5
cat("OpenAi kar amaci gutmeyen bir yapay zeka sirketidir!",
    x, "yildir hayatimizda!", "
")

# Eger bosluk olmadan bir yazdirma islemi yapmak istersen
paste("bir", "iki", "uc", "dor")
paste("bir", "iki", "uc", "dort", sep="~")

y <- "OpenAI kar amaci gutmeyen bir yapay zeka sirketidir!"
# Bir metin ifadesindeki belirli bir kismi secmek icin substr()
# fonksiyonu kullanilir.
substr(y, start=1, stop=10)


# ==========================================
# SAYFA 4 (5032.jpg)
# ==========================================

# bosluklar da bir karakterdir ve sayima dahil
# edilir.

# Faktorler
# Faktorler kategorik verileri nitelendirmek icin kullanilir
# sirali veya sirasiz olabilirle
a <- factor(sample(c("Event", "Hayir", "Belki", "Muhtemelen"),
                   20, replace = T))
a

# table fonksiyonu faktorlere dagilim olusturmak icin kolay
# bir sekilde uygulanir
table(a)

# Eksik gozlemler
# R da eksik gozlemler NA (not available) ya
# NaN (not a number) olarak gorunur.
x <- c(1, 2, NA, 3.5, NA, 5)
print(x)
sum(x)
mean(x)


# ==========================================
# SAYFA 5 (5033.jpg)
# ==========================================

# R da sorgulama yapmak icin is.x. x mi sorgusu
# yapmak icin kullanilir
class(x)
is.numeric(x) # x numerik midir
is.na(x) # x NA iceriyor mu ? hangileri?
is.nan(x)
is.factor(x)
is.factor(a)
sum(is.na(x)) # x verisinde kac tane eksik gozlem var?
# Eksik gozlemleri x ten secmek icin
x[is.na(x)]

# Eksik olmayan gozlemleri secmek icin
x[!is.na(x)]
# Baska yollari
complete.cases(x)
x[complete.cases(x)]
na.omit(x)
y <- na.omit(x)
mean(y)