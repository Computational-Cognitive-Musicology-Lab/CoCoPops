
# RPP file as nested list ----

rpp2lines <- function(name, rpp) {
  # render the nested list as lines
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



## Create an empty RPP project ----

rpp <- function() {
  list(attributes = c(.1, "6.25/linux-x86_64", 1707601275),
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
                         'GRID' = list(attributes=c(3455, 8, 1, 8, 1, 0, 0, 0)), # this controls snap to grid
                         'TIMEMODE' = list(attributes=c(3, 5, 3, 30, 0, 0, -1)),
                         'VIDEO_CONFIG' = list(attributes=c(0, 0, 256)),
                         'PANMODE' = list(attributes=c(3)),
                         'CURSOR' = list(attributes=c(2.5)),
                         'ZOOM' = list(attributes=c(100, 0, 0)),
                         'VZOOMEX' = list(attributes=c(6, 0)),
                         'USE_REC_CFG' = list(attributes=c(0)),
                         'RECMODE' = list(attributes=c(1)),
                         'SMPTESYNC' = list(attributes=c(0, 30, 100, 40, 1000, 300, 0, 0, 1, 0, 0)),
                         'LOOP' = list(attributes=c(0)),
                         'LOOPGRAN' = list(attributes=c(0, 4)),
                         'RECORD_PATH' = list(attributes = c('', '')), 
                         # 'RECORD_CFG' = list(children = list('ZXZhdxAAA==' = list())),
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
}

## Create a track, given a source ----

track <- function(src) {
  list(children = list(
    Name = list(attributes = c(gsub('\\..*$', '', src))),
    PEAKCOL = list(attributes = 16576),
    BEAT = list(attributes = c(-1)),
    AUTOMODE = list(attributes = c(0)),
    VOLPAN = list(attributes = c(1, 0, -1, -1, 1)),
    MUTESOLO = list(attributes = c(0, 0, 0)),
    IPHASE = list(attributes = c(0)),
    PLAYOFFS = list(attributes = c(0, 1)),
    ISBUS = list(attributes = c(0, 0)),
    BUSCOMP = list(attributes = c(0, 0, 0, 0, 0)),
    SHOWINMIX = list(attributes = c(1, 0.6667, 0.5, 1, 0.5, -1, -1, -1)),
    FREEMODE = list(attributes = c(0)),
    SEL = list(attributes = c(1)),
    REC = list(attributes = c(0, 0, 1, 0, 0, 0, 0)),
    VU = list(attributes = c(2)),
    TRACKHEIGHT = list(attributes = c(0, 0, 0, 0, 0, 0)),
    INQ = list(attributes = c(0, 0, 0, 0.5, 100, 0, 0, 100)),
    NCHAN = list(attributes = c(2)),
    FX = list(attributes = c(1)),
    # TRACKID list(attributesCC20CC8F-F21A-7770-6CE3-81C9798C259A})),
    PERF = list(attributes = c(0)),
    MIDIOUT = list(attributes = c(-1)),
    MAINSEND = list(attributes = c(1, 0)),
    ITEM = list(children = list(
      POSITION = list(attributes = c(0)),
      SNAPOFFS = list(attributes = c(0)),
      LENGTH = list(attributes = c(324.64)),
      LOOP = list(attributes = c(0)),
      ALLTAKES = list(attributes = c(0)),
      FADEIN = list(attributes = c(1, 0.01, 0, 1, 0, 0, 0)),
      FADEOUT = list(attributes = c(1, 0.01, 0, 1, 0, 0, 0)),
      MUTE = list(attributes = c(0, 0)),
      SEL = list(attributes = c(0)),
      # IGUID {87F77514-112D-70B3-E9B3-2650F19AF60A})),
      IID = list(attributes = c(1)),
      NAME = list(attributes = src),
      VOLPAN = list(attributes = c(1, 0, 1, -1)),
      SOFFS = list(attributes = c(0)),
      PLAYRATE = list(attributes = c(1, 1, 0, -1, 0, 0.0025)),
      CHANMODE = list(attributes = c(0)),
      # GUID {EF365454-A36F-8298-DFA8-AB7AD055E7B0}
      SOURCE = list(attributes = 'MP3',
                    children = list(File = list(attributes = src)))
      
    )))
    
  )
}


## Modify rpp file ----

appendTrack <- function(rpp, src) {
  if (!file.exists(src)) {
     message("no matching audio file ", src)
     return(rpp)
  }

  rpp$children$Track <- track(src)
  rpp
}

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


# Parsing/Unparsing humdrum files ----

extractFromHumdrum <- function(humfile, fillHarm = FALSE) {
  # This function pulls timestamps and harmonies out of a humdrum file,
  # and returns a function that puts timestamps back IN to the same humdrum file
  lines <- readLines(humfile)
  local <- !grepl('^!!', lines)
  
  lines[local] |> strsplit(split = '\t') |> stringi::stri_list2matrix() |> t() -> mat
  
  exclusive <-  mat[1, ]
  
  harm <- mat[ , which(exclusive == '**harm')[1]]
  
  timestamps <- suppressWarnings(as.numeric(mat[ , exclusive == '**timestamp']))
  
  if (fillHarm) {
    D <- !grepl('^[!=*.]', harm)
    missingStamp <- D & is.na(timestamps)
    
    prev <- unlist(tapply(timestamps, cumsum(!is.na(timestamps)), \(x) rep(x[1], length(x))))
    Next <- rev(unlist(tapply(rev(timestamps), cumsum(!is.na(rev(timestamps))), \(x) rep(x[1], length(x)))))
    
    interpPos <- unlist(tapply(timestamps, paste0(prev, '.', Next), seq_along)) - 1
    interpLen <- unlist(tapply(timestamps, paste0(prev, '.', Next), \(x) rep(length(x), length(x))))
    
    interp <- ((Next - prev) / interpLen) * interpPos
    
    timestamps[missingStamp] <- prev[missingStamp] + interp[missingStamp]
    
    
    harm[missingStamp] <- paste0(harm[missingStamp], '_X')
    
  } else {
    D <- !is.na(timestamps)
  }
  
  rehum <- function(newstamps, newharm) {
    
    if (length(newstamps) != sum(D)) stop("The number of new time stamps is off by ", length(newstamps) - sum(D))
    
    newstamps[grepl('_X', newharm)] <- '.'
    
    mat[D, exclusive == '**timestamp'] <- newstamps
    
    lines[local] <- apply(mat, 1, paste, collapse = '\t')
    
    writeLines(lines, humfile)
  }
  
  
  mp3file <- gsub('Data', 'Audio', gsub('\\.[a-z.]*$', '.mp3', humfile))
  rppfile <- gsub('\\..*$', '.RPP', basename(humfile))
  
  
  list(HumFile = humfile, MP3File = mp3file, RPPFile = rppfile,
       ReHum = rehum, Stamps = timestamps[D], Harm = harm[D])
}



genRPP <- function(preppedFile) {

  rpp() |>
    appendMarkers(setNames(preppedFile$Stamps, preppedFile$Harm)) |>
    appendTrack(preppedFile$MP3File) |>
    write.rpp(preppedFile$RPPFile)
  

}


extractFromRPP <- function(rppfile) {
  rpplines <- readLines(rppfile)
  
  markers <- gsub('^  *', '', rpplines[grepl('^  *MARKER', rpplines)])
  
  markers <- strsplit(markers, split = ' ')
  
  newtimestamps <- sapply(markers, '[', 3) |> as.numeric() |> round(3)
  harm <- sapply(markers, '[', 4)
  
  
  data.frame(Stamps = newtimestamps, Harm = gsub("'", '', harm))
}


# Full pipeline Hum -> RPP -> Hum


editTimeStamps <- function(humfile, fillHarm = FALSE) {
  
  parsedHum <- extractFromHumdrum(humfile, fillHarm = fillHarm)
  
  
  genRPP(parsedHum)
  
  system(paste0('reaper ', parsedHum$RPPFile))
  
  response <- readline(paste0('When you are done, save and close the RPP file.\n', '\tIf you want to incorporate your edits, type "save" then hit enter.\n', "\tOtherwise, just press enter.\n"))
  
  if (response == 'save') {
    new <- extractFromRPP(parsedHum$RPPFile)
    
    if (length(parsedHum$Harm) != length(new$Harm)) {
      message("Something has gone wrong, the harm tokens in the saved rpp file don't match the original ones in the humdrum file.")
    } else {
      
      parsedHum$ReHum(new$Stamps, new$Harm)
    }
  }
  
  if (response != 'keep') {
    rmfiles <- dir(pattern = parsedHum$RPPFile)
    file.remove(rmfiles)
  }
  
  
}
