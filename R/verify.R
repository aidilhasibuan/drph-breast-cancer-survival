source("R/analysis.R")
risk_row <- function(t, z) c(sum(z$time>=t),sum(z$time==t & z$status==1))
km_manual <- sapply(split(d,d$node),function(z) {
  ts <- unique(z$time[z$status==1 & z$time<=60])
  rr <- vapply(ts,risk_row,numeric(2),z=z)
  prod(1-rr[2,]/rr[1,])
})
stopifnot(isTRUE(all.equal(unname(km_manual),s60$surv)))
parts <- vapply(unique(d$time[d$status==1]),function(t) {
  at <- d$time>=t
  fail <- d$time==t & d$status==1
  n <- sum(at); e <- sum(fail); p <- mean(d$ln_yesno[at])
  c(sum(d$ln_yesno[fail])-e*p, if(n>1) e*p*(1-p)*(n-e)/(n-1) else 0)
},numeric(2))
stopifnot(isTRUE(all.equal(sum(parts[1,])^2/sum(parts[2,]),lr_stat)))
# Independent Efron log partial likelihood, including tied failures.
x <- cbind(cc$ln_yesno,cc$age10,cc$pathsize)
times <- unique(cc$time[cc$status==1])
loss <- function(beta) {
  eta <- drop(x%*%beta)
  w <- exp(eta)
  -sum(vapply(times,function(t) {
    e <- cc$time==t & cc$status==1
    k <- sum(e)
    sum(eta[e])-sum(log(sum(w[cc$time>=t])-(seq_len(k)-1)*sum(w[e])/k))
  },numeric(1)))
}
v <- optim(rep(0,3),loss,method="BFGS",hessian=TRUE,control=list(reltol=1e-12))
stopifnot(v$convergence==0,max(abs(v$par-coef(cx)))<1e-4,
          max(abs(sqrt(diag(solve(v$hessian)))-sqrt(diag(vcov(cx)))))<1e-4)
cat("PASS: direct Kaplan–Meier, log-rank and Efron Cox checks\n")
print(km_manual)
print(lr_stat)
print(exp(v$par))
