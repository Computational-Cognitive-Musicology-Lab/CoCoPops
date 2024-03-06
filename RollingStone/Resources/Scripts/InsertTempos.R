library(data.table)
setwd("~/Bridge/Research/Data/CoCoPops/RollingStone/")

library(stringr)
tempos <- fread('Resources/Tempos.tsv')

tempos[, SongName := str_to_title(gsub("_", " ", V1)) |> str_replace_all(' +', '') ]
tempos[,Artist := str_replace_all(V2, ' +', '')]
tempos[,FileName := paste0(Artist, '_', SongName)]

library(stringdist)

hum <- dir('Data', pattern = '.*hum')

tempos <- tempos[-stringdistmatrix(hum, tempos$FileName) |> max.col()]
tempos$HumFile <- hum

insert <- function(fn, bpm) {
  lines <- readLines( paste0('Data/', fn)) 
  
  ##
  meterrec <- grep('^\\*M', lines)[1]
  
  
  bpm <- strsplit(bpm, split = ',')[[1]]
  if (length(bpm) > 1L) {
    cat('Multiple bpms in', fn ,'\n')
    bpm <- bpm[1]
  }
  
  newline <- lines[meterrec]
  newline <- str_replace_all(newline, '\\*M[^\t]+', paste0('*MM', bpm))
  
  newlines <- append(lines, newline, after = meterrec)
  
  writeLines(newlines, paste0('Data/tempoed_', fn))
  
  
}

tempos[, Map(insert, HumFile, V3)]
l