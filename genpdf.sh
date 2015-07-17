#!/bin/sh
pandoc -r markdown_github -w markdown -o tmp.md Helium-Getting-Started-Guide.md
pandoc -S -o Helium-Getting-Started-Guide.pdf Helium-Getting-Started-Guide.yaml tmp.md

