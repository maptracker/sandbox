#!/bin/bash

## Will cycle through all gzipped files in a target folder and grep
## for a pattern. Hacked on home system as demo for work colleague

USAGE="

./fileCycleAndGrep.sh 'some text' some/folder/with/gzipfiles > matches.txt

"

pattern="$1" # The pattern we want to find
srcdir="$2"  # The folder we will look in

## Echo to STDERR
##  https://stackoverflow.com/a/23550347

if [[ -z "$pattern" ]]; then
    >&2 echo "
Please provide the text pattern to look for as the first argument
"
    exit
fi

if [[ -z "$srcdir" ]]; then
    >&2 echo "
Please provide the folder of interest as the second argument
"
    exit
fi

## Find all gz files at some level below source directory:
found=$(find "$srcdir" -iname '*.gz')

## Recalling file cycling from another of my scripts
##   https://github.com/VCF/Helpers/blob/master/graphics/shrinkImages.sh#L149-L151

IFS=$'\n' read -rd '' -a SPLITLINES <<< "$found"
for file in "${SPLITLINES[@]}"; do
    ## path="$srcdir/$file"
    ## Just note which file we're checking (STDERR)
    >&2 echo "Checking: $file"
    ## decompress and check for matches (STDOUT)
    gunzip -c "$file" | grep -i "$pattern"
done


############ Notes ############

## Dictionary file
##   https://en.wikipedia.org/wiki/Words_(Unix)
##   wc -l /usr/share/dict/american-english-insane  --> 663473
## Selecting random lines
##   https://stackoverflow.com/a/15065490

## Generating some random gzipped text from dictionary
function gzipRandomWordFile {
    ## Epoch seconds: https://stackoverflow.com/a/1092643
    now="$(date +%s)"
    path="50-words_${now}.gz"
    dict="/usr/share/dict/american-english-insane"
    ## Get 50 random words, gzip them, name file by epoch sec
    shuf -n 50 "$dict" | gzip -c > "$path"
    echo "Random words: $path
  gunzip -c '$path'"
}

