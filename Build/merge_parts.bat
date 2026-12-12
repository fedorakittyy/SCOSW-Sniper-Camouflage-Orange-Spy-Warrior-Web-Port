@echo off
echo Merging split game files...
copy /b BuildWebGL.data.part00+BuildWebGL.data.part01+BuildWebGL.data.part02+BuildWebGL.data.part03+BuildWebGL.data.part04+BuildWebGL.data.part05+BuildWebGL.data.part06+BuildWebGL.data.part07+BuildWebGL.data.part08+BuildWebGL.data.part09+BuildWebGL.data.part10+BuildWebGL.data.part11+BuildWebGL.data.part12 BuildWebGL.data
copy /b BuildWebGL.wasm.part00+BuildWebGL.wasm.part01+BuildWebGL.wasm.part02+BuildWebGL.wasm.part03+BuildWebGL.wasm.part04 BuildWebGL.wasm
echo Done! Files reassembled successfully.
pause
