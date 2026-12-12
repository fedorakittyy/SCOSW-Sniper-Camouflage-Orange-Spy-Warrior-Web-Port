#!/bin/bash
set -e
echo "Merging split game files..."
cat BuildWebGL.data.part* > BuildWebGL.data
cat BuildWebGL.wasm.part* > BuildWebGL.wasm
echo "Done! Files reassembled successfully."
