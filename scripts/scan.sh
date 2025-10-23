#!/usr/bin/env bash
set -euo pipefail

# Usage: ./scripts/scan.sh <target>

target="${1:-web}"
timestamp="$(date +%Y%m%d-%H%M%S)"
outdir="/reports/${target}"
mkdir -p "$outdir"

echo "[+] Running fast discovery scan on ${target}"
nmap -T4 -F -sV -sC -oA "${outdir}/fast-${timestamp}" "$target"

echo "[+] Running full TCP scan on ${target} (this can take a while)"
nmap -T4 -p- -sV -sC -oA "${outdir}/fulltcp-${timestamp}" "$target"

echo "[+] Running common UDP scan on ${target}"
nmap -T4 -sU --top-ports 100 -oA "${outdir}/udp-top100-${timestamp}" "$target"

echo "[+] Completed. Reports at ${outdir}"


