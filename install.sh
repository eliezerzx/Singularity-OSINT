#!/bin/bash
# SINGULARITYOSINT - OSINT TOOL
# AUTHOR: Eliezer Carvalho
# License: GNU General Public License v1.0

. /etc/os-release
DIST="$ID"
BLUE=$(tput setaf 6)
GREEN=$(tput setaf 2)
WHITE=$(tput setaf 15)
LIGHTGREEN=$(tput setaf 10)
RED=$(tput setaf 1)
ROOT=$(id -u)

function Check_Root {
	if [ $ROOT -ne 0 ];
		then
		clear
		banner
		printf "${RED}\n\n[!]${WHITE}SORRY THIS SCRIPT MUST BE EXECUTED AS ROOT\n\n"
		exit 1
	fi
	installer
}

function banner {
	clear
	printf "${BLUE}"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠖⠃⠀⠀⠀⡁⠀⠀⠀⠀⠀⠐⠆⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡠⢔⡤⠊⠁⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⠁⠀⠀⠘⠁⢀⠀⠀⠀⠀⢈⠓⠂⠠⡄⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣶⠿⠞⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠒⠁⠀⠠⡚⠁⢀⣙⣀⣈⡩⠬⢁⠀⢑⠶⠤⡆⠤⡀⠀⠀⠀⠀⠀⠀⢀⠴⢲⣋⣽⣷⠟⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠀⢠⠀⠀⣶⠃⠗⣡⣶⣮⣿⡿⠿⠿⢿⣿⣷⣶⣤⣤⠤⠴⠦⠬⣤⣤⠄⣉⠉⠝⢲⣿⡷⠻⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠁⡀⡸⠁⣰⣿⡿⠛⠋⣁⡀⠤⠤⢄⡀⠈⠛⢯⣿⣟⣾⣶⣶⣮⣭⣵⣾⣿⣟⠿⠉⢨⠖⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠀⢠⠳⡧⣻⡿⠋⢀⠒⠉⠀⠀⠀⠀⠀⠀⠉⠢⠀⠀⠙⠛⣻⣿⣿⣿⢿⣿⣿⠟⡱⠖⠊⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⢠⣧⠓⣾⣿⠁⠀⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⢦⣠⣾⣿⠿⣿⣿⣿⡿⣫⠏⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠂⢃⣸⣿⠇⢠⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣴⣿⠟⢿⠁⠸⡿⣿⣯⡶⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⢘⡄⠘⣿⣿⠀⠸⡀⠀⠀⠀⠀⠀⢀⣀⣴⣾⣿⡿⡟⡋⠐⡇⠀⢸⣿⣿⠃⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢡⠘⢰⣿⡿⡆⠀⣇⠀⣀⣠⣤⣶⣿⢷⢟⠻⠀⠈⠀⠀⠀⡇⠀⣼⣿⣿⠂⠀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠔⢀⡴⢯⣾⠟⡏⢀⣠⣿⣿⣿⣟⢟⡋⠅⠘⠉⠀⠀⠀⠀⢀⠀⠁⢠⣿⣟⠃⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠞⣻⣷⡿⢙⣩⣶⡿⠿⠛⠉⠑⢡⡁⠀⠀⠀⠀⠀⠀⢀⠔⠁⠀⣰⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣡⣾⣥⣾⢫⡦⠾⠛⠙⠉⠀⠀⢀⣀⠀⠈⠙⠓⠦⠤⠤⠀⠘⠁⢀⡤⣾⡿⠏⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⠀⠀⠔⣴⣾⣿⣿⢟⢝⠢⠃⢀⣤⢴⣾⣮⣷⣶⢿⣶⡤⣐⡀⠀⣠⣤⢶⣪⣿⣿⡿⠟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⠀⠀⠀⡀⣦⣾⡿⡛⠵⠺⢈⡠⠶⠿⠥⠥⡭⠉⠉⢱⡛⠻⠿⣿⣿⣿⣿⣿⠿⠿⠿⠟⠭⠛⠂⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⠀⠀⠀⢀⢴⠕⣋⠝⠕⠐⠀⠔⠉⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠁⠉⠁⠁⠁⠁⠈⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	echo "⢀⣠⠁⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
	printf "${WHITE}"
	echo "╔══════════════════════════════════════════════════════════╗"
	printf "${LIGHTGREEN}"
	echo "║         S I N G U L A R I T Y  O S I N T                ║"
	printf "${WHITE}"
	echo "║         [ OSINT Information Gathering Tool ]             ║"
	printf "${GREEN}"
	echo "║         Author: Eliezer Carvalho  |  GPL v1.0           ║"
	printf "${WHITE}"
	echo "╚══════════════════════════════════════════════════════════╝"
	echo ""
}

function Preference {
	printf "${WHITE}\nSELECT YOUR GUI-DEFAULT LANGUAGE\n(1)ENGLISH\n(2)PORTUGUÊS\n(3)ESPAÑOL\n\n"
	read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Language
	while [ "$Language" == "" ];
		do
		printf "${WHITE}\nSELECT YOUR GUI-DEFAULT LANGUAGE\n(1)ENGLISH\n(2)PORTUGUÊS\n(3)ESPAÑOL\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Language
	done
	if [ $Language == 1 ]; then
		echo '{
    "Language":{
        "Preference":"English"
    }
}'>GUI/Language/Language.json
		mode="ENGLISH"
	elif [ $Language == 2 ]; then
		echo '{
    "Language":{
        "Preference":"Portuguese"
    }
}'>GUI/Language/Language.json
		mode="PORTUGUÊS"
	elif [ $Language == 3 ]; then
		echo '{
    "Language":{
        "Preference":"Spanish"
    }
}'>GUI/Language/Language.json
		mode="ESPAÑOL"
	fi
	printf "\n${WHITE}GUI-LANGUAGE:${GREEN}$mode\n"

	printf "${WHITE}\nSELECT YOUR GUI-DEFAULT THEME\n(1)LIGHT\n(2)DARK\n(3)HIGH-CONTRAST\n\n"
	read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Theme
	while [ "$Theme" == "" ];
		do
		printf "${WHITE}\nSELECT YOUR GUI-DEFAULT THEME\n(1)LIGHT\n(2)DARK\n(3)HIGH-CONTRAST\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Theme
	done
	if [ $Theme == 1 ]; then
		echo '{
    "Color":{
        "Background":"Light"
    }
}'>GUI/Theme/Mode.json
		mode="LIGHT"
	elif [ $Theme == 2 ]; then
		echo '{
    "Color":{
        "Background":"Dark"
    }
}'>GUI/Theme/Mode.json
		mode="DARK"
	elif [ $Theme == 3 ]; then
		echo '{
    "Color":{
        "Background":"High-Contrast"
    }
}'>GUI/Theme/Mode.json
		mode="HIGH-CONTRAST"
	fi
	printf "\n${WHITE}GUI-THEME:${GREEN}$mode\n"
}

function Packet_Installer {
	sudo apt-get install git -y &> /dev/null | printf "${WHITE}\nINSTALLING GIT\n"
	sudo apt-get install python3 -y &> /dev/null | printf "${WHITE}\nINSTALLING PYTHON3\n"
	sudo apt-get install python3-pip -y &> /dev/null | printf "${WHITE}\nINSTALLING PIP\n"
	sudo apt-get install whois -y &> /dev/null | printf "${WHITE}\nINSTALLING WHOIS\n"
	sudo apt-get install inetutils-traceroute -y &> /dev/null | printf "${WHITE}\nINSTALLING TRACEROUTE\n"
	sudo apt-get install php -y &> /dev/null | printf "${WHITE}\nINSTALLING PHP\n"
	sudo apt-get install wkhtmltopdf -y &> /dev/null | printf "${WHITE}\nINSTALLING WKHTMLTOPDF\n"
	sudo pip3 install -r requirements.txt &> /dev/null | printf "${BLUE}\nINSTALLING PYTHON REQUIREMENTS...\n"
	printf "${GREEN}\n\n[+]${WHITE}REQUIREMENTS INSTALLED SUCCESSFULLY${GREEN}[+]\n"
}

function Mail_Options {
	printf "${BLUE}\n\n[?]${WHITE}WOULD YOU LIKE TO ENABLE EMAIL NOTIFICATIONS? (1)YES (2)NO\n\n"
	read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Opt
	while [ "$Opt" == "" ];
		do
		printf "${BLUE}\n[?]${WHITE}WOULD YOU LIKE TO ENABLE EMAIL NOTIFICATIONS? (1)YES (2)NO\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Opt
	done
	if [ $Opt == 1 ]; then
		status="Enabled"
		printf "${WHITE}\n\nINSERT YOUR SENDER EMAIL\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" recipient
		while [ "$recipient" == "" ];
			do
			printf "${WHITE}\nINSERT YOUR SENDER EMAIL\n\n"
			read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" recipient
		done
		printf "${WHITE}\nINSERT YOUR EMAIL PASSWORD\n\n"
		read -sp"$GREEN[#SINGULARITYOSINT#]$WHITE-->" password
		while [ "$password" == "" ];
			do
			printf "${WHITE}\nINSERT YOUR EMAIL PASSWORD\n\n"
			read -sp"$GREEN[#SINGULARITYOSINT#]$WHITE-->" password
		done
		printf "${WHITE}\n\nINSERT YOUR DESTINATION EMAIL\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" destination
		while [ "$destination" == "" ];
			do
			printf "${WHITE}\nINSERT YOUR DESTINATION EMAIL\n\n"
			read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" destination
		done
		printf "${WHITE}\nINSERT YOUR SMTP SERVER (ex: smtp.gmail.com)\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" server
		while [ "$server" == "" ];
			do
			printf "${WHITE}\nINSERT YOUR SMTP SERVER\n\n"
			read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" server
		done
		printf "${WHITE}\nINSERT YOUR SMTP PORT (ex: 587)\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" port
		while [ "$port" == "" ];
			do
			printf "${WHITE}\nINSERT YOUR SMTP PORT\n\n"
			read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" port
		done
	elif [ $Opt == 2 ]; then
		printf "${GREEN}\n[+]${WHITE}SKIPPING...\n"
		status="Disabled"
		recipient="None"
		password="None"
		destination="None"
		server="None"
		port="None"
	else
		Mail_Options
	fi
}

function Options {
	printf "${WHITE}\nINSERT YOUR UPDATE PASSWORD\n\n"
	read -sp"$GREEN[#SINGULARITYOSINT#]$WHITE-->" up_pass
	while [ "$up_pass" == "" ];
		do
		printf "${WHITE}\nINSERT YOUR UPDATE PASSWORD\n\n"
		read -sp"$GREEN[#SINGULARITYOSINT#]$WHITE-->" up_pass
	done
	printf "${WHITE}\n\nINSERT YOUR WHOIS XML API KEY (LEAVE EMPTY IF YOU DON'T HAVE ONE)\n\n"
	read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" key
	if [ "$key" == "" ]; then
		key="None"
	fi
	printf "${WHITE}\n\nINSERT YOUR PROXY LIST FULL PATH (LEAVE EMPTY TO USE THE DEFAULT LIST)\n\n"
	read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" proxies
	if [ "$proxies" == "" ]; then
		proxies="Proxies/Proxy_list.txt"
	fi
	printf "${WHITE}\n\nWOULD YOU LIKE TO SAVE YOUR LOG SESSIONS? (1)YES (2)NO\n\n"
	read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Logs
	while [ "$Logs" == "" ];
		do
		printf "${WHITE}\nWOULD YOU LIKE TO SAVE YOUR LOG SESSIONS? (1)YES (2)NO\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Logs
	done
	if [ $Logs == 2 ]; then
		Logs="False"
	else
		Logs="True"
	fi
	printf "${WHITE}\n\nWOULD YOU LIKE TO ACCESS YOUR DATABASE FROM OTHER DEVICES ON THE SAME NETWORK? (1)YES (2)NO\n\n"
	read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Token
	while [ "$Token" == "" ];
		do
		printf "${WHITE}\nWOULD YOU LIKE TO ACCESS YOUR DATABASE FROM OTHER DEVICES? (1)YES (2)NO\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Token
	done
	if [ $Token == 2 ]; then
		Token="False"
	else
		Token="True"
	fi
	printf "${WHITE}\n\nWOULD YOU LIKE TO ENABLE DATABASE LOGIN CREDENTIALS? (1)YES (2)NO\n\n"
	read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Access
	while [ "$Access" == "" ];
		do
		printf "${WHITE}\nWOULD YOU LIKE TO ENABLE DATABASE LOGIN CREDENTIALS? (1)YES (2)NO\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Access
	done
	if [ $Access == 2 ]; then
		Access="False"
	else
		Access="True"
	fi
	if [ "$Access" == "True" ]; then
		echo '{
    "Database":{
        "Status": "Active"
    }
}'>GUI/Credentials/Login.json
		echo '{
    "Users":[
        {
            "Username": "Admin",
            "Password": "Singularity123"
        }
    ]
}'>GUI/Credentials/Users.json
		printf "\n${WHITE}YOUR DEFAULT CREDENTIALS ARE:\nUSERNAME:${GREEN}Admin\n${WHITE}PASSWORD:${GREEN}Singularity123\n"
	else
		echo '{
    "Database":{
        "Status": "Deactive"
    }
}'>GUI/Credentials/Login.json
		echo '{
    "Users":[
        {
            "Username": "",
            "Password": ""
        }
    ]
}'>GUI/Credentials/Users.json
	fi

	printf "${WHITE}\nSELECT YOUR CLI DEFAULT LANGUAGE\n(1)ENGLISH\n(2)PORTUGUÊS\n(3)ESPAÑOL\n\n"
	read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Language
	while [ "$Language" == "" ];
		do
		printf "${WHITE}\nSELECT YOUR CLI DEFAULT LANGUAGE\n(1)ENGLISH\n(2)PORTUGUÊS\n(3)ESPAÑOL\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" Language
	done
	if [ $Language == 1 ]; then
		Lang="english"
		mode="ENGLISH"
	elif [ $Language == 2 ]; then
		Lang="portuguese"
		mode="PORTUGUÊS"
	elif [ $Language == 3 ]; then
		Lang="spanish"
		mode="ESPAÑOL"
	fi
	printf "\n${WHITE}CLI-LANGUAGE:${GREEN}$mode\n"

	printf "${WHITE}\nSELECT YOUR DATE FORMAT\n(1)EUROPE (DD/MM/YY)\n(2)AMERICA/USA (MM/DD/YY)\n(3)ASIA (YY/MM/DD)\n\n"
	read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" DateFormat
	while [ "$DateFormat" == "" ];
		do
		printf "${WHITE}\nSELECT YOUR DATE FORMAT\n(1)EUROPE (DD/MM/YY)\n(2)AMERICA/USA (MM/DD/YY)\n(3)ASIA (YY/MM/DD)\n\n"
		read -p"$GREEN[#SINGULARITYOSINT#]$WHITE-->" DateFormat
	done
	if [ $DateFormat == 1 ]; then
		Date="eu"
		mode="EUROPE(EU)"
	elif [ $DateFormat == 2 ]; then
		Date="us"
		mode="AMERICA(US)"
	elif [ $DateFormat == 3 ]; then
		Date="as"
		mode="ASIA(AS)"
	fi
	printf "\n${WHITE}DATE-FORMAT:${GREEN}$mode\n"

	Preference

	printf "${BLUE}\nCREATING CONFIGURATION FILE...\n"
	cd Configuration
	echo ";THIS FILE HAS BEEN GENERATED BY SINGULARITYOSINT INSTALLER">Configuration.ini
	echo ";CHANGE THESE VALUES IF YOU WANT TO UPDATE YOUR SETTINGS">>Configuration.ini
	echo ";DO NOT CHANGE THE PARAMETER NAMES">>Configuration.ini
	echo "">>Configuration.ini
	echo "[Smtp]">>Configuration.ini
	echo "status = $status">>Configuration.ini
	echo "email = $recipient">>Configuration.ini
	echo "password = $password">>Configuration.ini
	echo "destination = $destination">>Configuration.ini
	echo "server = $server">>Configuration.ini
	echo "port = $port">>Configuration.ini
	echo "">>Configuration.ini
	echo "[Settings]">>Configuration.ini
	echo "password = $up_pass">>Configuration.ini
	echo "api_key = $key">>Configuration.ini
	echo "proxy_list = $proxies">>Configuration.ini
	echo "show_logs = $Logs">>Configuration.ini
	echo "database = $Token">>Configuration.ini
	echo "language = $Lang">>Configuration.ini
	echo "date_format = $Date">>Configuration.ini
	rm UNTILED.txt &> /dev/null
	cd ../
}

function AutoInstaller {
	printf "${GREEN}\n[+]${WHITE}AUTO-INSTALLER MODE...\n"
	Packet_Installer
	printf "\n\n${BLUE}[+]${WHITE}CREATING CONFIGURATION FILES..."
	sleep 3
	echo '{
    "Database":{
        "Status": "Deactive"
    }
}'>GUI/Credentials/Login.json
	echo '{
    "Users":[
        {
            "Username": "",
            "Password": ""
        }
    ]
}'>GUI/Credentials/Users.json
	echo '{
    "Color":{
        "Background":"Dark"
    }
}'>GUI/Theme/Mode.json
	echo '{
    "Language":{
        "Preference":"English"
    }
}'>GUI/Language/Language.json
	echo ";THIS FILE HAS BEEN GENERATED BY SINGULARITYOSINT INSTALLER">Configuration/Configuration.ini
	echo ";CHANGE THESE VALUES IF YOU WANT TO UPDATE YOUR SETTINGS">>Configuration/Configuration.ini
	echo ";DO NOT CHANGE THE PARAMETER NAMES">>Configuration/Configuration.ini
	echo "">>Configuration/Configuration.ini
	echo "[Smtp]">>Configuration/Configuration.ini
	echo "status = Disabled">>Configuration/Configuration.ini
	echo "email = None">>Configuration/Configuration.ini
	echo "password = None">>Configuration/Configuration.ini
	echo "destination = None">>Configuration/Configuration.ini
	echo "server = None">>Configuration/Configuration.ini
	echo "port = None">>Configuration/Configuration.ini
	echo "">>Configuration/Configuration.ini
	echo "[Settings]">>Configuration/Configuration.ini
	echo "password = Singularity">>Configuration/Configuration.ini
	echo "api_key = None">>Configuration/Configuration.ini
	echo "proxy_list = Proxies/Proxy_list.txt">>Configuration/Configuration.ini
	echo "show_logs = False">>Configuration/Configuration.ini
	echo "database = False">>Configuration/Configuration.ini
	echo "language = english">>Configuration/Configuration.ini
	echo "date_format = eu">>Configuration/Configuration.ini
	rm Configuration/UNTILED.txt &> /dev/null
	printf "\n\n${WHITE}EMAIL-SERVER:${GREEN}DISABLED\n"
	printf "\n${WHITE}SHOW-LOGS:${GREEN}FALSE\n"
	printf "\n${WHITE}UPDATE-PASSWORD:${GREEN}Singularity\n"
	printf "\n${WHITE}API-KEY:${GREEN}None\n"
	printf "\n${WHITE}PROXIES:${GREEN}DEFAULT\n"
	printf "\n${WHITE}CLI-LANGUAGE:${GREEN}ENGLISH\n"
	printf "\n${WHITE}GUI-LANGUAGE:${GREEN}ENGLISH\n"
	printf "\n${WHITE}GUI-THEME:${GREEN}DARK\n"
	printf "\n${WHITE}DATE-FORMAT:${GREEN}EUROPE(EU)\n"
}

function installer {
	banner
	printf "${BLUE}\n\nCHECKING LINUX DISTRIBUTION..."
	sleep 2
	printf "${GREEN}\n\n[+]${WHITE}LINUX DISTRIBUTION FOUND: $DIST${GREEN}[+]\n"
	printf "${BLUE}\n\nWELCOME TO THE SINGULARITYOSINT INSTALLATION MANAGER\nWOULD YOU LIKE TO BEGIN? (1)YES (2)NO\n\n"
	read -p "$GREEN[#SINGULARITYOSINT#]$WHITE-->" confvar
	while [ "$confvar" == "" ];
		do
		printf "${BLUE}\nWOULD YOU LIKE TO BEGIN? (1)YES (2)NO\n\n"
		read -p "$GREEN[#SINGULARITYOSINT#]$WHITE-->" confvar
	done
	if [ $confvar == 1 ]; then
		printf "${BLUE}\nWOULD YOU LIKE TO SET (1)MANUAL INSTALLATION (2)AUTO INSTALLATION\n\n"
		read -p "$GREEN[#SINGULARITYOSINT#]$WHITE-->" selected
		while [ "$selected" == "" ];
			do
			printf "${BLUE}\nWOULD YOU LIKE TO SET (1)MANUAL INSTALLATION (2)AUTO INSTALLATION\n\n"
			read -p "$GREEN[#SINGULARITYOSINT#]$WHITE-->" selected
		done
		if [ $selected == 1 ]; then
			Packet_Installer
			Mail_Options
			Options
		elif [ $selected == 2 ]; then
			AutoInstaller
		fi
		cd Core
		printf "${WHITE}\n\nGIVING PERMISSIONS TO CORE FILES...\n"
		sudo chmod +x update.sh
		cd ../
		cd Launchers
		sudo chmod +x Launcher.sh
		cd ../
		cd ../
		echo "path = $(pwd)/SingularityOSINT">>SingularityOSINT/Configuration/Configuration.ini
		sleep 2
		printf "\nSETTING DISPLAY INTERFACE...\n"
		echo "Desktop">SingularityOSINT/Display/Display.txt
		sleep 2
		printf "${GREEN}\n\n[+]${WHITE}SINGULARITYOSINT INSTALLED SUCCESSFULLY${GREEN}[+]\n"
		printf "${LIGHTGREEN}\n\nTHANK YOU FOR INSTALLING SINGULARITYOSINT\n\n"
		exit 0
	fi
	printf "\n${BLUE}INSTALLATION INTERRUPTED. EXIT...\n\n"
	exit 1
}

Check_Root
