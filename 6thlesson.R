# ımport Export işlemleri

# Etkin bir R oturumunun her zaman bir çalışma dizini vardır. Çalışma dizininden kasıt,
# R ortamının çalışma klasörü olarak nereyi seçtiği veya nerede çalışacağıdır.
# R da otomatik çalışma dizini belgeler klasörüdür.Mevcut çalışma dizinini görüntülemek için getwd() komutu kullanılır.
# Mevcut çalışma dizinini değiştirmek için setwd("dizinin yolu") komutu kullanılır.

list.files() # Dizindeki ögeleri listeler.
setwd("C:/Users/Selman/Desktop/R_codenotes") # Örnek format bu şekilde

# Import işlemleri 
# Dış kaynaklı bir ortamdan bilgisayar ortamına indirilen veriler genellikle .txt , .csv , .xlsx uzantılı dosya olur.
# bu tarz dosyaları okurken temelde ihtiyaç duyulan fonksiyonlar read.table() , read.csv() , read_excel() bunlardır.
veri = read.table("data.txt", header=TRUE)
veri
class(veri)
# header argümanı, dosya içerisindeki ilk satır bilgisinin bir veri mi yoksa kolon başlıkları mı ayırt etmek için 
# kullanılır. TRUE değeri, başlık işlevi içindir.
veri2 = read.table("data.txt", header=FALSE)
veri2
class(veri2)

# Çalışma dizini dışındaki bir dosyayı okumak için illaki çalışma dizinine taşımak gerekmez. Veri setinin 
# dosya konumunu da yazabilirsin.

veri4 = read.csv("employment.csv", header=TRUE, sep=",")
head(veri4) 

# Buradaki sep argümanı .csv içerisinde kolonları ayırt etmek için kullanılacak ayraç işaretidir.

# R kurulumu sırasında otomatik yüklenen paketler vardır. Bu paketler kullanıcılar tarafından en çok talep edilen
# veya R daki işlemleri kolay bir şekilde yapabilmek için tasarlanmış paketlerdir. Excel dosyalarını okumak için 
# readxl paketi kurulmalıdır.
install.packages("readxl")

# İndirilen bir paketi kullanılabilir hale getirmek için library(paket_adı) yazılması gerekir.
library(readxl)
read_excel

veri5 = read_excel("excel_verisi.xlsx", col_names = TRUE)
veri5
