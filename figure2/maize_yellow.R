# Run with Rscript maize_yellow.R. Only png and base R are required.
# terrain.rds: smoothed maps::world outlines and Terrarium zoom 5 elevations.
# https://github.com/tilezen/joerd/blob/master/docs/attribution.md
# Routes, dates and references follow Ross-Ibarra & Piperno, Maize Moving v1.0 (2020).
library(png)
path=tryCatch(sys.frame(1)$ofile,error=function(e) NULL)
if(is.null(path)) path=sub("^--file=","",grep("^--file=",commandArgs(),value=TRUE))[1]
root=if(!length(path)||is.na(path)) getwd() else dirname(normalizePath(path))
f=function(x)file.path(root,x)
g=readRDS(f("terrain.rds"))
cutoff=1500
sea=readPNG(f("ocean2.png"))
ranges=c("#9085F7","#A2E985")
ink="#151213"; paper="#FFF9ED"
setup=function(){
 par(mar=rep(0,4),xaxs="i",yaxs="i",lend="round",ljoin="round",family="Helvetica")
 plot.new();plot.window(c(0,900),c(675,0))
}
shape=function(r,col=NA,border=NA,lwd=1){
 xy=do.call(rbind,lapply(r,function(a)rbind(a,NA_real_)))
 polypath(xy[-nrow(xy),],col=col,border=border,lwd=lwd,rule="evenodd")
}
tmp=tempfile(fileext=".png")
png(tmp,1800,1350,bg="white")
setup();shape(g$land,"#888888");shape(g$lakes,"white");dev.off()
mask=readPNG(tmp)[,,1];unlink(tmp)
blur=function(x,s){
 freq=function(n)pmin(0:(n-1),n:1)/n
 kernel=exp(-2*pi^2*s^2*outer(freq(nrow(x))^2,freq(ncol(x))^2,"+"))
 Re(fft(fft(1*x)*kernel,inverse=T))/length(x)
}
# Smooth each threshold at the same scale as the original illustration.
high=blur(g$elev>=cutoff,4.5)>.47
peaks=blur(g$elev>3000,4.5)>.47
tile=function(n,m)rep(c(1:m,m:1),length.out=n)
water=sea[tile(1350,nrow(sea)),tile(1800,ncol(sea)),]
land=mask<.95
terrain=function(colors){
 band=1L+high
 if(length(colors)==3) band=band+peaks
 rgb=col2rgb(colors)/255
 bg=water
 for(i in 1:3){
   v=water[,,i]*.55+.45*c(.72,.86,.96)[i]
   v[land]=rgb[i,band[land]]
   bg[,,i]=v
 }
 bg
}
base=function(){
 setup();rasterImage(bg,0,675,900,0,interpolate=T)
 shape(g$land,border=ink,lwd=3.6);shape(g$lakes,border=ink,lwd=2)
}
# All positions in a 900 x 675 layout measured from the upper left.
curveXY=function(v){
 p=matrix(v,ncol=2,byrow=T); t=seq(0,1,length.out=151)
 cbind((1-t)^3,3*t*(1-t)^2,3*t*t*(1-t),t^3)%*%p
}
region=function(col,...){
 xy=do.call(rbind,lapply(list(...),curveXY))
 polygon(xy,col=col,border=ink,lwd=1.65)
}
panel=function(x,y,w,h,r=7,fill=paper,edge=ink,lw=1.9){
 th=seq(0,2*pi,length.out=81)
 X=x+(w/2-r)*sign(cos(th))+r*cos(th)
 Y=y+(h/2-r)*sign(sin(th))+r*sin(th)
 polygon(X,Y,col=fill,border=edge,lwd=lw)
}
txt=function(x,y,s,size=13,font=2,align=.5,col=ink)text(x,y,s,cex=size/12,font=font,adj=c(align,.5),col=col)
card=function(x,y,w,s,date,site=NULL){
 rows=strsplit(s,"/",fixed=T)[[1]];h=length(rows)*21+12;w=max(strwidth(rows,cex=18/12,font=2))+24
 if(!is.null(site)){
   segments(x,y,site[1],site[2],lwd=4,col=paper)
   segments(x,y,site[1],site[2],lwd=1.7,col=ink,lty="22")
 }
 panel(x,y,w,h)
 for(i in seq_along(rows))txt(x,y+(i-(length(rows)+1)/2)*21,rows[i],18)
}
draw=function(){
 base()
 region(ranges[1],c(226,289,241,288,240,270,262,282),c(262,282,281,292,303,314,284,307),c(284,307,259,294,234,299,226,289))
 region(ranges[2],c(215,260,222,254,214,287,235,294),c(235,294,278,298,263,301,295,328),c(295,328,282,330,251,309,232,304),c(232,304,208,296,210,271,215,260))
 card(217,53,136,"Corn Belt dent/hybridization","<1,000 BP",c(327,58))
 card(66,98,100,"SW US/highlands","4,500 BP",c(168,131))
 card(549,106,136,"Northern flints","2,300 BP",c(477,43))
 card(739,139,99,"Europe","500 BP",c(738,79))
 card(359,215,145,"Southern/dents","2,200 BP",c(406,131))
 card(100,310,145,"Domestication/in Balsas","9,000 BP",c(250,304))
 card(200,413,113,"Mexican/highlands","6,200 BP",c(281,315))
 card(345,429,102,"Panama","7,500 BP",c(450,416))
 card(467,348,117,"Caribbean","5,000 BP",c(591,321))
 card(309,500,146,"South American/highlands","6,500 BP",c(471,495))
 segments(368,615,502,577,lwd=4,col=paper)
 segments(368,615,502,577,lwd=1.7,col=ink,lty="22")
 card(340,613,115,"Peruvian/lowlands","6,600 BP",c(456,578))
 card(736,604,107,"Amazon","5,300 BP",c(715,496))
 sites=matrix(c(168,131,250,304,281,315,406,131,477,43,738,79,591,321,450,416,471,495,456,578,502,577,715,496,327,58),ncol=2,byrow=T)
 # Both Peruvian points share the date in the reference. Corn Belt dent
 # hybridization uses 1000 BP as the upper bound for shading in central Missouri.
 ages=c(4500,9000,6200,2200,2300,500,5000,7500,6500,6600,6600,5300,1000)
 marker=function(x,y,bp,size=1){
   points(x,y,pch=21,bg=paper,col=paper,cex=3.55*size,lwd=1)
   points(x,y,pch=21,bg=gray(1-bp/9000),col="black",cex=2.95*size,lwd=1.9)
 }
 marker(sites[,1],sites[,2],ages,ifelse(seq_along(ages) %in% c(6,13),1.28,1))
 panel(756,282,250,170,10)
 for(i in 1:2){
  y=218+24*(i-1)
  rect(645,y-7,667,y+7,col=ranges[i],lwd=1.7)
  txt(676,y,c("Zea mays ssp. mexicana","Zea mays ssp. parviglumis")[i],13.5,3,0)
 }
 segments(644,261,869,261,col="#C4B9A9")
 txt(756,279,"Archaeological site age",13)
 xs=seq(659,853,length.out=4)
 marker(xs,rep(307,4),seq(0,9000,3000))
 for(i in 1:4)txt(xs[i],335,c("Present","3,000","6,000","9,000")[i],11.5,1)
 txt(756,353,"Years before present",11,1)
}
palettes=list(two=c("#F4BC3F","#FFE59A"),three=c("#F4BC3F","#FFDB72","#FFF3BD"))
for(key in names(palettes)){
 bg=terrain(palettes[[key]])
 stem=paste0("Maize-yellow-",key)
 png(f(paste0(stem,".png")),2700,2025,res=216)
 draw()
 dev.off()
 pdf(f(paste0(stem,".pdf")),width=12.5,height=9.375,useDingbats=FALSE)
 draw()
 dev.off()
}
