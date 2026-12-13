library(DataTidyGelaDURT)
adult <- data_tidy_clin_adult
infant <- data_tidy_clin_infant
stopifnot(nrow(adult) == 25L, nrow(infant) == 78L,
          !anyNA(adult), !anyNA(infant),
          !anyDuplicated(c(adult$pid, infant$pid)),
          all(adult$age == "adult"), all(infant$age == "infant"))

for (x in list(data_tidy_freq, data_tidy_freq_ifng, data_tidy_hladr_infant)) {
  stopifnot(!anyNA(x), !anyDuplicated(x[-ncol(x)]))
  i <- match(x$pid, infant$pid)
  stopifnot(all(x$bcg[!is.na(i)] == infant$bcg[i[!is.na(i)]]),
            all(x$pid[is.na(i)] %in% adult$pid),
            all(x$bcg[is.na(i)] %in% c("before", "after")))
}
stopifnot(nrow(data_tidy_freq) == 720L,
          nrow(data_tidy_freq_ifng) == 284L,
          nrow(data_tidy_hladr_infant) == 315L)

h <- data_tidy_hladr_adult
stopifnot(nrow(h) == 500L, !anyDuplicated(h[c("pid", "pop", "days")]),
          setequal(h$pid, adult$pid), setequal(h$days, c(0, 21, 35, 365)),
          sum(is.na(h$hladr_mfi)) == 2L)

# Infant memory row labels are reused across arms. Never link them by pid alone.
m <- data_tidy_mem
stopifnot(nrow(m) == 2400L, sum(is.na(m$freq)) == 15L,
          !anyDuplicated(m[c("age", "grp", "pid", "pop", "pop_sub")]))
freq <- c(data_tidy_freq$freq, data_tidy_freq_ifng$freq_ifng, m$freq)
stopifnot(all(freq >= 0 & freq <= 100, na.rm = TRUE))

labels <- unique(m[m$age == "infant", c("pid", "grp")])
stopifnot(nrow(labels) == 50L, length(unique(labels$pid)) == 25L,
          setequal(labels$grp, c("bcg", "no bcg")), all(table(labels) == 1L))
