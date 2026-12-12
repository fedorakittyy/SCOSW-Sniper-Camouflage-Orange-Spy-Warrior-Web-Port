#!/usr/bin/env python3
import os, sys, glob, hashlib, json

def merge_file(base_name):
    script_dir = os.path.dirname(os.path.abspath(__file__))
    parts = sorted(glob.glob(os.path.join(script_dir, f"{base_name}.part*")))
    if not parts:
        print(f"No parts found for {base_name}")
        return
    out_path = os.path.join(script_dir, base_name)
    print(f"Merging {len(parts)} parts into {base_name}...")
    with open(out_path, "wb") as f_out:
        for p in parts:
            with open(p, "rb") as f_in:
                while True:
                    chunk = f_in.read(1024 * 1024 * 10)
                    if not chunk:
                        break
                    f_out.write(chunk)
    size = os.path.getsize(out_path)
    print(f"Reassembled {base_name} ({size} bytes).")

if __name__ == "__main__":
    merge_file("BuildWebGL.data")
    merge_file("BuildWebGL.wasm")
    print("All files merged successfully.")
