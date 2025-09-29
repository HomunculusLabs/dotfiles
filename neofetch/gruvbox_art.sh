#!/bin/bash

# Gruvbox Dark Material colors
bg0="\e[38;2;29;32;33m"      # #1d2021
bg1="\e[38;2;60;56;54m"      # #3c3836
bg2="\e[38;2;80;73;69m"      # #504945
bg3="\e[38;2;102;92;84m"     # #665c54
bg4="\e[38;2;124;111;100m"   # #7c6f64

fg0="\e[38;2;251;241;199m"   # #fbf1c7
fg1="\e[38;2;235;219;178m"   # #ebdbb2
fg2="\e[38;2;213;196;161m"   # #d5c4a1
fg3="\e[38;2;189;174;147m"   # #bdae93
fg4="\e[38;2;168;153;132m"   # #a89984

red="\e[38;2;251;73;52m"      # #fb4934
green="\e[38;2;184;187;38m"   # #b8bb26
yellow="\e[38;2;250;189;47m"  # #fabd2f
blue="\e[38;2;131;165;152m"   # #83a598
purple="\e[38;2;211;134;155m" # #d3869b
aqua="\e[38;2;142;192;124m"   # #8ec07c
orange="\e[38;2;254;128;25m"  # #fe8019

reset="\e[0m"

# ASCII art with Gruvbox colors
printf "
                           ${orange}@@ @${reset}                                    
                                     ${orange}@@@@@@${reset}                                   
                        ${orange}@@${reset}         ${yellow}@@@@@@@@@${reset}                                  
                           ${orange}@${reset}      ${yellow}@@@@@@@@@@@ @${reset}                               
                           ${orange}@${reset}     ${yellow}@@@@@@@@@@@@ @ @@${reset}                            
                          ${orange}@@${reset}    ${yellow}@@@@@@@@@@@@@@${reset}     ${orange}@@${reset}                         
                        ${orange}@@@${reset}       ${green}@@@@@@@${reset}  ${aqua}@@@@@${reset}    ${orange}@@${reset}                        
                        ${orange}@@@@${reset}  ${green}@@@@@@@ @ @@@@@@@@${reset}    ${orange}@@${reset}                        
                        ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@ @@@${reset}  ${orange}@ @${reset}                   
                   ${orange}@@@${reset}    ${purple}@@@@@@@@@@@@@@@@@@@@@@@@@@${reset}  ${orange}@${reset}                       
                  ${orange}@@${reset}  ${orange}@${reset}   ${red}@@@ @@@${reset}  ${green}@@@@@@@@${reset}  ${red}@@@ @@@${reset}  ${orange}@${reset}   ${orange}@@${reset}                  
                ${orange}@@${reset}   ${orange}@@${reset}  ${blue}@@@@@@ @@@@@@@@@@@@@@ @@@@@@${reset}    ${orange}@${reset}  ${orange}@@${reset}                
                ${orange}@@@${reset}     ${blue}@@@@@@@@@@@${reset}  ${green}@@@@@${reset} ${blue}@@@@@@@@@@@${reset}     ${orange}@@@${reset}                
                  ${orange}@@@@@${reset} ${purple}@@@@@@@@${reset}               ${purple}@@@@@@@${reset} ${orange}@@@@@${reset}                  
                  ${orange}@@@${reset} ${purple}@@@@@@@@@@${reset}  ${yellow}@@@@@@@@@@${reset}   ${purple}@@@@@@@@@${reset}  ${orange}@@${reset}                  
             ${orange}@@@${reset} ${orange}@${reset}  ${orange}@@@${reset} ${green}@@@@@@@${reset}       ${fg3}@@${reset}       ${green}@@@@@@@${reset} ${orange}@@${reset}   ${orange}@${reset}   ${orange}@@${reset}            
          ${orange}@@${reset}         ${aqua}@@@@@@@@@@@@@@@@@${reset}  ${yellow}@@@@@@@@@@@@@@@@@${reset}      ${orange}@@ @${reset}           
            ${orange}@${reset}  ${orange}@${reset}  ${orange}@${reset}   ${aqua}@@@@@@@@@@${fg2}-=*${aqua}@@@${reset}  ${yellow}@@@${reset}   ${aqua}@@@@@@@@@@${reset}   ${orange}@${reset}  ${orange}@ @${reset}             
           ${orange}@@${reset} ${orange}@${reset}   ${red}@@@@${reset}  ${aqua}@@@@@@${fg2}#@@@@@@%${reset}  ${yellow}@#@@@@@@@@@@@@@${reset} ${red}@@@@@${reset}   ${orange}@${reset}  ${orange}@${reset}           
          ${orange}@@${reset}  ${red}@@@@@@@@@@@@@@@@${reset}                 ${blue}+@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset}           
        ${orange}@@@@${reset} ${orange}@${reset} ${purple}@@@@@${reset} ${aqua}@@@@@@@@@@${reset}                ${blue}@@@@@@@@@@@@@@@@${reset}   ${orange}@@@@${reset}        
      ${orange}@${reset}     ${orange}@@@${reset}    ${aqua}@@@@${fg2}%@*@@@@@@%${reset}   ${fg1}%@@@@@${reset}   ${blue}%@@@@@@@@@@@@@${reset}    ${orange}@@@${reset}     ${orange}@${reset}      
      ${orange}@${reset}  ${orange}@@${reset} ${purple}@@@@@@@@@@@${fg2}%=@@#@@@@@${reset}    ${fg1}@@*@${reset}     ${blue}@@@@@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset}  ${orange}@${reset}      
       ${orange}@${reset} ${orange}@@${reset}   ${red}@@@${reset} ${aqua}@@@@${fg2}=@@@@%@@@@@${reset}         ${fg1}@${reset}  ${blue}@@@@@@@@@@@@@@@@@@@${reset}   ${orange}@@${reset}         
      ${orange}@@${reset}   ${purple}@@@@@@@@@@@@@@@ @@@@@@@${reset}   ${fg1}@@@@${reset}   ${blue}%@@@@@@ @@@@@@@@@@@@@@@${reset}   ${orange}@@${reset}      
         ${orange}@${reset}   ${green}@@@@@@@@@@@@${reset}  ${blue}@@@@@@@@${reset}        ${blue}@@@@@@@@${reset}  ${green}@@@@@@@@@@@@@${reset}  ${orange}@${reset}         
       ${orange}@@${reset}   ${orange}@${reset}   ${orange}@@${reset} ${green}@@@@${fg2}=@${reset}  ${fg2}%%${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@${reset}  ${green}@@@@@@@@@${reset}   ${orange}@${reset}  ${orange}@@${reset}        
       ${orange}@${reset}  ${orange}@@${reset} ${purple}@@@@@@@@ @${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset}  ${orange}@${reset}       
         ${orange}@@@@${reset}   ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset}  ${orange}@@@@@${reset}         
        ${orange}@@${reset}   ${orange}@@@@${reset} ${orange}@@${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset}  ${orange}@@@${reset}   ${orange}@@${reset}        
         ${orange}@${reset} ${orange}@@${reset}  ${orange}@@${reset}  ${blue}@@@@@ @@@@${fg2}%@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset}  ${orange}@@${reset}  ${orange}@@ @${reset}         
           ${purple}@@@@@@@@@${reset} ${blue}@@@@@ @@ @@@@@@@@@@@@@@@@ @@ @ @@@@@${reset}${purple}@@@@@@@@@${reset}           
           ${orange}@@@${reset}    ${orange}@${reset} ${blue}@@@@@@@ @@@@@@@@@@@@@ @@@ @@ @ @@@@@@@@${reset}     ${orange}@@@${reset}           
          ${orange}@@@@${reset}   ${orange}@@${reset} ${blue}@@@@@@ @ @@@ @@@@@@@@@@@@ @@  @@ @@@ @@@ @@${reset} ${orange}@@@${reset}           
                      ${blue}@@@${reset}  ${orange}@${reset} ${blue}@@@@ @@@@@@@@@${reset}    ${orange}@${reset} ${orange}@@${reset}  ${blue}@@@${reset}                      
                   ${orange}@@@@${reset} ${orange}@@${reset}   ${orange}@${reset}  ${aqua}@@@${reset}  ${green}@@@@${reset}    ${orange}@@${reset} ${orange}@${reset} ${orange}@@${reset}   ${orange}@@@@${reset}                   
                   ${orange}@${reset}          ${orange}@@${reset}   ${orange}@${reset} ${green}@@@@${reset}  ${orange}@@${reset} ${orange}@@@${reset}         ${orange}@${reset}                   
                              ${orange}@@@@${reset}    ${orange}@${reset}      ${orange}@@@${reset}                              
                                      ${orange}@${reset}                                       
"