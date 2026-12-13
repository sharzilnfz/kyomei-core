#!/bin/bash
set -euo pipefail
# Run in a kyomei-core clone containing both commits. Build only the shared workloads.
base=${1:?pass the upstream commit}
head=${2:?pass the proposed commit}
out=${3:-results}
mkdir -p "$out"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for side in base head; do
    dir="$work/$side"
    mkdir -p "$dir"
    git archive "${!side}" Package.swift Sources Tests | tar -x -C "$dir"
    mkdir -p "$dir/Benchmarks/SoundcoreBenchmarks"
    git show "$head:Benchmarks/SoundcoreBenchmarks/main.swift" | sed '/^var a3947SingleStepGoal/,$d' > "$dir/Benchmarks/SoundcoreBenchmarks/main.swift"
    if ! grep -q 'name: "SoundcoreBenchmarks"' "$dir/Package.swift"; then
        sed -i '' '/^    targets: \[$/a\
        .executableTarget(name: "SoundcoreBenchmarks", dependencies: ["SoundcoreKit"], path: "Benchmarks/SoundcoreBenchmarks"),
' "$dir/Package.swift"
    fi
    (cd "$dir" && swift build -c release --product SoundcoreBenchmarks && cp "$(swift build -c release --show-bin-path)/SoundcoreBenchmarks" ../"$side-bin")
done
cmp "$work"/{base,head}/Benchmarks/SoundcoreBenchmarks/main.swift
for round in 1 2 3 4 5 6; do
    order="base head"
    if ((round % 2 == 0)); then order="head base"; fi
    for side in $order; do
        "$work/$side-bin" > "$out/$side-$round.txt"
        grep -Fx 'checksum=172059840' "$out/$side-$round.txt"
    done
done
