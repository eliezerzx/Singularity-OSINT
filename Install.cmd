::SINGULARITYOSINT - OSINT TOOL
::AUTHOR: Eliezer Carvalho
::License: GNU General Public License v1.0

@ECHO OFF

powershell -executionpolicy bypass -file ./Win_File/Install.ps1
powershell ./Win_File/Install.ps1
exit
