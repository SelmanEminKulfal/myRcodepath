# R'ın en temel işlevlerinden birisi de veri görselleştirmedir. Biz temel grafik çizim işlemleri ile ilgileneceğiz.
# Veri görselleştirme ile ilgili kullanılan en etkili paket ggplot2 paketidir.

foo <- c(1,1,2,3,5,3.9,4.2)
bar <- c(2,2.2,-1.9,0.2,2,4,3)

plot(foo,bar)
# Bu bir saçılım grafiğidir ve iki değişken arasında ilişki olup olmadığını gösterir. Örneğin:

x <- 2*foo
plot(foo,x)
y <- foo^2*2
plot(foo,y)

# type argümanı grafiğin nokta, doğru ya da her ikisi kullanılarak çizim yapmak için kullanılır.
plot(foo,y,type = "p") # default
plot(foo,y,type = "b")
plot(foo,y,type = "l") # line
plot(foo,y,type = "o")

# main argümanı grafiğe isim vermek için kullanılır.
plot(foo,y,type = "l", main = "foo ve y - nin saçılım grafiği")

# xlab ve ylab argümanları x ve y eksenlerine isim vermek için kullanılır.
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni")

# col argümanı ile renk farklılaştırılabilir.
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",col=16)
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",col="blue")

# pch argümanı grafik kesişim noktalarındaki şekli ifade eder.
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",col="red",pch=16)

# lty argümanı (line-type) doğrunun düz çizgi, kesikli, noktalı vs. oluşturulması için kullanılır.
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",
     col="red",pch=16,lty=1)
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",
     col="red",pch=16,lty=2)
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",
     col="red",pch=16,lty=3)
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",
     col="red",pch=16,lty=4)

# lwd argümanı (line-width) doğrunun kalınlığını ayarlamak için kullanılır.
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",
     col="red",pch=16,lty=1,lwd=3)

# cex argümanı ifadelerin büyüklüğünü kontrol etmek için kullanılır.
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",
     col="red",pch=16,lty=4,lwd=3,cex=2)
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",
     col="red",pch=16,lty=4,lwd=3,cex=2, cex.lab=2)
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",
     col="red",pch=16,lty=4,lwd=3,cex=2,cex.lab=2,cex.main=2)
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",
     col="red",pch=16,lty=4,lwd=3,cex=2,cex.lab=2,cex.main=2,cex.axis=0.5)

# xlim ve ylim argümanları sırasıyla x ve y eksenlerinin limitlerini belirtmek için kullanılır.
plot(foo,y,type = "b", main = "foo ve y - nin saçılım grafiği", xlab = "x-ekseni", ylab = "y-ekseni",
     col="red",pch=16,lty=4,lwd=3,cex=2,cex.lab=2,cex.main=2,cex.axis=0.5, xlim = c(0,1), ylim = c(100,200))

gun <- c("Pzt","Sal","Çar","Per","Cum","Cmt","Paz")
satis <- c(15,13,11,9,16,18,20)

# satışlara ilişkin temel grafikleri düşünelim.
# bar grafiği
barplot(satis,xlab = "Günler", ylab = "Satış adedi", main = "Gün/Satış Grafiği")

# pasta grafiği
pie(satis,xlab="Gunler",ylab="Satış adedi",main="Gün/Satış Grafiği",labels=gun,
    col = c("blue","red","yellow","black","white","green","pink"))

# yüzdelikleri hesaplama
yuzdelikler <- round(satis/sum(satis)*100,2)
yzd <- paste(yuzdelikler,"%",sep="")
yzd

pie(satis,xlab="Gunler",ylab="Satış adedi",main="Gün/Satış Grafiği",labels=gun,
    col = c("blue","red","yellow","black","white","green","pink"))
legend(1.2,1.05,gun,cex=1,col = c("blue","red","yellow","black","white","green","pink"))

# iris veri setini düşünelim
data("iris")
head(iris)
unique(iris$Species)

plot(iris$Petal.Length,iris$Sepal.Width)

library(dplyr)
zz <- filter(iris, Species=="virginica")
zz
plot(zz$Petal.Length,zz$Sepal.Width)

yy <- filter(iris, Species=="versicolor")
yy
plot(yy$Petal.Length,yy$Sepal.Width)

# Histogram
hist(iris$Sepal.Width, xlab = "Çanak Genişlik", ylab = "Frekans", 
     main = "Çanak Genişlik Histogramı", breaks = 20)


install.packages("ggplot2")
library(ggplot2)

attach(iris)
qplot(Sepal.Length,Sepal.Width,color=Species)
qplot(Sepal.Length,Sepal.Width,color=Species,geom="boxplot")
qplot(Sepal.Length,Sepal.Width,color=Species,
      geom="boxplot")+ labs(title = "Boxplot")+ xlab("Sepal Length")+ ylab("Sepal Width")