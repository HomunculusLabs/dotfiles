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

# Create temp files
art_file=$(mktemp)
info_file=$(mktemp)

# Store colored ASCII art in temp file
cat > "$art_file" << 'EOF'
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
             ${orange}@@@${reset} ${orange}@${reset}  ${orange}@@@${reset} ${green}@@@@@@@${reset}       ${gray}@@${reset}       ${green}@@@@@@@${reset} ${orange}@@${reset}   ${orange}@${reset}   ${orange}@@${reset}            
          ${orange}@@${reset}         ${aqua}@@@@@@@@@@@@@@@@@${reset}  ${yellow}@@@@@@@@@@@@@@@@@${reset}      ${orange}@@ @${reset}           
            ${orange}@${reset}  ${orange}@${reset}  ${orange}@${reset}   ${aqua}@@@@@@@@@@${gray}-=*${aqua}@@@${reset}  ${yellow}@@@${reset}   ${aqua}@@@@@@@@@@${reset}   ${orange}@${reset}  ${orange}@ @${reset}             
           ${orange}@@${reset} ${orange}@${reset}   ${red}@@@@${reset}  ${aqua}@@@@@@${gray}#@@@@@@%${reset}  ${yellow}@#@@@@@@@@@@@@@${reset} ${red}@@@@@${reset}   ${orange}@${reset}  ${orange}@${reset}           
          ${orange}@@${reset}  ${red}@@@@@@@@@@@@@@@@${reset}                 ${blue}+@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset}           
        ${orange}@@@@${reset} ${orange}@${reset} ${purple}@@@@@${reset} ${aqua}@@@@@@@@@@${reset}                ${blue}@@@@@@@@@@@@@@@@${reset}   ${orange}@@@@${reset}        
      ${orange}@${reset}     ${orange}@@@${reset}    ${aqua}@@@@${gray}%@*@@@@@@%${reset}   ${gray}%@@@@@${reset}   ${blue}%@@@@@@@@@@@@@${reset}    ${orange}@@@${reset}     ${orange}@${reset}      
      ${orange}@${reset}  ${orange}@@${reset} ${purple}@@@@@@@@@@@${gray}%=@@#@@@@@${reset}    ${gray}@@*@${reset}     ${blue}@@@@@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset}  ${orange}@${reset}      
       ${orange}@${reset} ${orange}@@${reset}   ${red}@@@${reset} ${aqua}@@@@${gray}=@@@@%@@@@@${reset}         ${gray}@${reset}  ${blue}@@@@@@@@@@@@@@@@@@@${reset}   ${orange}@@${reset}         
      ${orange}@@${reset}   ${purple}@@@@@@@@@@@@@@@ @@@@@@@${reset}   ${gray}@@@@${reset}   ${blue}%@@@@@@ @@@@@@@@@@@@@@@${reset}   ${orange}@@${reset}      
         ${orange}@${reset}   ${green}@@@@@@@@@@@@${reset}  ${blue}@@@@@@@@${reset}        ${blue}@@@@@@@@${reset}  ${green}@@@@@@@@@@@@@${reset}  ${orange}@${reset}         
       ${orange}@@${reset}   ${orange}@${reset}   ${orange}@@${reset} ${green}@@@@${gray}=@${reset}  ${gray}%%${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@${reset}  ${green}@@@@@@@@@${reset}   ${orange}@${reset}  ${orange}@@${reset}        
       ${orange}@${reset}  ${orange}@@${reset} ${purple}@@@@@@@@ @${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset} ${orange}@@${reset}  ${orange}@${reset}       
         ${orange}@@@@${reset}   ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@${reset}  ${orange}@@@@@${reset}         
        ${orange}@@${reset}   ${orange}@@@@${reset} ${orange}@@${reset} ${blue}@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset}  ${orange}@@@${reset}   ${orange}@@${reset}        
         ${orange}@${reset} ${orange}@@${reset}  ${orange}@@${reset}  ${blue}@@@@@ @@@@${gray}%@@@@@@@@@@@@@@@@@@@@@@@ @@@@@${reset}  ${orange}@@${reset}  ${orange}@@ @${reset}         
           ${purple}@@@@@@@@@${reset} ${blue}@@@@@ @@ @@@@@@@@@@@@@@@@ @@ @ @@@@@${reset}${purple}@@@@@@@@@${reset}           
           ${orange}@@@${reset}    ${orange}@${reset} ${blue}@@@@@@@ @@@@@@@@@@@@@ @@@ @@ @ @@@@@@@@${reset}     ${orange}@@@${reset}           
          ${orange}@@@@${reset}   ${orange}@@${reset} ${blue}@@@@@@ @ @@@ @@@@@@@@@@@@ @@  @@ @@@ @@@ @@${reset} ${orange}@@@${reset}           
                      ${blue}@@@${reset}  ${orange}@${reset} ${blue}@@@@ @@@@@@@@@${reset}    ${orange}@${reset} ${orange}@@${reset}  ${blue}@@@${reset}                      
                   ${orange}@@@@${reset} ${orange}@@${reset}   ${orange}@${reset}  ${aqua}@@@${reset}  ${green}@@@@${reset}    ${orange}@@${reset} ${orange}@${reset} ${orange}@@${reset}   ${orange}@@@@${reset}                   
                   ${orange}@${reset}          ${orange}@@${reset}   ${orange}@${reset} ${green}@@@@${reset}  ${orange}@@${reset} ${orange}@@@${reset}         ${orange}@${reset}                   
                              ${orange}@@@@${reset}    ${orange}@${reset}      ${orange}@@@${reset}                              
                                      ${orange}@${reset}                                       
EOF

# Substitute color variables in the art file
while IFS= read -r line; do
    line="${line//\$\{orange\}/$orange}"
    line="${line//\$\{yellow\}/$yellow}"
    line="${line//\$\{green\}/$green}"
    line="${line//\$\{red\}/$red}"
    line="${line//\$\{blue\}/$blue}"
    line="${line//\$\{purple\}/$purple}"
    line="${line//\$\{aqua\}/$aqua}"
    line="${line//\$\{gray\}/$gray}"
    line="${line//\$\{reset\}/$reset}"
    echo "$line"
done < "$art_file" > "${art_file}.colored"

# Get system info
neofetch --off 2>/dev/null | tail -n +2 > "$info_file"

# Display side by side with proper alignment
# ASCII art is about 80 chars wide, so we'll position info at column 85
paste "${art_file}.colored" "$info_file" | awk -F'\t' '
{
    # Print ASCII art padded to 85 characters, then system info
    printf "%-85s%s\n", $1, $2
}'

# Cleanup
rm "$art_file" "${art_file}.colored" "$info_file"