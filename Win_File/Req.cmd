::SINGULARITYOSINT - OSINT TOOL
::AUTHOR: Eliezer Carvalho
::License: GNU General Public License v1.0

@ECHO OFF

echo INSTALLING PYTHON REQUIREMENTS... DO NOT CLOSE THIS WINDOW MANUALLY.
START /B pip3 install -r requirements.txt 2>NUL >NUL
cd ../
echo path = %CD% >>SingularityOSINT/Configuration/Configuration.ini
echo Desktop>SingularityOSINT/Display/Display.txt
echo.
echo [+] REQUIREMENTS INSTALLED SUCCESSFULLY
