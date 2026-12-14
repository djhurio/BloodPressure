# BloodPressure

# Noklusētās opcijas
options(encoding = "UTF-8")
options(max.print = 10e3)
options(datatable.integer64 = "integer64")
options(datatable.keepLeadingZeros = TRUE)

# Packages
require(data.table)
# require(bit64)
require(openxlsx)

# Reset
rm(list = ls())
gc()

# Data
# dat <- fread("data/BloodPressure_09-07-2020.txt", select = 1:5)
dat <- list.files(path = "data",
                  pattern = "HealthManagerApp_DataExport-2022-01-24.csv",
                  full.names = T) |> max() |> fread(skip = "Date")
# setnames(dat, c("SYS", "DIA", "PUL", "time", "zone"))
str(dat)

dat[, datums := as.IDate(Date)]
dat[, laiks  := as.ITime(Time)]

dat[, neddiena := factor(wday(datums), c(2:7, 1),
                         c("P", "O", "T", "C", "P", "Se", "Sv"))]

dat <- dat[!(datums == "2022-01-09" & Time == "11:01")]

dat[, daytime := as.integer(laiks) %between% as.ITime(c("03:00", "18:00"))]
dat[, daytime := factor(daytime, c(T, F), c("rīts", "vakars"))]
dat[, .N, keyby = .(daytime)]

setorder(dat, datums, laiks)

dat[, nr := seq_len(.N), by = .(datums, daytime)]

names(dat)
dat2 <- dcast.data.table(data = dat,
              formula = datums + neddiena + nr ~ daytime,
              value.var = c("laiks", "Sys.", "Dia.", "Pulse", "MAP"))
key(dat2)


setcolorder(dat2, c(key(dat2),
                    grep("rīts",   names(dat2), value = T),
                    grep("vakars", names(dat2), value = T)))

dat2

fn <- sprintf("Mārtiņš_Liberts_spiediens_%s.xlsx", Sys.Date())

write.xlsx(x = list("rīts un vakars" = dat2,
                    "visi mērījumi"  = dat),
           file = fn, overwrite = T)
