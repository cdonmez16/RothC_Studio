# RothC-style classic five-pool stock implementation; not official release.
# Monthly inputs are added after decomposition; no radiocarbon module.
studio_run <- function(inputs, params) {
 p <- params; d <- inputs; k <- c(p$kDPM,p$kRPM,p$kBIO,p$kHUM,0)
 maxdef <- (20+1.3*p$clay-0.01*p$clay^2)*p$depth/23
 x <- 1.67*(1.85+1.60*exp(-0.0786*p$clay)); deficit <- if(is.null(p$initialDeficit)) 0 else p$initialDeficit
 iom <- p$initialIOM; pools <- c(p$initialDPM,p$initialRPM,p$initialBIO,p$initialHUM,iom)
 step <- function(i) {
  cap <- if(d$cover[i]==1) maxdef else maxdef/1.8
  deficit <<- max(0,min(max(cap,deficit),deficit+0.75*d$evap[i]-d$rain[i]))
  a <- if(d$temp[i]<=-18.3) 0 else 47.9/(1+exp(106/(d$temp[i]+18.3)))
  b <- if(deficit<=0.444*maxdef) 1 else max(0.2,0.2+0.8*(maxdef-deficit)/(0.556*maxdef))
  cmod <- if(d$cover[i]==1) 0.6 else 1
  dec <- pools*(1-exp(-k*a*b*cmod/12)); recycled <- sum(dec)/(1+x)
  plant <- d$plant[i]*p$inputScale; manure <- d$manure[i]; ratio <- d$ratio[i]*p$ratioScale
  pools <<- pools-dec+c(plant*ratio/(1+ratio)+manure*.49,plant/(1+ratio)+manure*.49,recycled*.46,recycled*.54+manure*.02,0)
  c(pools,sum(pools),sum(dec)-recycled,a,b,cmod,deficit)
 }
 if(p$spin>0) for(j in seq_len(p$spin)) for(i in 1:12) step(i)
 initial <- sum(pools)
 out <- t(vapply(seq_len(nrow(d)),step,numeric(11)))
 colnames(out) <- c('DPM','RPM','BIO','HUM','IOM','SOC','CO2','tempMod','moistMod','coverMod','deficit')
 data.frame(year=d$year,month=d$month,out,initial=initial)
}
