library(humdrumR) # using humdrumR 0.7.0.4
setwd('~/Bridge/Research/Data/CoCoPops/Billboard/')

readHumdrum('Data/^[^b].*hum') -> bb

fermata <- function(x) if (any(grepl(';', x))) rep(NA_character_, length(x)) else x

bb[[,c('**kern', '**timestamp', '**harmony')]] -> bb

bb |> group_by(File, Record) |> mutate(Token2 = fermata(Token)) |> ungroup()  -> bb

bb |> 
  timeline() |> 
  mutate(Timeline = ifelse(grepl('[qQ;]', Token2), NA, Timeline)) -> bb # make gracenotes NA


bb |>  select(Timeline, Token2) |>
  group_by(Filename, Record) |> 
  within(Beat = unique(Timeline[!is.na(Timeline)]), 
         Stamp = as.numeric(Token2[Exclusive == 'timestamp']), dataTypes = 'Dd') -> time

time |> ungroup() |> index2( , 1) -> time



getTempo <- function(beat, stamp, digits= 0) {
  if (sum(!is.na(stamp)) < 2) return(NA)
  beat <- beat[1:max(which(!is.na(stamp)))]
  
  beatrange <- range(beat, na.rm = TRUE)
  timerange <- range(stamp, na.rm = TRUE)
  if (diff(timerange) == 0 | diff(beatrange) == 0) return(NA)
  
  mps <- diff(beatrange) / diff(timerange)
  
  bpm <- round((mps * 4) * 60, digits)
  bpm
}

getTempos <- function(beat, stamp, digits = 0) {
  # this function gets one tempo PER timestamp
  
  i <- !is.na(stamp) & !is.na(beat)
  
  beat_diff <- tail(beat[i], -1) - head(beat[i], -1)
  stamp_diff <- tail(stamp[i], -1) - head(stamp[i], -1)
  
  mps <- beat_diff / stamp_diff # measures per second
  
  bpm <- c(round((mps * 4) * 60, digits),
           NA) #padding
  
  output <- rep(NA_real_, length(beat))
  
  output[i] <- bpm
  
  output
  
  
}

time |> group_by(Filename) |> mutate(Tempo = getTempos(Beat, Stamp)) |> ungroup() -> time

### using formal segments

time |> group_by(Filename) |> within(FormSegment <- cumsum(grepl('\\*>', Token)), dataTypes = 'DdI')  -> time

# time |> group_by(Filename, FormSegment) |> 
  # summarise(N = length(FormSegment), NStamps = sum(!is.na(Stamp)), NBars = length(unique(Bar)), Fermata = any(grepl(';', Token))) -> sections


time |> group_by(Filename, FormSegment) |> 
  mutate(Accept = sum(!is.na(Stamp)) >= 2 && (length(unique(Bar)) >= 8 | (max(Stamp, na.rm = TRUE) - min(Stamp, na.rm = TRUE)) >  10)) |>
  ungroup()|> 
  group_by(Filename) |> 
  within(FormSegment2 <- cumsum(changes(pmin(ifelse(FormSegment == 0, 1, FormSegment), max(FormSegment) - 1)) & Accept)) |> ungroup() -> time



# time |> group_by(Filename) |> within(FormSegment2 <- cumsum(changes(ifelse(FormSegment == 0, 1, FormSegment)) & Accept)) -> time


time |> group_by(Filename, FormSegment2) |> summarize(Tempo = getTempo(Beat, Stamp), N = length(Beat), NStamps = length(Stamp[!is.na(Stamp)])) -> bpms

time |> group_by(Filename, FormSegment2) |> mutate(Tempo = getTempo(Beat, Stamp)) -> bpmfiles

### Rolling windows

tempoWindows <- function(beat, stamp, n = 5, expand = FALSE) {
  stampi <- which(!is.na(stamp))
  
  sapply(1:(length(stampi) - n), \(i) {
    ran <- stampi[i]:stampi[i + n - 1]
    getTempo(beat[ran], stamp[ran], digits = 10)
    
  }) -> bpms
  if (expand) {
    bpms <- rep(bpms, diff(stampi) |> head(n = 1 - n))
    bpms <- c(bpms, rep(NA, length(beat) - length(bpms)))
    
    if (length(bpms) != length(beat)) browser()
  }
  bpms
  
}

time |> group_by(Filename) |> with(Tempo = tempoWindows(Beat, Stamp, expand=F),drop=F) -> bpms

time |> group_by(Filename) |> mutate(Tempo = tempoWindows(Beat, Stamp, expand = TRUE)) -> bpmfiles

# simplify bpms
bpmfiles |> mutate(Tempo2 = {
  form <- FormSegment2
  ## first, split up segments that are too unstable
  sds <- tapply(Tempo, form, \(x) diff(range(x)))
  bad <- sds > 2
  shift <- .5
  while(any(bad) & shift <=.975) {
    form <- ifelse(form %in% as.numeric(names(bad)[which(!bad)]), 
                       tapply(Tempo, form, 
                              FUN = \(x) {
                                seq_along(x) == (1 + which.max(diff(x))) | seq_along(x) == 1
                                }) |> unlist(), 
                       changes(form))
    form <- cumsum(form)
    sds <- tapply(Tempo, form, \(x) diff(range(x)))
    bad <- sds > 2
    shift <- shift + (1 - shift) / 2
    
    
    
  }
  
  bpms <- tapply(Tempo, form, mean)
  
  # combined similar groups
  
  form <- cumsum(!seq_along(bpms) %in% (1 + which(abs(diff(bpms)) < 1)))[match(form, seq_along(bpms))]
  bpms <- tapply(Tempo, form, mean)
  
  round(bpms)[form]
}) -> bpmfiles


writeHumdrum(bpmfiles |> select(Tempo2), prefix = 'bpms_')
