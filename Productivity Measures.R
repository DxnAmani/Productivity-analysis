#PRODUCTIVITY MEASURES
install.packages("micEcon") #this package has the dataset I will be using
library(micEcon)

#loading french apple producers dataset
data("appleProdFr86",package = "micEcon")

#give it a simpler name
dat<-appleProdFr86
#remove original dataset(exists as object)
rm(appleProdFr86)
#adding quantities of inputs to the dataset
dat$qCap<-dat$vCap/dat$pCap
dat$qLab<-dat$vLab/dat$pLab
dat$qMat<-dat$vMat/dat$pMat

#Average product (Product per unit of input~ Labour, capital,materials)
dat$apCap<-dat$qOut/dat$qCap
dat$apLab<-dat$qOut/dat$qLab
dat$apMat<-dat$qOut/dat$qMat

  #visualising average products with histograms
hist(dat$apCap)
hist(dat$apLab)
hist(dat$apMat)

#relationship between average productivity and farm size(taking quantity of Output "qOut" as a measure of size)
  plot(dat$qOut,dat$apCap)
  plot(dat$qOut,dat$apLab)
  plot(dat$qOut,dat$apMat)
  #in the above graphs, the qOut points are highly skewed, to spread them out, I use a log of that axis argument i.e log="x"
  plot( dat$qOut, dat$apCap, log = "x" )
  plot( dat$qOut, dat$apLab, log = "x" )
  plot( dat$qOut, dat$apMat, log = "x" )
  #interpretation: Larger farms i.e farms with larger Output have a higher AP for every input used.
  
#Total factor productivity(output relative to the aggregate of all inputs used: Y / X. 
#It measures how productively all the inputs are turned into output.)
#To get an aggregate of all inputs, we use quantity indices.

dat$XP<-with(dat, (vCap+vLab+vMat)/(mean(qCap)*pCap + mean(qLab)*pLab +
                                           mean(qMat)*pMat))
#1.vCap, VLab and VMat work as q1*p1
#2.for the denominator,to get the qo, we use the means for example q0 for capital is mean(qCap)

dat$XL<-with(dat, (qCap*mean(pCap)+qLab*mean(pLab)+qMat*mean(pMat)) /
                    (mean(qCap)*mean(pCap) + mean(qLab)*mean(pLab) + mean(qMat)*mean(pMat) ) )
dat$XF<-sqrt(dat$XP*dat$XL)
#from the above first 2, these are Laspereyes and Paasche's quantity indices, where there is q0 or p0 we use the means as base parameters.

#Now getting the TFP
dat$TFP<-with(dat,qOut/XF)

#show the differences in TFP between the 140 farms(Use Histogram)
hist(dat$TFP)
#compressing the TFP values using natural log
dat$lnTFP<-log(dat$TFP)
#construct histogram from this
hist(dat$lnTFP)

#1 – All tfp estimates are positive. Is this a surprise?
  #ANS it is not a surprise because it is a quotient of positive quantities.i.e both input quantities and output quantities are non negative.


#2 – Does TFP imply farms can be sorted from lowest to highest, thus implying farms can be sorted from low to high productivity?
  #ANS Yes, farms can be sorted from lowest to highest total factor productiviies since their productivities vary
  #Sorting TFPs in the dat 
  order(dat$TFP)#returns positions from lowest to highest
  #to get what actually takes up those positions sorted from lowest to highest, index the vector
  dat$TFP[order(dat$TFP)]
  #Adding the sorted TFP variable onto the dat dataset
  dat$TFP_sorted<-dat$TFP[order(dat$TFP)]
  
#3 Is TFP related to output?
  with(dat,plot(qOut,lnTFP,type="p",main="How TFP varies with Output Level",xlab="Output level",ylab="TFP"))
  #Or can estimate statistical relationship between qOut (the independent variable) and TFP (the dependent variable).
 #Using OLS to estimate statistical relationship
  lm(dat$TFP~dat$qOut,data=dat) #OLS model
  summary(lm(dat$TFP~dat$qOut,data=dat)) #getting my summary, focus is mainly on the co-efficient of dat$qOut
  # A co-efficient of  2.757e-01 on dat$qOut means a unit increase of qOut increases the TFP by  0.2757 units
  
  
#4 - Is TFP related to use of ADV (boxplot(tfp~adv,data=fr))?
lm(dat$TFP~dat$adv)
summary(lm(dat$TFP~dat$adv))
#here we use boxplots instead, Ask Dr. why? My thinking was that we measure relationship using regression models like OLS.

rm(AP,ap_max_index,elasticity,MP,mp_zero_index,stage_I,stage_II,stage_III,TPP,x,x_ap_max,x_mp_zero)

setwd("..")# takes me one level up
dir.create("Other productivity measures")
setwd("Other productivity measures")
file.create("More")