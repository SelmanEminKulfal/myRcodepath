# 1 ile 100 arasında 100 tane yerine konarak bir örneklem seçelim ve seçilen örneği 10 row 10 column olacak bir 
# matris formatına sokalım 
M <- matrix(sample(1:100, 100, replace = T), nrow = 10, ncol = 10)
# rastgele sayı üretiminde farklı bilgisayarlarda farklı üretilir. Farklı bilgisayarlarda aynı sayıları üretmek için set.seed() kullanılır.
set.seed(12345)
# M matrisinin 2.kolonunu seçmek için
M[ ,2]
# Bir nesnenin (vektör, matrix ya da tüm nesneler için de geçerli olacak şekilde) herhangi bir veya birden çok elemanını silmek için - kullanılır.
M[ ,-2] # M matrisinin 2. elemanını silip kalanını ekrana yazdırır.
# M matrisinin toplamları ve ortalamaları satır ve sütun bazlı
rowSums(M)
colSums(M)
rowMeans(M)
colMeans(M)

# M matrisinin 2. kolonunun her bir elemanini 2 ye bolup
# topladiktan sonra karekokunu (sqrt) alin.
sqrt(sum(M[ ,2]) / 2)
dim(M)
# Listeler

LETTERS # amerikan alfabesindeki 26 harf (capital)
letters # kucuk harfler

# M matrisinin en son satirini ilk 10 buyuk harf olarak
# degistirelim.
M[10,] <- LETTERS[1:10]
class(M)
class(M[9,])

# vektorler ve matrisler ayni tip verilerden olusmak
# zorundadir. listeler, vektorlerin ozel bir halidir, ve farkli
# tipteki verileri ve farkli boyutlardaki verileri bir arada
# tutabilir. Bir liste olusturmak icin list() kullanilir.

L <- list(c(1,2,3), c("A","B","C","D"), M, TRUE, "istatistik")
print(L)

# L'nin 2. elemanini secmek icin
class(L[[2]])
L[[2]]
length(L[[2]]) # uzunluk
# L nin 2. elemaninin 3. elemani
L[[2]][3]
# L nin 3. elemani
L[[3]]

# L nin 3. elemaninin 10. satiri
L[[3]][10,]

# L nin 3. elemaninin 10. satirinin 5. elemani
L[[3]][10,][5]

# istersek liste elemanlarina isim de verebiliriz.
L <- list(a=c(1,2,3), b="istatistik", c=M, d=TRUE)

# L nin 1. elemanini secmek icin
L[[1]]
L$a # dolar isareti

# Listeye eleman eklemek icin
L$e <- LETTERS[1:5]
L
L[[6]] <- letters[1:5]
L

# Yeni eklen 6. elemana f ismini vermek icin
names(L)[6] <- "f"
L

# iki listeyi birlestirmek icin append() kullanilir
L1 <- list(c(1,2,3), c(4,5,6), c(7,8,9))
L1
L2 <- list(c(10,11,12), c(13,14,15), c(16,17,18))
L2
append(L1, L2)

# ikinci liste birinci listenin herhangi bir elemanindan sonra birlestirilmek
# istenirse append() fonksiyonundaki "after" argumani kullanilir.
append(L1, L2, after=2)

# data.frame yapisi
# data.frame yapilari, matrisler gibi boyut niteliginde ve
# satir/sutun elemanlardan olusmaktadir. data.frame yapisinda elemanlar
# (degisken) kolonlar olarak dusunulur.
# Bu yapida kolonlar arasinda elemanlarin ayni turden olmasi
# zorunlulugu yoktur. Dis ortamdan R ortamina aktarilan
# butun veriler otomatik olarak data.frame yapisina sahip olur.
# R daki hemen hemen butun fonksiyonlar (modelleme dahil)
# data.frame yapilari uzerinde otomatik calisir sekilde tasarlanir.
# Bir data.frame bir tablo gibi dusunulebilir. Bu yuzden data.frame
# R da kullanilan en onemli veri yapisi niteligindedir.
# Bu yapi data.frame() olarak kurulur.
df1 <- data.frame(V1 = c("Pzt", "Sali", "Crs", "Per", "Cum", "Cmt", "Paz"),
                  V2 = c(20, 30, 10, 40, 25, 50, 60),
                  V3 = c(T, F, T, T, F, F, T))

df1
dim(df1)
class(df1)
colnames(df1) <- c("Gun", "Satis", "kar")
rownames(df1) <- LETTERS[1:7]
df1

# str() fonksiyonu bir data.frame yapisinin tam ozellikleri siralar
str(df1)

# df1 in 2. kolonu (Satis) cekmek icin
df1[,2]
df1$Satis

# Son 3 gunluk satis
df1$Satis[5:7]
df1$Satis[length(df1$Satis)]
df1$Satis[dim(df1)[1]]
n <- dim(df1)[1]
df1$Satis[n]
df1$Satis[(n-2):n]