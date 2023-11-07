library(humdrumR)
setwd('~/Bridge/Research/Data/CoCoPops/Billboard/')

readHumdrum('Data/[^s].hum') -> bb

fermata <- function(x) if (any(grepl(';', x))) rep(NA_character_, length(x)) else x

bb[[,c('**kern', '**timestamp', '**harmony')]] -> bb

bb |> group_by(File, Record) |> mutate(Token2 = if (any(grepl(';', Token))) NA_character_ else Token) |> ungroup()  -> bb

bb |> 
  timeline(Exclusive = ifelse(Exclusive == 'harmony', 'harm', Exclusive)) |> 
  mutate(Timeline = ifelse(grepl('[qQ;]', Token2), NA, Timeline)) -> bb # make gracenotes NA


bb |>  select(Timeline, Token2) |>
  group_by(Filename, Record) |> 
  within(Beat = unique(Timeline[!is.na(Timeline)]), 
         Stamp = as.numeric(Token2[Exclusive == 'timestamp']), dataTypes = 'Dd') -> time

time |> ungroup() |> index2( , 1) -> time



getTempo <- function(beat, stamp) {
  if (sum(!is.na(stamp)) < 2) return(NA)
  beat <- beat[1:max(which(!is.na(stamp)))]
  
  beatrange <- range(beat, na.rm = TRUE)
  timerange <- range(stamp, na.rm = TRUE)
  if (diff(timerange) == 0 | diff(beatrange) == 0) return(NA)
  
  mps <- diff(beatrange) / diff(timerange)
  
  bpm <- round((mps * 4) * 60)
  bpm
}


time |> group_by(Filename) |> within(FormSegment <- cumsum(grepl('\\*>', Token)), dataTypes = 'DdI')  -> time

# time |> group_by(Filename, FormSegment) |> 
  # summarise(N = length(FormSegment), NStamps = sum(!is.na(Stamp)), NBars = length(unique(Bar)), Fermata = any(grepl(';', Token))) -> sections


time |> group_by(Filename, FormSegment) |> 
  mutate(Accept = sum(!is.na(Stamp)) >= 2 && (length(unique(Bar)) >= 8 | (max(Stamp, na.rm = TRUE) - min(Stamp, na.rm = TRUE)) >  10)) |>
  ungroup()|> 
  group_by(Filename) |> 
  within(FormSegment2 <- cumsum(changes(ifelse(FormSegment == 0, 1, FormSegment)) & Accept)) |> ungroup() -> time



# time |> group_by(Filename) |> within(FormSegment2 <- cumsum(changes(ifelse(FormSegment == 0, 1, FormSegment)) & Accept)) -> time


time |> group_by(Filename, FormSegment2) |> summarize(Tempo = getTempo(Beat, Stamp), N = length(Beat), NStamps = length(Stamp[!is.na(Stamp)])) -> bpms

time |> group_by(Filename, FormSegment2) |> mutate(Tempo = getTempo(Beat, Stamp)) -> bpmfiles

writeHumdrum(bpmfiles, prefix = 'bpms_')

