@echo off
rem Builds RegionMergeNative.dll with Zig (https://ziglang.org). Run from this folder.
cd /d "%~dp0"
zig cc -target x86_64-windows-gnu -O2 -shared -s -o RegionMergeNative.dll region_merge_native.c worker_distance.S || exit /b 1
echo Built RegionMergeNative.dll - copy it to ue4ss\Mods\RegionMerge\
