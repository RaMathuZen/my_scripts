#!/bin/bash

URL=$1
OUTPUT_FILE="podcast_output.wav"
PIPER_DIR="$HOME/xyz/piper"
VOICE="$HOME/xyz/en_US-amy-medium.onnx"

# 1. Download and extract main text
# 2. Feed text into Piper
# 3. Piper takes the text from stdin and outputs a wav file
trafilatura -u "$URL" | \
$PIPER_DIR/piper --model $VOICE --length_scale 1.2 --sentence_silence 0.2 --noise_scale 0.667 --output_file "$OUTPUT_FILE" 

echo "Audio saved to $OUTPUT_FILE"

# This is WIP
# More features needs to be added
