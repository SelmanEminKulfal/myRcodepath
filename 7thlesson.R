setwd("C:/Users/Selman/Desktop/R_codenotes") # R notlarını tuttuğun dizin olarak ayarla...

# R ortamındaki bir veri setinin bilgisayar ortamına aktarılması işlemine export denir.

data = data.frame(A= c(1,2,3), B = c(4,5,6), C = c(7,8,9))
data

# txt uzanıtlı dosya kaydetme

write.table(data, file="Matrix.txt", col.names = TRUE, sep = ";")

# csv uzantılı dosya kaydederken yine aynı işlem yapılabilir.

write.table(data, file="Matrix.csv", col.names = TRUE, sep = ";")

# Excel uzantılı dosya kaydetmek için bir pakete ihtiyacımız var: writexl

install.packages("writexl")
library(writexl)
write_xlsx(data, "Matrix.xlsx")

# dplyr R paketi

# R'da en çok kullanılan data.frame yapıları üzerinde kolayca veri manipülasyonu yapmak için ya da 
# R ortamında SQL tipi sorgulamalar yapmak için en çok kullanılan pakettir.

install.packages("dplyr")
library(dplyr)

# Her R paketinde olduğu gibi bu paketin de bir kullanım dokümanı CRAN üzerinde bulunur.

# select() fonksiyonu, bir veri setindeki değişkenlerden birini veya birkaçını seçmek için kullanılır.
# Kullanım şekli: select(veri_seti, değişken1, değişken2, ...)
# Örneğin R da mevcut airquality veri setini düşünelim
data("airquality")
head(airquality)
help("airquality")
class(airquality)
dim(airquality)


# Bu veri setinden wind ve Day değişkenlerini seçmek istediğini düşünelim
select(airquality, Wind, Day)

# Bir başlangıç ve bir bitiş değişkeni belirleyerek bu aradaki tüm değişkenleri seçebiliriz.
select(airquality, Ozone:Temp)

# filter() fonksiyonu ile hızlı ve basit bir şekilde filtreleme yapılabilir. 
# Örneğin, airquality verisinde sıcaklığın 85 Fahrenhayttan yüksek olan kısımlarını seçelim.
filter(airquality, Temp > 85)
# & işareti kullanılarak filtreleme işlemi genişletilebilir.
# Örneğin, sıcaklığın 65'ten büyük ve ozonun 82'den küçük ve solar ise 200'den büyük olmasını seçelim
filter(airquality, Temp > 65 & Ozone < 82 & Solar.R > 200)

# Mayıs ya da Ağustos ayındaki verileri görmek istersek
filter(airquality, Month == 5 | Month == 8)
filter(airquality, Month != 6 & Month != 7 & Month != 9)
filter(airquality, Month %in% c(5,8))

# arrange() fonksiyonu, bir veri setinin bir değişkene göre sıralanması amacıyla kullanılır.
# örneğin, swiss veri setini ele alalım
data("swiss")
head(swiss)
help(swiss)

# Bu veri setini Fertility değişkenine göre sıralamak istersek
arrange(swiss, Fertility)
# default olarak ASC (küçükten büyüğe) sıralar. Tersini yani DESC olarak sıralamak istersek
arrange(swiss, desc(Fertility))

# rename() fonksiyonu ile değişkenlerin isimleri değiştirilebilir.
rename(swiss, Tarim = Agriculture, Egitim = Education)

# mutate() fonksiyonuyla veri setindeki değişkenler kullanılarak yeni değişkenler eklenebilir.
data("USArrests")
head(USArrests)
help("USArrests")

# Murder/UrbanPop ve Assault/UrbanPop değişkenlerini hesaplayıp veri setine ek olarak katmak için
mutate(USArrests, A = Murder/UrbanPop , B = Assault/UrbanPop)
mutate(USArrests, A = Murder/UrbanPop , B = Assault/UrbanPop , .after = Murder) # A ve B nin yerini ayarlama

# transmute() fonksiyonu ile varolan değişkenleri kullanarak yeni değişken yaratabiliriz. 
# mutate() fonksiyonundan farklı olarak mevcut diğer değişkenler çıktıya dahil edilmez.
transmute(USArrests, A = Murder/UrbanPop , B = Assault/UrbanPop)

# group_by() ve summarise() farklı fonksiyonları genellikle birlikte kullanılır. 
# group_by() fonksiyonu bir veri setini belirli bir değişkene göre gruplandırırken,
# summarise() fonksiyonu ise bu gruplar için özet istatistikler hesaplamak için kullanılır.

data("mtcars")
head(mtcars)
help("mtcars")

# Bu arabaları önce silindir sayılarına göre gruplandırıp, sonra silindir özelinde istatistikleri hesaplayalım.
m2 <- group_by(mtcars, cyl)
m2
summarise(m2, disp = mean(disp), hp = mean(hp), qsec = sd(qsec), carb = var(carb))
