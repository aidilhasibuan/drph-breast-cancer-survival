set.seed(651)
n <- 400
age <- round(runif(n, 30, 82))
ln_yesno <- rbinom(n, 1, .3)
pathsize <- round(rgamma(n, shape=4, rate=2) + .5*ln_yesno, 1)
death <- rexp(n, .002*exp(.55*ln_yesno + .3*(pathsize-2)))
censor <- runif(n, 12, 132)
time <- round(pmin(death,censor), 1)
status <- as.integer(death <= censor)
pathsize[sample.int(n, 30)] <- NA
write.csv(data.frame(time,status,ln_yesno,age,pathsize),"data/synthetic.csv",row.names=FALSE)
