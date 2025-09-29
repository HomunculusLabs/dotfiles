#!/bin/bash

# Colors
orange=$(tput setaf 208)    
yellow=$(tput setaf 214)    
green=$(tput setaf 142)     
red=$(tput setaf 167)       
blue=$(tput setaf 109)      
purple=$(tput setaf 175)    
aqua=$(tput setaf 108)      
gray=$(tput setaf 245)      
reset=$(tput sgr0)

# Get system info without ASCII
info=$(neofetch --off 2>/dev/null | tail -n +2)

# Convert info to array for line-by-line processing
IFS=$'\n' read -d '' -r -a info_lines <<< "$info"

# Display ASCII art with system info aligned to the right
echo ""
echo "                           ${orange}@@ @${reset}                                                        ${info_lines[0]}"
echo "                                     ${orange}@@@@@@${reset}                                             ${info_lines[1]}"
echo "                        ${orange}@@${reset}         ${yellow}@@@@@@@@@${reset}                                           ${info_lines[2]}"
echo "                           ${orange}@${reset}      ${yellow}@@@@@@@@@@@ @${reset}                                        ${info_lines[3]}"
echo "                           ${orange}@${reset}     ${yellow}@@@@@@@@@@@@ @ @@${reset}                                     ${info_lines[4]}"
echo "                          ${orange}@@${reset}    ${yellow}@@@@@@@@@@@@@@${reset}     ${orange}@@${reset}                                  ${info_lines[5]}"
echo "                        ${orange}@@@${reset}       ${green}@@@@@@@${reset}  ${aqua}@@@@@${reset}    ${orange}@@${reset}                                 ${info_lines[6]}"
echo "                        ${orange}@@@@${reset}  ${green}@@@@@@@ @ @@@@@@@@${reset}    ${orange}@@${reset}                                 ${info_lines[7]}"
echo "                        ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@ @@@${reset}  ${orange}@ @${reset}                            ${info_lines[8]}"
echo "                   ${orange}@@@${reset}    ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@${reset}  ${orange}@${reset}                                ${info_lines[9]}"
echo "                  ${orange}@@${reset}  ${orange}@${reset}   ${red}@@@ @@@${reset}  ${green}@@@@@@@@${reset}  ${red}@@@ @@@${reset}  ${orange}@${reset}   ${orange}@@${reset}                           ${info_lines[10]}"
echo "                ${orange}@@${reset}   ${orange}@@${reset}  ${blue}@@@@@@ @@@@@@@@@@@@@@ @@@@@@${reset}    ${orange}@${reset}  ${orange}@@${reset}                         ${info_lines[11]}"
echo "                ${orange}@@@${reset}     ${blue}@@@@@@@@@@@${reset}  ${green}@@@@@${reset} ${blue}@@@@@@@@@@@${reset}     ${orange}@@@${reset}                         ${info_lines[12]}"
echo "                  ${orange}@@@@@${reset} ${purple}@@@@@@@@${reset}               ${purple}@@@@@@@${reset} ${orange}@@@@@${reset}                           ${info_lines[13]}"
echo "                  ${orange}@@@${reset} ${purple}@@@@@@@@@@${reset}  ${yellow}@@@@@@@@@@${reset}   ${purple}@@@@@@@@@${reset}  ${orange}@@${reset}                           "
echo "             ${orange}@@@${reset} ${orange}@${reset}  ${orange}@@@${reset} ${green}@@@@@@@${reset}       ${gray}@@${reset}       ${green}@@@@@@@${reset} ${orange}@@${reset}   ${orange}@${reset}   ${orange}@@${reset}                     "
echo "          ${orange}@@${reset}         ${aqua}@@@@@@@@@@@@@@@@@${reset}  ${yellow}@@@@@@@@@@@@@@@@@${reset}      ${orange}@@ @${reset}                    "
echo "            ${orange}@${reset}  ${orange}@${reset}  ${orange}@${reset}   ${aqua}@@@@@@@@@@${gray}-=*${aqua}@@@${reset}  ${yellow}@@@${reset}   ${aqua}@@@@@@@@@@${reset}   ${orange}@${reset}  ${orange}@ @${reset}                      "
echo "           ${orange}@@${reset} ${orange}@${reset}   ${red}@@@@${reset}  ${aqua}@@@@@@${gray}#@@@@@@%${reset}  ${yellow}@#@@@@@@@@@@@@@${reset} ${red}@@@@@${reset}   ${orange}@${reset}  ${orange}@${reset}                    "
echo "          ${orange}@@${reset}  ${red}@@@@@@@@@@@@@@@@${reset}                 ${blue}+@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset}                    "
echo "        ${orange}@@@@${reset} ${orange}@${reset} ${purple}@@@@@${reset} ${aqua}@@@@@@@@@@${reset}                ${blue}@@@@@@@@@@@@@@@@${reset}   ${orange}@@@@${reset}                 "
echo "      ${orange}@${reset}     ${orange}@@@${reset}    ${aqua}@@@@${gray}%@*@@@@@@%${reset}   ${gray}%@@@@@${reset}   ${blue}%@@@@@@@@@@@@@${reset}    ${orange}@@@${reset}     ${orange}@${reset}               "
echo "      ${orange}@${reset}  ${orange}@@${reset} ${purple}@@@@@@@@@@@${gray}%=@@#@@@@@${reset}    ${gray}@@*@${reset}     ${blue}@@@@@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset}  ${orange}@${reset}               "
echo "       ${orange}@${reset} ${orange}@@${reset}   ${red}@@@${reset} ${aqua}@@@@${gray}=@@@@%@@@@@${reset}         ${gray}@${reset}  ${blue}@@@@@@@@@@@@@@@@@@@${reset}   ${orange}@@${reset}                  "
echo "      ${orange}@@${reset}   ${purple}@@@@@@@@@@@@@@@ @@@@@@@${reset}   ${gray}@@@@${reset}   ${blue}%@@@@@@ @@@@@@@@@@@@@@@${reset}   ${orange}@@${reset}               "
echo "         ${orange}@${reset}   ${green}@@@@@@@@@@@@${reset}  ${blue}@@@@@@@@${reset}        ${blue}@@@@@@@@${reset}  ${green}@@@@@@@@@@@@@${reset}  ${orange}@${reset}                  "
echo "       ${orange}@@${reset}   ${orange}@${reset}   ${orange}@@${reset} ${green}@@@@${gray}=@${reset}  ${gray}%%${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@${reset}  ${green}@@@@@@@@@${reset}   ${orange}@${reset}  ${orange}@@${reset}                 "
echo "       ${orange}@${reset}  ${orange}@@${reset} ${purple}@@@@@@@@ @${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset}  ${orange}@${reset}                "
echo "         ${orange}@@@@${reset}   ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset}  ${orange}@@@@@${reset}                  "
echo "        ${orange}@@${reset}   ${orange}@@@@${reset} ${orange}@@${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset}  ${orange}@@@${reset}   ${orange}@@${reset}                 "
echo "         ${orange}@${reset} ${orange}@@${reset}  ${orange}@@${reset}  ${blue}@@@@@ @@@@${gray}%@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset}  ${orange}@@${reset}  ${orange}@@ @${reset}                  "
echo "           ${purple}@@@@@@@@@${reset} ${blue}@@@@@ @@ @@@@@@@@@@@@@@@@ @@ @ @@@@@${reset}${purple}@@@@@@@@@${reset}                    "
echo "           ${orange}@@@${reset}    ${orange}@${reset} ${blue}@@@@@@@ @@@@@@@@@@@@@ @@@ @@ @ @@@@@@@@${reset}     ${orange}@@@${reset}                    "
echo "          ${orange}@@@@${reset}   ${orange}@@${reset} ${blue}@@@@@@ @ @@@ @@@@@@@@@@@@ @@  @@ @@@ @@@ @@${reset} ${orange}@@@${reset}                    "
echo "                      ${blue}@@@${reset}  ${orange}@${reset} ${blue}@@@@ @@@@@@@@@${reset}    ${orange}@${reset} ${orange}@@${reset}  ${blue}@@@${reset}                               "
echo "                   ${orange}@@@@${reset} ${orange}@@${reset}   ${orange}@${reset}  ${aqua}@@@${reset}  ${green}@@@@${reset}    ${orange}@@${reset} ${orange}@${reset} ${orange}@@${reset}   ${orange}@@@@${reset}                            "
echo "                   ${orange}@${reset}          ${orange}@@${reset}   ${orange}@${reset} ${green}@@@@${reset}  ${orange}@@${reset} ${orange}@@@${reset}         ${orange}@${reset}                            "
echo "                              ${orange}@@@@${reset}    ${orange}@${reset}      ${orange}@@@${reset}                                       "
echo "                                      ${orange}@${reset}                                                "
echo ""