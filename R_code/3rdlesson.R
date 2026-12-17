# R dilinde veri tiplerinin sınıf sorgulamaları is. ile gerçekleşir
x <- c(1,2,3)
class(x)
is.numeric(x)
is.character(x)

# Veri türleri birbirine baskınlık durumuna göre çevrilebilir. Bunun için as. kullanılır.
z <- as.character(x)
print(z)
class(z)

# NA (Not Available) 
# Özel Tanımlardan bazıları
0/0 # NaN (Not a number)
1/0 # Inf (Infinity)
-1/0 # -Inf (-Infinity)

k <- c("kedi", "köpek", "yilan,", "ari")
# a nesnesine 7 kedi, 3 köpek, 9 yılan, 5 arı tekrarlama
a <- rep(k, times=c(7,3,9,5))
print(a)
# Basit frekans tablosu için table() kullanılır.
table(a)

# print() fonksiyonu bir nesnenin elemanlarını yazdırmak için kullanılır.
# Etkin yazdırma işlemi için cat() kullanılır.
cat("a nesnesinin her elemanı 2 ile çarpılırsa", x*2, "olur.", "\n")

# \n kullanımı
for (i in 1:10) {
  cat("ilgili eleman : ", i, "\n")
}
# < , <=, >, >=, ==, !=

# %in% içermekte midir sorusunu cevaplar, ifadenin başına ünlem işareti gelirse tersini sorgular
k %in% a
! k %in% a

# Bölme işleminin kalan kısmını bulmak için %% kullanılır.
10 %% 3

# Bazı Hızlı İstatistikler
x <- c(1,2,3,4,5)
y <- c(5,4,3,2,1)

sum(x) # x-in değerler toplamı
mean(x) # x değişkeninin ortalaması
median(x) # x değişkeninin medyanı
min(x) # x değişkeninin en küçük değeri
max(x) # x değişkeninin en büyük değeri
prod(x) # çarpım
sd(x) # standart sapma
var(x) # varyans
cov(x,y) # kovaryans
cor(x,y) # korelasyon

# standarlaştırma = (x - mü) / sigma_x
# za nesnesi x-in standartlaştırılmış hali olsun
za <- (x - mean(x / sd(x)))

# Şu ana kadar elimizde sadece tek boyutlu bir vektör vardı; c() 
# Boyut dim() ile sorgulanır. İlk değer sütun sayısı, son değer satır sayısını verir.

dim(x) # NULL

# Matrisler
# Birden çok vektörün bir araya gelmesiyle oluşan yapıya matris denir.
# Satır sayısı (r), sütun sayısı (c) olmak üzere 2 boyutlu ve boyut düzeni r*c şeklindedir.
# matrix(veri, nrow= , ncol= ,byrow= ) şeklinde oluşturulur. byrow ise oluşum şeklini söyler; default olarak FALSE
m <- matrix(1:20, 4, 5)
print(m)
ml <- matrix(1:20, 4, 5, T)
print(ml)

# Matrisler birden fazla vektörün birleşimi olarak da yazılabilir.
x <- c(1,2,3,4)
y <- c(5,6,7,8)
z <- c(9,10,11,12)

# cbind() ile kolon bazında, rbind() ile satır bazında birleştirerek yazılabilir.
m2 <- cbind(x, z, y)
print(m2)
m3 <- rbind(x,z,y)
print(m3)

# Bir matrisin transpozunu almak için t() kullanılır.
t(m3)

# Matris çarpımı içim %*% kullanılır. sadece * kullanımı boyutları tamamen eşit iki matrisin karşılıklı elemanları çarpımıdır.
m2 %*% m3

# Bir matrisin tersi solve() ile bulunur.
m23 = m2 %*% m3
solve(m23)

# Örneklem çekme fonksiyonu sample(veri, n, replace = T/F) ile yapılır. n kaç tane örneklem çekileceğinin sayısıdır, 
# replace yerine koyarak ya da koymadan çekim yapar.

smp = sample(1:100, 25, T)
smp
A = matrix(smp, 5, 5)
A

# smp nesnesinin 23.nesnesindeki gözlem kaçtır?
smp[23]

A[1,] # 1.satır A[1:2,]
A[,1] # 1.sütun A[,1:2]
A[2,3] # 2.satır 3.sütun elemanı
A[1:2,1:2] # İlk 2 satır ve ilk 2 sütun
A_ters = solve(A)
A_ters
A %*% A_ters

# Bir matrisin satır ve sütun isimleri sırasıyla rownames() ve colnames() ile değiştirilebilir.
rownames(A) = c("R1", "R2", "R3", "R4", "R5")
colnames(A) = c("C1", "C2", "C3", "C4", "C5") 
A
class(A)
dim(A)
# Matrisler de vektörlerde olduğu gibi tek tip veriden oluşması gerekir.

# Matrisler ile hızlı işlemler
rowSums(A) # Satır toplamı
rowMeans(A) # Satır ortalaması
colSums(A) # Kolon toplamı
colMeans(A) # Kolon ortalaması

# apply() fonksiyonu, bir matrisin satır ya da sütunlarına bütün fonksiyonların uygulanmasını sağlar.
# Kullanımı: apply(Matrix, 1/2, func) 1=satır, 2=sütun
rowSums(A)
apply(A, 1, sum)
colMeans(A)
apply(A, 2, mean)
apply(A, 1, var) # A matrisinin satırlarının varyansı

myf = function(v) {
  (sum(v) - 50) * 3
}
apply(A, 1, myf)