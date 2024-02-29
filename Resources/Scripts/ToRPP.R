
# list(name = , attributes = c(), children = NULL)

rpp2lines <- function(name, rpp) {
  if (!length(rpp)) return(c(paste0('<', name), '>'))
  
  lines <- if (length(rpp$attributes)) paste0(name, ' ', paste(rpp$attributes, collapse = ' ')) else name
  
  if (length(rpp$children)) {
    
    
    children <- unlist(Map(rpp2lines, names(rpp$children), rpp$children))
    
    children <- paste0('  ', children)
    
    lines <- c(paste0('<', lines), children, '>')
    
  }
  
  lines
  
}

write.rpp <- function(rpp, file = NULL) {
  lines <- rpp2lines('REAPER_PROJECT', rpp)
  
  
  if (length(file)) writeLines(lines, file) else cat(lines, sep = '\n')
}


makeRPP <- function(timestamps) {
  tempos <- '    PT 0.000000000000 120.0000000000 1 262148 0 1'
  # PT 0.000000000000 120.0000000000 1 262148 0 1
  # PT 1.000000000000 120.0000000000 1 262149 0 5
  
  
  markers <- paste0('  MARKER 1 ', timestamps, seq_along(timestamps), '0 0 1 B {4F518F8E-E277-D6C8-4D6F-5306DBCA5494}')
}

REAPER_PROJECT <- list(attributes = c(.1, "6.25/linux-x86_64", 1707601275),
                       children = list(
                         'RIPPLE' = list(attributes=c(0)),
                         'GROUPOVERRIDE' = list(attributes=c(0, 0, 0)),
                         'AUTOXFADE' = list(attributes=c(1)),
                         'ENVATTACH' = list(attributes=c(1)),
                         'POOLEDENVATTACH' = list(attributes=c(0)),
                         'MIXERUIFLAGS' = list(attributes=c(11, 48)),
                         'PEAKGAIN' = list(attributes=c(1)),
                         'FEEDBACK' = list(attributes=c(0)),
                         'PANLAW' = list(attributes=c(1)),
                         'PROJOFFS' = list(attributes=c(0, 0, 0)),
                         'MAXPROJLEN' = list(attributes=c(0, 600)),
                         'GRID' = list(attributes=c(3199, 8, 1, 8, 1, 0, 0, 0)),
                         'TIMEMODE' = list(attributes=c(1, 5, -1, 30, 0, 0, -1)),
                         'VIDEO_CONFIG' = list(attributes=c(0, 0, 256)),
                         'PANMODE' = list(attributes=c(3)),
                         'CURSOR' = list(attributes=c(6)),
                         'ZOOM' = list(attributes=c(100, 0, 0)),
                         'VZOOMEX' = list(attributes=c(6, 0)),
                         'USE_REC_CFG' = list(attributes=c(0)),
                         'RECMODE' = list(attributes=c(1)),
                         'SMPTESYNC' = list(attributes=c(0, 30, 100, 40, 1000, 300, 0, 0, 1, 0, 0)),
                         'LOOP' = list(attributes=c(0)),
                         'LOOPGRAN' = list(attributes=c(0, 4)),
                         'RECORD_PATH' = list(attributes = c('', '')), 
                         'RECORD_CFG' = list(children = list('ZXZhdxAAA==' = list())),
                         'APPLYFX_CFG' = list(),
                         'RENDER_FILE' = list(attributes=c("")),
                         'RENDER_PATTERN' = list(attributes=c("")),
                         'RENDER_FMT' = list(attributes=c(0, 2, 0)),
                         'RENDER_1X' = list(attributes=c(0)),
                         'RENDER_RANGE' = list(attributes=c(1, 0, 0, 18, 1000)),
                         'RENDER_RESAMPLE' = list(attributes=c(3, 0, 1)),
                         'RENDER_ADDTOPROJ' = list(attributes=c(0)),
                         'RENDER_STEMS' = list(attributes=c(0)),
                         'RENDER_DITHER' = list(attributes=c(0)),
                         'TIMELOCKMODE' = list(attributes=c(0)),
                         'TEMPOENVLOCKMODE' = list(attributes=c(1)),
                         'ITEMMIX' = list(attributes=c(0)),
                         'DEFPITCHMODE' = list(attributes=c(589824, 0)),
                         'TAKELANE' = list(attributes=c(1)),
                         'SAMPLERATE' = list(attributes=c(44100, 0, 0)),
                         'RENDER_CFG' = list(),
                         'LOCK' = list(attributes = 1),
                         'METRONOME' = list(attributes = c(6, 2),
                                            children = list(
                                              'VOL' = list(attributes=c(0.25, 0.125)),
                                              'FREQ' = list(attributes=c(800, 1600, 1)),
                                              'BEATLEN' = list(attributes=c(4)),
                                              'SAMPLES' = list(attributes=c("", "")),
                                              'PATTERN' = list(attributes=c(2863311530, 2863311529)))),
                         'GLOBAL_AUTO' = list(attributes=c(-1)),
                         'TEMPO' = list(attributes=c(120, 4, 4)),
                         'PLAYRATE' = list(attributes=c(1, 0, 0.25, 4)),
                         'SELECTION' = list(attributes=c(10, 11)),
                         'SELECTION2' = list(attributes=c(10, 11)),
                         'MASTERAUTOMODE' = list(attributes=c(0)),
                         'MASTERTRACKHEIGHT' = list(attributes=c(0, 0)),
                         'MASTERPEAKCOL' = list(attributes=c(16576)),
                         'MASTERMUTESOLO' = list(attributes=c(0)),
                         'MASTERTRACKVIEW' = list(attributes=c(0, 0.6667, 0.5, 0.5, -1, -1, -1, 0, 0, 0, -1, -1, 0)),
                         'MASTERHWOUT' = list(attributes=c(0, 0, 1, 0, 0, 0, 0, -1)),
                         'MASTER_NCH' = list(attributes=c(2, 2)),
                         'MASTER_VOLUME' = list(attributes=c(1, 0, -1, -1, 1)),
                         'MASTER_FX' = list(attributes=c(1)),
                         'MASTER_SEL' = list(attributes=c(0)),
                         'MASTERPLAYSPEEDENV' = list(
                           children = list(
                             'EGUID' = list(attributes=c('{AE2DE076-72FD-079A-2D7A-6AD1DC7D27AB}')),
                             'ACT' = list(attributes=c(0, -1)),
                             'VIS' = list(attributes=c(0, 1, 1)),
                             'LANEHEIGHT' = list(attributes=c(0, 0)),
                             'ARM' = list(attributes=c(0)),
                             'DEFSHAPE' = list(attributes=c(0, -1, -1)))),
                         'TEMPOENVEX' = list(
                           children = list(
                           'EGUID' = list(attributes=c('{500BC8FC-B908-D7E6-EF51-D8C06A84988E}')),
                           'ACT' = list(attributes=c(1, -1)),
                           'VIS' = list(attributes=c(1, 0, 1)),
                           'LANEHEIGHT' = list(attributes=c(0, 0)),
                           'ARM' = list(attributes=c(0)),
                           'DEFSHAPE' = list(attributes=c(1, -1, -1)),
                           'PT' = list(attributes = c(0, 120, 1, 262148, 0, 1)))),
                         'PROJBAY' = list()))


appendMarkers <- function(rpp, timestamps) {
  names <- names(timestamps)
  if (is.null(names)) names <- character(length(timestamps))
  names <- paste0("'", names, "'")
  
  markers <- Map(\(time, name) list(attributes = list(1, time, name, 0, 0, 1, 'B', '{4F518F8E-E277-D6C8-4D6F-5306DBCA5494}')),
      timestamps, names)
  
  names(markers) <- rep('MARKER', length(markers))
  
  rpp$children <- c(rpp$children, markers)
  rpp
  
}


timestamps2rpp <- function(file, rppfile) {
  lines <- readLines(file)
  lines <- lines[!grepl('^!!', lines)]
  
  lines |> strsplit(split = '\t') |> stringi::stri_list2matrix() |> t() -> mat
  
  exclusive <-  mat[1, ]
  
  harm <- mat[ , exclusive == '**harm']
  timestamps <- as.numeric(mat[ , exclusive == '**timestamp'])
  
  harm <- harm[!is.na(timestamps)]
  timestamps <- timestamps[!is.na(timestamps)]
  
  appendMarkers(REAPER_PROJECT, setNames(timestamps, harm)) |> write.rpp(rppfile)
  
  
}